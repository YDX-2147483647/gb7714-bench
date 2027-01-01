import type { JSX, ReactNode } from "react";
import Markdown from "react-markdown";
import { Link } from "react-router";
import rehypeExternalLinks from "rehype-external-links";
import rehypeRaw from "rehype-raw";
import remarkGfm from "remark-gfm";
import remarkGithub from "remark-github";

export function MarkdownPage({
  heading,
  children,
  epilogue = null,
  description = null,
}: {
  heading: ReactNode;
  children: string;
  epilogue?: ReactNode;
  description?: ReactNode;
}): JSX.Element {
  return (
    <main className="mx-auto mb-16 p-4 lg:px-8">
      <header className="border-stroke bg-card rounded-2xl border p-5 shadow">
        {/* Copy the max-width of .prose */}
        <div className="mx-auto max-w-[65ch]">
          <p className="text-accent text-sm font-bold">GB/T 7714 Benchmark</p>
          <h1 className="my-2 text-3xl font-bold">{heading}</h1>
          {description && <p className="text-ink-soft my-1">{description}</p>}
        </div>
      </header>
      <div className="border-stroke bg-card my-4 overflow-clip rounded-2xl border p-4 shadow">
        <div className="prose mx-auto">
          <Markdown
            remarkPlugins={[
              remarkGfm,
              [remarkGithub, { repository: "YDX-2147483647/gb7714-bench" }],
            ]}
            rehypePlugins={[
              rehypeRaw,
              [
                rehypeExternalLinks,
                {
                  target: "_blank",
                  rel: ["noopener"],
                },
              ],
            ]}
            components={{
              a({ node, href, ...rest }) {
                if (href?.startsWith("/")) {
                  // Make internal links progressively enhanced.
                  if (href.startsWith("/diagram.pdf")) {
                    // Except resource routes.
                    // https://reactrouter.com/how-to/resource-routes#linking-to-resource-routes
                    return <Link reloadDocument to={href} {...rest} />;
                  } else {
                    return <Link to={href} {...rest} />;
                  }
                } else {
                  return <a href={href} {...rest} />;
                }
              },
            }}
          >
            {children}
          </Markdown>
        </div>
        {epilogue}
      </div>
    </main>
  );
}
