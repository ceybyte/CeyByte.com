import { describe, expect, test, mock } from "bun:test";
import React from "react";
import { renderToString } from "react-dom/server";
import AdminUsersPage from "../../../app/admin/users/page";

// Mock next/navigation
mock.module("next/navigation", () => ({
  usePathname: () => "/admin/users",
  useRouter: () => ({ push: () => {} }),
  notFound: () => {
    throw new Error("NEXT_NOT_FOUND");
  },
}));

describe("Admin Users Page (F-08)", () => {
  test("renders Users Directory header and filter controls", () => {
    const html = renderToString(<AdminUsersPage />);

    expect(html).toContain("Users Directory");
    expect(html).toContain("Maintainer roles, merchant accounts, and user access moderation");
    expect(html).toContain("Search by name or email...");
    expect(html).toContain("All Roles");
    expect(html).toContain("All Statuses");
    expect(html).toContain("Role");
    expect(html).toContain("Status");
    expect(html).toContain("Joined");
    expect(html).toContain("Actions");
  });
});
