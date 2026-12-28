"use client";
import { Suspense } from "react";
import { useSearchParams } from "next/navigation";
import { AdminBlogEditClient } from "../[id]/edit-client";
function EditPost() {
  const params = useSearchParams();
  const id = params.get("id");
  const locale = params.get("locale");
  if (id === "new" && (locale === "en" || locale === "si" || locale === "ta"))
    return (
      <AdminBlogEditClient
        key={params.toString()}
        id="new"
        translation={{
          locale,
          translationKey: params.get("key") ?? "",
          slug: params.get("slug") ?? "",
          status: "draft",
        }}
      />
    );
  return id ? <AdminBlogEditClient key={id} id={id} /> : <p>Select a post to edit.</p>;
}
export default function Page() {
  return (
    <Suspense fallback={<p>Loading editor…</p>}>
      <EditPost />
    </Suspense>
  );
}
