"use client";
import { ExportRecords } from "@/features/admin/components/export-records";

import React, { useEffect, useState } from "react";
import {
  Search,
  Users,
  Shield,
  ShieldAlert,
  CheckCircle2,
  XCircle,
  Loader2,
  Ban,
  UserCheck,
} from "lucide-react";
import { AdminUser, fetchAdminUsers, updateAdminUser } from "@/features/admin/api";
import { toast } from "sonner";

export default function AdminUsersPage() {
  const [users, setUsers] = useState<AdminUser[]>([]);
  const [loading, setLoading] = useState(true);
  const [search, setSearch] = useState("");
  const [role, setRole] = useState("all");
  const [banned, setBanned] = useState("all");
  const [actionUserId, setActionUserId] = useState<string | null>(null);

  // Ban modal state
  const [banningUser, setBanningUser] = useState<AdminUser | null>(null);
  const [banReason, setBanReason] = useState("");

  const [offset, setOffset] = useState(0);
  const [total, setTotal] = useState(0);
  const [failed, setFailed] = useState(false);
  const [revision, retry] = useState(0);
  useEffect(() => {
    let active = true;
    setLoading(true);
    setFailed(false);
    const timer = setTimeout(
      () => {
        fetchAdminUsers({ search, role, banned, offset, limit: 25 })
          .then((res) => {
            if (!active) return;
            setUsers(res.items);
            setTotal(res.total);
            if (!res.items.length && offset > 0) setOffset(0);
          })
          .catch(() => {
            if (active) {
              setFailed(true);
              setUsers([]);
              setTotal(0);
            }
          })
          .finally(() => {
            if (active) setLoading(false);
          });
      },
      search ? 250 : 0,
    );
    return () => {
      active = false;
      clearTimeout(timer);
    };
  }, [search, role, banned, offset, revision]);
  function handleSearchSubmit(e: React.FormEvent) {
    e.preventDefault();
    retry((n) => n + 1);
  }

  async function handleToggleRole(user: AdminUser) {
    const nextRole = user.role === "admin" ? "merchant" : "admin";
    if (!window.confirm(`Change ${user.email} to ${nextRole}? They will be signed out.`)) return;
    setActionUserId(user.id);
    try {
      const updated = await updateAdminUser(user.id, { role: nextRole });
      setUsers((prev) => prev.map((u) => (u.id === user.id ? { ...u, role: updated.role } : u)));
      toast.success(`User role changed to ${nextRole}`);
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to update user role";
      toast.error(msg);
    } finally {
      setActionUserId(null);
      retry((n) => n + 1);
    }
  }

  async function handleUnban(user: AdminUser) {
    setActionUserId(user.id);
    try {
      await updateAdminUser(user.id, { banned: false });
      setUsers((prev) => prev.map((u) => (u.id === user.id ? { ...u, banned: false, banReason: null } : u)));
      toast.success("User access restored (unbanned)");
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to unban user";
      toast.error(msg);
    } finally {
      setActionUserId(null);
      retry((n) => n + 1);
    }
  }

  async function handleConfirmBan() {
    if (!banningUser) return;
    setActionUserId(banningUser.id);
    try {
      await updateAdminUser(banningUser.id, { banned: true, banReason: banReason.trim() || null });
      setUsers((prev) =>
        prev.map((u) => (u.id === banningUser.id ? { ...u, banned: true, banReason: banReason.trim() } : u)),
      );
      toast.warning(`User ${banningUser.email} has been banned`);
      setBanningUser(null);
      setBanReason("");
    } catch (err: unknown) {
      const msg = err instanceof Error ? err.message : "Failed to ban user";
      toast.error(msg);
    } finally {
      setActionUserId(null);
      retry((n) => n + 1);
    }
  }

  return (
    <div className="space-y-4">
      {/* Header */}
      <div className="flex flex-col gap-3 sm:flex-row sm:items-center sm:justify-between">
        <div>
          <h1 className="text-text-primary text-xl font-bold tracking-tight">Users Directory</h1>
          <p className="text-text-muted text-xs">
            Maintainer roles, merchant accounts, and user access moderation
          </p>
        </div>
        <ExportRecords
          type="users"
          filters={{ search, role, banned }}
          count={loading || failed ? 0 : total}
        />
      </div>

      {/* Filter Bar */}
      <div className="border-hairline bg-surface flex flex-wrap items-center gap-3 rounded-lg border p-3">
        {/* Search */}
        <form onSubmit={handleSearchSubmit} className="relative min-w-0 flex-1 basis-full sm:basis-60">
          <Search className="text-text-muted absolute top-1/2 left-3 h-3.5 w-3.5 -translate-y-1/2" />
          <input
            type="search"
            value={search}
            aria-label="Search"
            onChange={(e) => {
              setOffset(0);
              setSearch(e.target.value);
            }}
            placeholder="Search by name or email..."
            className="border-hairline bg-canvas text-text-primary placeholder:text-text-muted focus:border-azure min-h-11 w-full rounded-md border pr-3 pl-9 text-xs focus:outline-none"
          />
        </form>

        {/* Role Filter */}
        <select
          value={role}
          aria-label="Role"
          onChange={(e) => {
            setOffset(0);
            setRole(e.target.value);
          }}
          className="border-hairline bg-canvas text-text-primary focus:border-azure min-h-11 rounded-md border px-2.5 text-xs focus:outline-none"
        >
          <option value="all">All Roles</option>
          <option value="merchant">Merchant</option>
          <option value="admin">Admin</option>
        </select>

        {/* Banned Filter */}
        <select
          value={banned}
          aria-label="Banned"
          onChange={(e) => {
            setOffset(0);
            setBanned(e.target.value);
          }}
          className="border-hairline bg-canvas text-text-primary focus:border-azure min-h-11 rounded-md border px-2.5 text-xs focus:outline-none"
        >
          <option value="all">All Statuses</option>
          <option value="false">Active Only</option>
          <option value="true">Banned Only</option>
        </select>
      </div>

      {/* Users Table */}
      <div className="border-hairline bg-surface overflow-hidden rounded-lg border">
        <div className="overflow-x-auto">
          <table className="users-table w-full text-left text-xs">
            <thead className="border-hairline bg-surface-elevated text-text-muted border-b">
              <tr>
                <th className="px-4 py-3 font-medium">User</th>
                <th className="px-4 py-3 font-medium">Email</th>
                <th className="px-4 py-3 font-medium">Role</th>
                <th className="px-4 py-3 font-medium">Status</th>
                <th className="px-4 py-3 font-medium">Locale</th>
                <th className="px-4 py-3 font-medium">Joined</th>
                <th className="px-4 py-3 text-right font-medium">Actions</th>
              </tr>
            </thead>
            <tbody className="divide-hairline divide-y">
              {loading ? (
                <tr>
                  <td colSpan={7} className="text-text-muted px-4 py-8 text-center">
                    <div className="flex items-center justify-center gap-2">
                      <Loader2 className="text-azure h-4 w-4 animate-spin" />
                      <span>Loading users...</span>
                    </div>
                  </td>
                </tr>
              ) : failed ? (
                <tr>
                  <td colSpan={7} role="alert">
                    Cannot load users.{" "}
                    <button className="underline" onClick={() => retry((n) => n + 1)}>
                      Retry
                    </button>
                  </td>
                </tr>
              ) : users.length === 0 ? (
                <tr>
                  <td colSpan={7} className="text-text-muted px-4 py-8 text-center">
                    No users matching criteria.
                  </td>
                </tr>
              ) : (
                users.map((u) => {
                  const isProcessing = actionUserId === u.id;
                  const dateStr =
                    typeof u.createdAt === "number"
                      ? new Date(u.createdAt).toISOString().slice(0, 10)
                      : String(u.createdAt).slice(0, 10);

                  return (
                    <tr key={u.id} className="hover:bg-surface-elevated/40 h-11 transition-colors">
                      <td className="text-text-primary px-4 py-2 font-medium">
                        <div className="flex items-center gap-2">
                          <div className="border-hairline bg-surface-elevated text-text-muted flex h-6 w-6 items-center justify-center rounded-full border text-[11px] font-semibold">
                            {u.name ? u.name.charAt(0).toUpperCase() : "U"}
                          </div>
                          <span>{u.name || "Unnamed"}</span>
                        </div>
                      </td>
                      <td className="text-text-muted px-4 py-2 font-mono">
                        <div className="flex items-center gap-1.5">
                          <span>{u.email}</span>
                          {u.emailVerified ? (
                            <span title="Email verified">
                              <CheckCircle2 className="h-3 w-3 text-emerald-400" />
                            </span>
                          ) : (
                            <span title="Email unverified">
                              <XCircle className="text-text-muted h-3 w-3" />
                            </span>
                          )}
                        </div>
                      </td>
                      <td className="px-4 py-2">
                        {u.role === "admin" ? (
                          <span className="border-azure/30 bg-azure/10 text-azure inline-flex items-center gap-1 rounded border px-2 py-0.5 font-mono text-[10px] font-semibold uppercase">
                            <Shield className="h-3 w-3" />
                            <span>Admin</span>
                          </span>
                        ) : (
                          <span className="border-hairline bg-surface-elevated text-text-muted inline-flex items-center gap-1 rounded border px-2 py-0.5 font-mono text-[10px] uppercase">
                            <Users className="h-3 w-3" />
                            <span>Merchant</span>
                          </span>
                        )}
                      </td>
                      <td className="px-4 py-2">
                        {u.banned ? (
                          <span
                            className="inline-flex items-center gap-1 rounded border border-rose-500/30 bg-rose-500/10 px-2 py-0.5 font-mono text-[10px] font-semibold text-rose-400"
                            title={u.banReason ? `Reason: ${u.banReason}` : "Banned"}
                          >
                            <ShieldAlert className="h-3 w-3" />
                            <span>Banned</span>
                          </span>
                        ) : (
                          <span className="inline-flex items-center gap-1 rounded border border-emerald-500/30 bg-emerald-500/10 px-2 py-0.5 font-mono text-[10px] text-emerald-400">
                            <span>Active</span>
                          </span>
                        )}
                      </td>
                      <td className="text-text-muted px-4 py-2 font-mono uppercase">{u.locale || "en"}</td>
                      <td className="text-text-muted px-4 py-2 font-mono">{dateStr}</td>
                      <td className="px-4 py-2 text-right">
                        <div className="flex items-center justify-end gap-1.5">
                          <button
                            type="button"
                            onClick={() => handleToggleRole(u)}
                            disabled={isProcessing}
                            className="border-hairline bg-surface-elevated text-text-muted hover:text-text-primary rounded border px-2 py-1 text-[11px] font-medium transition-colors"
                            title={u.role === "admin" ? "Demote to merchant" : "Promote to admin"}
                          >
                            {isProcessing ? (
                              <Loader2 className="h-3 w-3 animate-spin" />
                            ) : u.role === "admin" ? (
                              "Demote"
                            ) : (
                              "Make Admin"
                            )}
                          </button>

                          {u.banned ? (
                            <button
                              type="button"
                              onClick={() => handleUnban(u)}
                              disabled={isProcessing}
                              className="inline-flex items-center gap-1 rounded border border-emerald-500/30 bg-emerald-500/10 px-2 py-1 text-[11px] font-medium text-emerald-400 transition-colors hover:bg-emerald-500/20"
                            >
                              <UserCheck className="h-3 w-3" />
                              <span>Unban</span>
                            </button>
                          ) : (
                            <button
                              type="button"
                              onClick={() => {
                                setBanReason("");
                                setBanningUser(u);
                              }}
                              disabled={isProcessing}
                              className="inline-flex items-center gap-1 rounded border border-rose-500/30 bg-rose-500/10 px-2 py-1 text-[11px] font-medium text-rose-400 transition-colors hover:bg-rose-500/20"
                            >
                              <Ban className="h-3 w-3" />
                              <span>Ban</span>
                            </button>
                          )}
                        </div>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>
      </div>

      {total > 25 && (
        <div className="flex items-center justify-between">
          <button disabled={!offset || loading} onClick={() => setOffset(offset - 25)}>
            Previous
          </button>
          {offset + 1}–{offset + users.length} of {total}
          <button disabled={offset + 25 >= total || loading} onClick={() => setOffset(offset + 25)}>
            Next
          </button>
        </div>
      )}
      {/* Ban Reason Confirmation Modal */}
      {banningUser && (
        <div
          role="dialog"
          aria-label="Ban user account"
          aria-modal="true"
          className="fixed inset-0 z-50 flex items-center justify-center bg-black/60 p-4 backdrop-blur-xs"
        >
          <div className="border-hairline bg-surface max-h-[90dvh] w-full max-w-md space-y-4 overflow-y-auto rounded-lg border p-5 break-words shadow-2xl">
            <div>
              <h2 className="text-text-primary flex items-center gap-2 text-sm font-bold">
                <Ban className="h-4 w-4 text-rose-400" />
                <span>Ban User Account</span>
              </h2>
              <p className="text-text-muted mt-1 text-xs">
                Revoke access for <span className="text-text-primary font-mono">{banningUser.email}</span>
              </p>
            </div>

            <div>
              <label htmlFor="ban-reason-input" className="text-text-muted mb-1 block text-xs">
                Ban Reason (optional)
              </label>
              <textarea
                maxLength={500}
                id="ban-reason-input"
                value={banReason}
                onChange={(e) => setBanReason(e.target.value)}
                placeholder="e.g. Fraudulent activity, abuse, terms violation"
                className="border-hairline bg-canvas text-text-primary focus:border-azure w-full rounded border p-2 text-xs focus:outline-none"
                rows={3}
              />
            </div>

            <div className="border-hairline flex items-center justify-end gap-2 border-t pt-2">
              <button
                type="button"
                onClick={() => setBanningUser(null)}
                className="border-hairline bg-surface-elevated text-text-muted hover:text-text-primary rounded border px-3 py-1.5 text-xs font-medium"
              >
                Cancel
              </button>
              <button
                type="button"
                disabled={!!actionUserId}
                onClick={handleConfirmBan}
                className="rounded border border-rose-500/40 bg-rose-500/20 px-3 py-1.5 text-xs font-semibold text-rose-400 hover:bg-rose-500/30"
              >
                Confirm Ban
              </button>
            </div>
          </div>
        </div>
      )}
    </div>
  );
}
