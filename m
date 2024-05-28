Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 23831C25B78
	for <grub-devel@archiver.kernel.org>; Tue, 28 May 2024 05:17:48 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sBpD1-0005p7-Av; Tue, 28 May 2024 01:17:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1sBpD0-0005oq-Gq
 for grub-devel@gnu.org; Tue, 28 May 2024 01:17:14 -0400
Received: from mail-vk1-xa29.google.com ([2607:f8b0:4864:20::a29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1sBpCu-00033T-Q4
 for grub-devel@gnu.org; Tue, 28 May 2024 01:17:14 -0400
Received: by mail-vk1-xa29.google.com with SMTP id
 71dfb90a1353d-4e4f004bd17so127649e0c.3
 for <grub-devel@gnu.org>; Mon, 27 May 2024 22:17:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1716873427; x=1717478227; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=D202+iZVCli5bUzMaWcpyV2nOxQ+MozouB3kT1ycEJg=;
 b=ijk0X84Cbdga2JagkhNJpIHD83JmAxI591uFSz3zIyuXsM9509ks6YSYS7VBCBLInl
 HiWEhyDY3pOCZ2KqiZ8nmtV/IL3YSdqJL62jvp4mqsCJZOW8Qy07mVRl+eWRoGNHAlNs
 Hk3/UTz9P8nuK94ME6AuV5qHMukkupZNyxa2WunbV6vy7qQQr0nJA3EpVQ5slKPRbKAW
 FBsOnaaMr1Y/ICMsofytxVXSdrwIp81mQW6cb05nHUqnNAulzIWjEFlLHMvnxD13Uw6v
 Er+9ltNQt7CXIho4CS8/qr6/qLVnGTdF/KE9UdKo81FtwaJ4WGzUp+4ujJbpUtTJ+tV3
 71sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1716873427; x=1717478227;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=D202+iZVCli5bUzMaWcpyV2nOxQ+MozouB3kT1ycEJg=;
 b=FWfmjB5GAsfUoiBeT+cm0KsHqBq3dtaydNe2iercVO2/b0XVEPwtGEVZBcfmaCPdbZ
 KRsFYBd2BsokJThxgIpoEi7v07w4SzG7VXos2+HBUvT/Nok4jE9gPUPAx6+92NRkpVNX
 Tlb13ZmYq7Wbc46/kSc9cLhvJJCdpiL1nY88bf8pQnvy6hAqo/3ZLHADvjU4EoD4DEnh
 riuMBbi9HNlR469AKBh/l7QqZJb6a2D4mzxhZG8SXWLgoS2bLI1dhNpD2exiQmxQeU10
 hrKnRIOJvFB1Uz6m27E+hnvQJVIoMKInzHVOR5FyP9RO91eQyTClVs23v/y0KX4DKFpH
 ATFQ==
X-Gm-Message-State: AOJu0YxiQkDg1SCN4C0nM6r1hHn23m+mv8wIp1pfWeoLIsN98gEsnUQB
 e608UOG1e0zrpGHyFay5KwQYqo7yfhBXgqSZsFd8B97BgY1msjzScRRhv4UXFzKhJg1wOgpFf8u
 ++97lnz8bd5Ph6TBZCgQgwt2iThdPYgWWqaM=
X-Google-Smtp-Source: AGHT+IGCcaWNcvLH/qZYWOC1fiwLD8Fzpq27g5jUPke6o/f3Hfo7sH1jBxooFjAlz1BhyPyHXNyz0lbPj+RKfK9ZZDE=
X-Received: by 2002:a05:6122:2512:b0:4c8:8d45:5325 with SMTP id
 71dfb90a1353d-4e4f0270a14mr11068440e0c.7.1716873426379; Mon, 27 May 2024
 22:17:06 -0700 (PDT)
MIME-Version: 1.0
From: Kyle Bader <kyle.bader94@gmail.com>
Date: Mon, 27 May 2024 23:16:54 -0600
Message-ID: <CABkPzvgxtTXwMGQJbc6vNMmviZQOLf7Jj2p6AJrZmJtaiF_DLg@mail.gmail.com>
Subject: [PATCH] PRELIMINARY framebuffer rotation patch
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::a29;
 envelope-from=kyle.bader94@gmail.com; helo=mail-vk1-xa29.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============4348945636140466685=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4348945636140466685==
Content-Type: multipart/alternative; boundary="000000000000b429c006197cbe39"

--000000000000b429c006197cbe39
Content-Type: text/plain; charset="UTF-8"

From 79d5934af355f360a78438e0132b788a0f626ec9 Mon Sep 17 00:00:00 2001
From: kbader94 <kyle.bader94@gmail.com>
Date: Sun, 26 May 2024 13:17:45 -0600
Subject: [PATCH] PRELIMINARY framebuffer rotation patch

This patch contains the minimum changes required to implement framebuffer
orientation rotation.

More and more frequently GNU/linux users are using nonstandard display
orientations, such as portrait orientations. While linux supports rotating
the framebuffer on startup via the fbcon=rotate:<val> paramater, this
parameter has no effect on GRUB, and GRUB has no alternative parameters to
set the framebuffer rotation. This feature has previously been proposed,
with an attempted patch here:
https://lists.gnu.org/archive/html/grub-devel/2010-02/msg00158.html.

This patch implements a basic framebuffer rotation by:
   *  adding a rotation env_var
   *  modifying the dirty function to support 2d dirty regions, with
accompanying changes to doublebuf_pageflipping_update_screen and
doublebuf_blit_update_screen, and associated init functions.
   *  modifying mode_info to contain orignal_width and origina_height
   *  modifying the blitting function to transform coordinates to account
for rotation
   *  modifying the fbfill function as above
   *  modifying the scroll function as above
   *  modifying individual drivers(bochs.c) to use the original_sizes
instead of the width and height

grub-core/video/fb/video_fb.c - dirty changes:

   The current implementation of the dirty function only tracks changes to
the y coordinates. This means updating even a small 2d region such as a
single 16*16 character requires updating the entire <screen_width>*16
pixels. This patch revises the dirty methods to operate on 2d regions. This
means the doublebuf functions responsible for updating the screen,
doublebuf_blit_update_screen and doublebuf_pageflipping_update_screen, also
have to be changed so they make multiple copies, one for each row of pixels
to be updated, instead of a single copy for the entire contigous block of
pixels contained in the framebuffer.

include/grub/video.h mode_info - changes

   We need to differentiate the physical framebuffer size from the render
area size, which is done by adding original_height and orignal_width
members to mode_info. Additionally, the rotation for the framebuffer will
be spefied by setting the new rotation member contained within mode_info

grub-core/video/fb/fbutil.c - add trans_x and trans_y helper functions

   These functions are used by the fbblit and fbfill functions to transform
coordinates prior to drawing.

grub-core/video/fb/fbblit.c - check target rotation and transform
appropriately

   As an initial proof of concept only the slow blitting operation is
implemented, however the same logic can easily be applied to other blitting
operations and color formats.

grub-core/video/bochs.c - video driver changes requires

   Some video drivers may need changes to account for the fact that
mode_info.width and height may not reflect the actual width and height of
the screen and/or framebuffer. The only driver I've implemented and tested
these changes on is the bochs.c driver.

Further work required

   This patch is not final and is presented as a proof of concept, for your
consideration and feedback. It works in qemu, however other drivers besides
bochs.c have yet to be implemented. Additionally other blitting formats can
be made to support rotations with optimized blitters, currently only the
generic blitter is supported.

Setting the rotation

   The rotation can be set by setting the rotation env var to 0, 90, or 270
by either entering the command set rotation=<rotation>, or placing the
command in the grub.cfg file.

 Changes to be committed:
modified:   grub-core/video/bochs.c
modified:   grub-core/video/fb/fbblit.c
modified:   grub-core/video/fb/fbfill.c
modified:   grub-core/video/fb/fbutil.c
modified:   grub-core/video/fb/video_fb.c
modified:   include/grub/fbutil.h
modified:   include/grub/video.h
---
 grub-core/video/bochs.c       |   4 +-
 grub-core/video/fb/fbblit.c   |  63 +++++--
 grub-core/video/fb/fbfill.c   |  29 +++-
 grub-core/video/fb/fbutil.c   |  56 +++++++
 grub-core/video/fb/video_fb.c | 307 +++++++++++++++++++++-------------
 include/grub/fbutil.h         |   9 +
 include/grub/video.h          |  20 ++-
 7 files changed, 350 insertions(+), 138 deletions(-)

diff --git a/grub-core/video/bochs.c b/grub-core/video/bochs.c
index edc651697..5937d7486 100644
--- a/grub-core/video/bochs.c
+++ b/grub-core/video/bochs.c
@@ -172,7 +172,7 @@ grub_video_bochs_video_fini (void)
 static grub_err_t
 doublebuf_pageflipping_set_page (int page)
 {
-  int start = framebuffer.mode_info.height * page;
+  int start = framebuffer.mode_info.original_height * page;

   vbe_write (start, BOCHS_VBE_Y_OFFSET);
   return GRUB_ERR_NONE;
@@ -323,6 +323,8 @@ grub_video_bochs_setup (unsigned int width, unsigned
int height,
   /* Fill mode info details.  */
   framebuffer.mode_info.width = width;
   framebuffer.mode_info.height = height;
+  framebuffer.mode_info.original_width = width;
+  framebuffer.mode_info.original_height = height;
   framebuffer.mode_info.mode_type = GRUB_VIDEO_MODE_TYPE_RGB;
   framebuffer.mode_info.bpp = depth;
   framebuffer.mode_info.bytes_per_pixel = bytes_per_pixel;
diff --git a/grub-core/video/fb/fbblit.c b/grub-core/video/fb/fbblit.c
index 1010ef393..046b6f1b2 100644
--- a/grub-core/video/fb/fbblit.c
+++ b/grub-core/video/fb/fbblit.c
@@ -37,9 +37,9 @@
 /* Generic replacing blitter (slow).  Works for every supported format.  */
 static void
 grub_video_fbblit_replace (struct grub_video_fbblit_info *dst,
-   struct grub_video_fbblit_info *src,
-   int x, int y, int width, int height,
-   int offset_x, int offset_y)
+   struct grub_video_fbblit_info *src,
+   int x, int y, int width, int height,
+   int offset_x, int offset_y)
 {
   int i;
   int j;
@@ -62,7 +62,8 @@ grub_video_fbblit_replace (struct grub_video_fbblit_info
*dst,
   dst_color = grub_video_fb_map_rgba (src_red, src_green,
       src_blue, src_alpha);

-  set_pixel (dst, x + i, y + j, dst_color);
+  set_pixel (dst, x + trans_x(i, j, dst->mode_info),
+               y + trans_y(i,j, dst->mode_info), dst_color);
  }
     }
 }
@@ -1162,9 +1163,9 @@ alpha_dilute (grub_uint8_t bg, grub_uint8_t fg,
grub_uint8_t alpha)
 /* Generic blending blitter.  Works for every supported format.  */
 static void
 grub_video_fbblit_blend (struct grub_video_fbblit_info *dst,
- struct grub_video_fbblit_info *src,
- int x, int y, int width, int height,
- int offset_x, int offset_y)
+                 struct grub_video_fbblit_info *src,
+                 int x, int y, int width, int height,
+                 int offset_x, int offset_y)
 {
   int i;
   int j;
@@ -1195,11 +1196,11 @@ grub_video_fbblit_blend (struct
grub_video_fbblit_info *dst,
             {
               dst_color = grub_video_fb_map_rgba (src_red, src_green,
   src_blue, src_alpha);
-              set_pixel (dst, x + i, y + j, dst_color);
+              set_pixel (dst, x + trans_x(i, j, dst->mode_info), y +
trans_y(i,j, dst->mode_info), dst_color);
               continue;
             }

-          dst_color = get_pixel (dst, x + i, y + j);
+          dst_color = get_pixel (dst, x + trans_x(i, j, dst->mode_info), y
+ trans_y(i,j, dst->mode_info));

           grub_video_fb_unmap_color_int (dst, dst_color, &dst_red,
  &dst_green, &dst_blue, &dst_alpha);
@@ -1212,7 +1213,7 @@ grub_video_fbblit_blend (struct
grub_video_fbblit_info *dst,
           dst_color = grub_video_fb_map_rgba (dst_red, dst_green, dst_blue,
       dst_alpha);

-          set_pixel (dst, x + i, y + j, dst_color);
+          set_pixel (dst, x + trans_x(i, j, dst->mode_info), y +
trans_y(i,j, dst->mode_info), dst_color);
         }
     }
 }
@@ -1936,6 +1937,48 @@ grub_video_fb_dispatch_blit (struct
grub_video_fbblit_info *target,
      unsigned int width, unsigned int height,
      int offset_x, int offset_y)
 {
+  if (target->mode_info->rotation == GRUB_VIDEO_ROTATE_90)
+    {
+      int nx = y;
+      int ny = target->mode_info->width - x - 1;
+      if (oper == GRUB_VIDEO_BLIT_REPLACE)
+ {
+  /* No optimized replace operator found, use default (slow) blitter.  */
+  grub_video_fbblit_replace (target, source, nx, ny, width, height,
+ offset_x, offset_y);
+  return;
+ }
+      else
+ {
+  /* No optimized replace operator found, use default (slow) blitter.  */
+  grub_video_fbblit_blend (target, source, nx, ny, width, height,
+      offset_x, offset_y);
+  return;
+ }
+    }
+
+  /* TODO: dispatch 180 */
+
+  if (target->mode_info->rotation == GRUB_VIDEO_ROTATE_270)
+    {
+      int nx = target->mode_info->height - y - 1;
+      int ny = x;
+      if (oper == GRUB_VIDEO_BLIT_REPLACE)
+ {
+  /* No optimized replace operator found, use default (slow) blitter.  */
+  grub_video_fbblit_replace (target, source, nx, ny, width, height,
+ offset_x, offset_y);
+  return;
+ }
+      else
+ {
+  /* No optimized replace operator found, use default (slow) blitter.  */
+  grub_video_fbblit_blend (target, source, nx, ny, width, height,
+       offset_x, offset_y);
+  return;
+ }
+    }
+
   if (oper == GRUB_VIDEO_BLIT_REPLACE)
     {
       /* Try to figure out more optimized version for replace operator.  */
diff --git a/grub-core/video/fb/fbfill.c b/grub-core/video/fb/fbfill.c
index 49fa16b92..051dcded0 100644
--- a/grub-core/video/fb/fbfill.c
+++ b/grub-core/video/fb/fbfill.c
@@ -33,6 +33,7 @@
 #include <grub/types.h>
 #include <grub/safemath.h>
 #include <grub/video.h>
+#include <grub/misc.h>

 /* Generic filler that works for every supported mode.  */
 static void
@@ -185,28 +186,38 @@ grub_video_fb_fill_dispatch (struct
grub_video_fbblit_info *target,
      grub_video_color_t color, int x, int y,
      unsigned int width, unsigned int height)
 {
+  grub_video_rect_t orig = {
+    .x = x,
+    .y = y,
+    .width = width,
+    .height = height
+  };
+  grub_video_rect_t tran = grub_video_transform_rectangle (orig,
target->mode_info);
+
   /* Try to figure out more optimized version.  Note that color is already
      mapped to target format so we can make assumptions based on that.  */
   switch (target->mode_info->bytes_per_pixel)
     {
     case 4:
-      grub_video_fbfill_direct32 (target, color, x, y,
-  width, height);
+      grub_video_fbfill_direct32 (target, color, tran.x, tran.y,
+  tran.width, tran.height);
       return;
     case 3:
-      grub_video_fbfill_direct24 (target, color, x, y,
-  width, height);
+      grub_video_fbfill_direct24 (target, color, tran.x, tran.y,
+  tran.width, tran.height);
+      return;
       return;
     case 2:
-      grub_video_fbfill_direct16 (target, color, x, y,
-                                        width, height);
+      grub_video_fbfill_direct16 (target, color, tran.x, tran.y,
+  tran.width, tran.height);
       return;
     case 1:
-      grub_video_fbfill_direct8 (target, color, x, y,
-       width, height);
+      grub_video_fbfill_direct8 (target, color, tran.x, tran.y,
+  tran.width, tran.height);
       return;
     }

   /* No optimized version found, use default (slow) filler.  */
-  grub_video_fbfill (target, color, x, y, width, height);
+  grub_video_fbfill  (target, color, tran.x, tran.y,
+  tran.width, tran.height);
 }
diff --git a/grub-core/video/fb/fbutil.c b/grub-core/video/fb/fbutil.c
index 25ef39f47..4936a82ba 100644
--- a/grub-core/video/fb/fbutil.c
+++ b/grub-core/video/fb/fbutil.c
@@ -149,3 +149,59 @@ set_pixel (struct grub_video_fbblit_info *source,
       break;
     }
 }
+
+int
+trans_x(int x,int y, struct grub_video_mode_info *mode_info)
+{
+    switch (mode_info->rotation) {
+        case GRUB_VIDEO_ROTATE_90:
+            return y;
+        case GRUB_VIDEO_ROTATE_180:
+            return -x;
+        case GRUB_VIDEO_ROTATE_270:
+            return -y;
+        case GRUB_VIDEO_ROTATE_NONE:
+        default:
+            return x;
+    }
+}
+
+int
+trans_y(int x, int y, struct grub_video_mode_info *mode_info)
+{
+    switch (mode_info->rotation) {
+        case GRUB_VIDEO_ROTATE_90:
+            return -x;
+        case GRUB_VIDEO_ROTATE_180:
+            return -y;
+        case GRUB_VIDEO_ROTATE_270:
+            return x;
+        case GRUB_VIDEO_ROTATE_NONE:
+        default:
+            return y;
+    }
+}
+
+grub_video_rect_t grub_video_transform_rectangle (grub_video_rect_t r,
const struct grub_video_mode_info *mode_info)
+{
+  grub_video_rect_t n;
+  switch (mode_info->rotation)
+    {
+    case GRUB_VIDEO_ROTATE_NONE:
+      return r;
+    case GRUB_VIDEO_ROTATE_90:
+      n.width = r.height;
+      n.height = r.width;
+      n.x = r.y;
+      n.y = mode_info->width - r.x - r.width;
+      return n;
+    case GRUB_VIDEO_ROTATE_180:
+    case GRUB_VIDEO_ROTATE_270:
+      n.width = r.height;
+      n.height = r.width;
+      n.x = mode_info->height - r.y - r.height;
+      n.y = r.x;
+      return n;
+    }
+  return r;
+}
\ No newline at end of file
diff --git a/grub-core/video/fb/video_fb.c b/grub-core/video/fb/video_fb.c
index fa4ebde26..438bfde00 100644
--- a/grub-core/video/fb/video_fb.c
+++ b/grub-core/video/fb/video_fb.c
@@ -26,18 +26,12 @@
 #include <grub/bitmap.h>
 #include <grub/dl.h>
 #include <grub/safemath.h>
+#include <grub/env.h>

 GRUB_MOD_LICENSE ("GPLv3+");

 typedef grub_err_t (*grub_video_fb_doublebuf_update_screen_t) (void);
 typedef volatile void *framebuf_t;
-
-struct dirty
-{
-  int first_line;
-  int last_line;
-};
-
 static struct
 {
   struct grub_video_fbrender_target *render_target;
@@ -47,8 +41,8 @@ static struct

   unsigned int palette_size;

-  struct dirty current_dirty;
-  struct dirty previous_dirty;
+  struct grub_video_rect current_dirty;
+  struct grub_video_rect previous_dirty;

   /* For page flipping strategy.  */
   int displayed_page;           /* The page # that is the front buffer.  */
@@ -831,14 +825,38 @@ grub_video_fb_unmap_color_int (struct
grub_video_fbblit_info * source,
 }

 static void
-dirty (int y, int height)
+dirty (int x, int y, int width, int height)
 {
+  grub_video_rect_t *current_dirty = &framebuffer.current_dirty;
+  /* TODO: convert this and other functions to use rect type for cleaner
code */
+  grub_video_rect_t additive_rect = {
+    .x = x,
+    .y = y,
+    .width = width,
+    .height = height
+  };
+
+  grub_video_rect_t transformed_add_rect = grub_video_transform_rectangle
(additive_rect, &framebuffer.render_target->mode_info);
+
   if (framebuffer.render_target != framebuffer.back_target)
     return;
-  if (framebuffer.current_dirty.first_line > y)
-    framebuffer.current_dirty.first_line = y;
-  if (framebuffer.current_dirty.last_line < y + height)
-    framebuffer.current_dirty.last_line = y + height;
+
+  /* extend transformed_add_rect bounds if dirty x min is less than
current x */
+  if (transformed_add_rect.x < current_dirty->x)
+    current_dirty->x = transformed_add_rect.x;
+
+  /* extend transformed_add_rect bounds if dirty x max is greater than
current width */
+  if (transformed_add_rect.x + transformed_add_rect.width >
current_dirty->x + current_dirty->width)
+    current_dirty->width = (transformed_add_rect.x +
transformed_add_rect.width) - current_dirty->x;
+
+  /* extend transformed_add_rect bounds if dirty y min is less than
current y */
+  if (transformed_add_rect.y < current_dirty->y)
+    current_dirty->y = transformed_add_rect.y;
+
+  /* extend transformed_add_rect bounds if dirty y max is greater than
current height */
+  if (transformed_add_rect.y + transformed_add_rect.height >
current_dirty->y + current_dirty->height)
+    current_dirty->height = (transformed_add_rect.y +
transformed_add_rect.height) - current_dirty->y;
+
 }

 grub_err_t
@@ -896,14 +914,13 @@ grub_video_fb_fill_rect (grub_video_color_t color,
int x, int y,
   x += area_x;
   y += area_y;

-  dirty (y, height);
-
   /* Use fbblit_info to encapsulate rendering.  */
   target.mode_info = &framebuffer.render_target->mode_info;
   target.data = framebuffer.render_target->data;

+  dirty (x, y, width, height);
   grub_video_fb_fill_dispatch (&target, color, x, y,
-       width, height);
+                        width, height);
   return GRUB_ERR_NONE;
 }

@@ -1008,8 +1025,7 @@ grub_video_fb_blit_source (struct
grub_video_fbblit_info *source,
   target.mode_info = &framebuffer.render_target->mode_info;
   target.data = framebuffer.render_target->data;

-  /* Do actual blitting.  */
-  dirty (y, height);
+  dirty (x, y, width, height);
   grub_video_fb_dispatch_blit (&target, source, oper, x, y, width, height,
                                offset_x, offset_y);

@@ -1049,6 +1065,8 @@ grub_video_fb_scroll (grub_video_color_t color, int
dx, int dy)
 {
   int width;
   int height;
+  int tx; /* transformed scroll coords */
+  int ty; /* transformed scroll coords */
   int src_x;
   int src_y;
   int dst_x;
@@ -1058,37 +1076,42 @@ grub_video_fb_scroll (grub_video_color_t color, int
dx, int dy)
   if ((dx == 0) && (dy == 0))
     return GRUB_ERR_NONE;

-  width = framebuffer.render_target->viewport.width - grub_abs (dx);
-  height = framebuffer.render_target->viewport.height - grub_abs (dy);
-
-  dirty (framebuffer.render_target->viewport.y,
+  dirty (framebuffer.render_target->viewport.x,
+ framebuffer.render_target->viewport.y,
+ framebuffer.render_target->viewport.width,
  framebuffer.render_target->viewport.height);

-  if (dx < 0)
+  tx = trans_x(dx,dy, &framebuffer.render_target->mode_info);
+  ty = trans_y(dx,dy, &framebuffer.render_target->mode_info);
+
+  width = framebuffer.render_target->mode_info.original_width - grub_abs
(tx);
+  height = framebuffer.render_target->mode_info.original_height - grub_abs
(ty);
+
+  if (tx < 0)
     {
-      src_x = framebuffer.render_target->viewport.x - dx;
+      src_x = framebuffer.render_target->viewport.x - tx;
       dst_x = framebuffer.render_target->viewport.x;
     }
   else
     {
       src_x = framebuffer.render_target->viewport.x;
-      dst_x = framebuffer.render_target->viewport.x + dx;
+      dst_x = framebuffer.render_target->viewport.x + tx;
     }

-  if (dy < 0)
+  if (ty < 0)
     {
-      src_y = framebuffer.render_target->viewport.y - dy;
+      src_y = framebuffer.render_target->viewport.y - ty;
       dst_y = framebuffer.render_target->viewport.y;
     }
   else
     {
       src_y = framebuffer.render_target->viewport.y;
-      dst_y = framebuffer.render_target->viewport.y + dy;
+      dst_y = framebuffer.render_target->viewport.y + ty;
     }

   /* 2. Check if there is need to copy data.  */
-  if ((grub_abs (dx) < framebuffer.render_target->viewport.width)
-       && (grub_abs (dy) < framebuffer.render_target->viewport.height))
+  if ((grub_abs (tx) < framebuffer.render_target->viewport.width)
+       && (grub_abs (ty) < framebuffer.render_target->viewport.height))
     {
       /* 3. Move data in render target.  */
       struct grub_video_fbblit_info target;
@@ -1103,14 +1126,14 @@ grub_video_fb_scroll (grub_video_color_t color, int
dx, int dy)
       linelen = width * target.mode_info->bytes_per_pixel;
 #define DO_SCROLL                                                    \
       /* Check vertical direction of the move.  */                   \
-      if (dy < 0 || (dy == 0 && dx < 0))                             \
+      if (ty < 0 || (ty == 0 && tx < 0))                             \
  {                                                            \
   dst = (void *) grub_video_fb_get_video_ptr (&target,       \
       dst_x, dst_y); \
   src = (void *) grub_video_fb_get_video_ptr (&target,     \
       src_x, src_y); \
   /* 3a. Move data upwards.  */                              \
-  for (j = 0; j < height; j++)                               \
+  for (j = 0; j < height; j++)                            \
     {                                                        \
       for (i = 0; i < linelen; i++)                          \
  *(dst++) = *(src++);                             \
@@ -1129,7 +1152,7 @@ grub_video_fb_scroll (grub_video_color_t color, int
dx, int dy)
      src_y + height - 1);    \
   dst--;                                                     \
           src--;                                                     \
-  for (j = 0; j < height; j++)                               \
+  for (j = 0; j < height; j++)                            \
     {                                                        \
       for (i = 0; i < linelen; i++)                          \
  *(dst--) = *(src--);                                 \
@@ -1186,12 +1209,12 @@ grub_video_fb_scroll (grub_video_color_t color, int
dx, int dy)
         dy = -framebuffer.render_target->viewport.height;

       grub_video_fb_fill_rect (color, 0,
framebuffer.render_target->viewport.height + dy,
-                                framebuffer.render_target->viewport.width,
-dy);
+       framebuffer.render_target->viewport.width, -dy);
     }

   /* 4b. Fill left & right parts.  */
   if (dx > 0)
-    grub_video_fb_fill_rect (color, 0, 0,
+   grub_video_fb_fill_rect (color, 0, 0,
                               dx,
framebuffer.render_target->viewport.height);
   else if (dx < 0)
     {
@@ -1199,7 +1222,7 @@ grub_video_fb_scroll (grub_video_color_t color, int
dx, int dy)
         dx = -framebuffer.render_target->viewport.width;

       grub_video_fb_fill_rect (color,
framebuffer.render_target->viewport.width + dx, 0,
-                                -dx,
framebuffer.render_target->viewport.height);
+       -dx, framebuffer.render_target->viewport.height);
     }

   return GRUB_ERR_NONE;
@@ -1229,6 +1252,9 @@ grub_video_fb_create_render_target (struct
grub_video_fbrender_target **result,
   /* TODO: Implement other types too.
      Currently only 32bit render targets are supported.  */

+  /* only used by text_layers, so do not rotate */
+  target->mode_info.rotation = GRUB_VIDEO_ROTATE_NONE;
+
   /* Mark render target as allocated.  */
   target->is_allocated = 1;

@@ -1254,6 +1280,8 @@ grub_video_fb_create_render_target (struct
grub_video_fbrender_target **result,
   /* Setup render target format.  */
   target->mode_info.width = width;
   target->mode_info.height = height;
+  target->mode_info.original_width = width;
+  target->mode_info.original_height = height;
   switch (mode_type)
     {
     case GRUB_VIDEO_MODE_TYPE_INDEX_COLOR
@@ -1337,29 +1365,51 @@ grub_video_fb_create_render_target_from_pointer
(struct grub_video_fbrender_targ

   grub_memcpy (&(target->mode_info), mode_info, sizeof
(target->mode_info));

+  const char *rot_env = grub_env_get("rotation");
+
+  if (!rot_env) {
+        target->mode_info.rotation = GRUB_VIDEO_ROTATE_NONE;
+    } else if (grub_strcmp(rot_env, "90") == 0) {
+        target->mode_info.rotation = GRUB_VIDEO_ROTATE_90;
+    } else if (grub_strcmp(rot_env, "270") == 0) {
+        target->mode_info.rotation = GRUB_VIDEO_ROTATE_270;
+    } else {
+        target->mode_info.rotation = GRUB_VIDEO_ROTATE_NONE;
+    }
+
+  target->mode_info.original_width = mode_info->width;
+  target->mode_info.original_height = mode_info->height;
+
+  if (target->mode_info.rotation == GRUB_VIDEO_ROTATE_90
+      || target->mode_info.rotation == GRUB_VIDEO_ROTATE_270)
+    {
+      target->mode_info.width = target->mode_info.original_height;
+      target->mode_info.height = target->mode_info.original_width;
+    }
+
   /* Reset viewport, region and area to match new mode.  */
   target->viewport.x = 0;
   target->viewport.y = 0;
-  target->viewport.width = mode_info->width;
-  target->viewport.height = mode_info->height;
+  target->viewport.width = target->mode_info.width;
+  target->viewport.height = target->mode_info.height;

   target->region.x = 0;
   target->region.y = 0;
-  target->region.width = mode_info->width;
-  target->region.height = mode_info->height;
+  target->region.width = target->mode_info.width;
+  target->region.height = target->mode_info.height;

   target->area_enabled = 0;
   target->area.x = 0;
   target->area.y = 0;
-  target->area.width = mode_info->width;
-  target->area.height = mode_info->height;
+  target->area.width = target->mode_info.width;
+  target->area.height = target->mode_info.height;
   target->area_offset_x = 0;
   target->area_offset_y = 0;

   /* Clear render target with black and maximum transparency.  */
-  for (y = 0; y < mode_info->height; y++)
+  for (y = 0; y < target->mode_info.original_height; y++)
     grub_memset (target->data + mode_info->pitch * y, 0,
- mode_info->bytes_per_pixel * mode_info->width);
+ mode_info->bytes_per_pixel * target->mode_info.original_width);

   /* Save result to caller.  */
   *result = target;
@@ -1413,31 +1463,34 @@ grub_video_fb_get_active_render_target (struct
grub_video_fbrender_target **targ
   return GRUB_ERR_NONE;
 }

-static grub_err_t
-doublebuf_blit_update_screen (void)
-{
-  if (framebuffer.current_dirty.first_line
-      <= framebuffer.current_dirty.last_line)
-    {
-      grub_size_t copy_size;
-
-      if (grub_sub (framebuffer.current_dirty.last_line,
-    framebuffer.current_dirty.first_line, &copy_size) ||
-  grub_mul (framebuffer.back_target->mode_info.pitch, copy_size,
&copy_size))
- {
-  /* Shouldn't happen, but if it does we've a bug. */
-  return GRUB_ERR_BUG;
- }
-
-      grub_memcpy ((char *) framebuffer.pages[0] +
framebuffer.current_dirty.first_line *
-   framebuffer.back_target->mode_info.pitch,
-   (char *) framebuffer.back_target->data +
framebuffer.current_dirty.first_line *
-   framebuffer.back_target->mode_info.pitch,
-   copy_size);
+/* transfer 2D regions, one row of pixels at a time */
+static grub_err_t doublebuf_blit_update_screen(void) {
+  if (framebuffer.current_dirty.height > 0 ||
framebuffer.current_dirty.width > 0) {
+    /* byte size of transformed_add_rect row */
+    grub_size_t row_size = framebuffer.current_dirty.width *
framebuffer.back_target->mode_info.bytes_per_pixel;
+
+    /* address of transformed_add_rect's origin on render target */
+    char *src_base = (char *)framebuffer.back_target->data +
+                     framebuffer.current_dirty.y *
framebuffer.back_target->mode_info.pitch +
+                     framebuffer.current_dirty.x *
framebuffer.back_target->mode_info.bytes_per_pixel;
+
+    /* address of transformed_add_rect's origin on display target */
+    char *dst_base = (char *)framebuffer.pages[0] +
+                     framebuffer.current_dirty.y *
framebuffer.back_target->mode_info.pitch +
+                     framebuffer.current_dirty.x *
framebuffer.back_target->mode_info.bytes_per_pixel;
+
+    /* blit each row from render_target to display */
+    grub_size_t pitch = framebuffer.back_target->mode_info.pitch;
+    for (unsigned int y = 0; y < framebuffer.current_dirty.height; y++) {
+      grub_memcpy(dst_base + y * pitch, src_base + y * pitch, row_size);
     }
-  framebuffer.current_dirty.first_line
-    = framebuffer.back_target->mode_info.height;
-  framebuffer.current_dirty.last_line = 0;
+  }
+
+  /* reset transformed_add_rect */
+  framebuffer.current_dirty.y =
framebuffer.back_target->mode_info.original_height;
+  framebuffer.current_dirty.height = 0;
+  framebuffer.current_dirty.x =
framebuffer.back_target->mode_info.original_width;
+  framebuffer.current_dirty.width = 0;

   return GRUB_ERR_NONE;
 }
@@ -1470,62 +1523,74 @@ grub_video_fb_doublebuf_blit_init (struct
grub_video_fbrender_target **back,
   framebuffer.pages[0] = framebuf;
   framebuffer.displayed_page = 0;
   framebuffer.render_page = 0;
-  framebuffer.current_dirty.first_line = mode_info.height;
-  framebuffer.current_dirty.last_line = 0;
+  framebuffer.current_dirty.y =
framebuffer.back_target->mode_info.original_height;
+  framebuffer.current_dirty.height = 0;
+  framebuffer.current_dirty.x =
framebuffer.back_target->mode_info.original_width;
+  framebuffer.current_dirty.width = 0;

   return GRUB_ERR_NONE;
 }

-static grub_err_t
-doublebuf_pageflipping_update_screen (void)
+static grub_err_t
+doublebuf_pageflipping_update_screen(void)
 {
   int new_displayed_page;
   grub_err_t err;
-  int first_line, last_line;
-
-  first_line = framebuffer.current_dirty.first_line;
-  last_line = framebuffer.current_dirty.last_line;
-  if (first_line > framebuffer.previous_dirty.first_line)
-    first_line = framebuffer.previous_dirty.first_line;
-  if (last_line < framebuffer.previous_dirty.last_line)
-    last_line = framebuffer.previous_dirty.last_line;

-  if (first_line <= last_line)
-    {
-      grub_size_t copy_size;
-
-      if (grub_sub (last_line, first_line, &copy_size) ||
-  grub_mul (framebuffer.back_target->mode_info.pitch, copy_size,
&copy_size))
- {
-  /* Shouldn't happen, but if it does we've a bug. */
-  return GRUB_ERR_BUG;
- }
-
-      grub_memcpy ((char *) framebuffer.pages[framebuffer.render_page] +
first_line *
-   framebuffer.back_target->mode_info.pitch,
-   (char *) framebuffer.back_target->data + first_line *
-   framebuffer.back_target->mode_info.pitch,
-   copy_size);
+  /* compare current and previous dirty_rects, and use greatest extents */
+  unsigned int min_x = framebuffer.current_dirty.x;
+  unsigned int min_y = framebuffer.current_dirty.y;
+  unsigned int max_x = framebuffer.current_dirty.x +
framebuffer.current_dirty.width;
+  unsigned int max_y = framebuffer.current_dirty.y +
framebuffer.current_dirty.height;
+  if (framebuffer.previous_dirty.x < min_x)
+    min_x = framebuffer.previous_dirty.x;
+  if (framebuffer.previous_dirty.y < min_y)
+    min_y = framebuffer.previous_dirty.y;
+  if (framebuffer.previous_dirty.x + framebuffer.previous_dirty.width >
max_x)
+    max_x = framebuffer.previous_dirty.x +
framebuffer.previous_dirty.width;
+  if (framebuffer.previous_dirty.y + framebuffer.previous_dirty.height >
max_y)
+    max_y = framebuffer.previous_dirty.y +
framebuffer.previous_dirty.height;
+  int dirty_width = max_x - min_x;
+  int dirty_height = max_y - min_y;
+
+  /* check if there is anything to do */
+  if (dirty_width > 0 && dirty_height > 0) {
+    /* byte size of dirty row */
+    grub_size_t row_size = dirty_width *
framebuffer.back_target->mode_info.bytes_per_pixel;
+
+    /* render target base address */
+    char *src_base = (char *)framebuffer.back_target->data + min_y *
framebuffer.back_target->mode_info.pitch + min_x *
framebuffer.back_target->mode_info.bytes_per_pixel;
+
+    /* display target base address */
+    char *dst_base = (char *)framebuffer.pages[framebuffer.render_page] +
min_y * framebuffer.back_target->mode_info.pitch + min_x *
framebuffer.back_target->mode_info.bytes_per_pixel;
+
+    /* blit each row from render_target to display */
+    grub_size_t pitch = framebuffer.back_target->mode_info.pitch;
+    for (int y = 0; y < dirty_height; y++) {
+      grub_memcpy(dst_base + y * pitch, src_base + y * pitch, row_size);
     }
+  }

+  /* reset transformed_add_rect */
   framebuffer.previous_dirty = framebuffer.current_dirty;
-  framebuffer.current_dirty.first_line
-    = framebuffer.back_target->mode_info.height;
-  framebuffer.current_dirty.last_line = 0;
+  framebuffer.current_dirty.y =
framebuffer.back_target->mode_info.original_height;
+  framebuffer.current_dirty.height = 0;
+  framebuffer.current_dirty.x =
framebuffer.back_target->mode_info.original_width;
+  framebuffer.current_dirty.width = 0;

-  /* Swap the page numbers in the framebuffer struct.  */
+  /* Swap the page numbers in the framebuffer struct. */
   new_displayed_page = framebuffer.render_page;
   framebuffer.render_page = framebuffer.displayed_page;
   framebuffer.displayed_page = new_displayed_page;

   err = framebuffer.set_page (framebuffer.displayed_page);
-  if (err)
+  if (err)
     {
-      /* Restore previous state.  */
-      framebuffer.render_page = framebuffer.displayed_page;
-      framebuffer.displayed_page = new_displayed_page;
-      return err;
-    }
+      /* Restore previous state. */
+    framebuffer.render_page = framebuffer.displayed_page;
+    framebuffer.displayed_page = new_displayed_page;
+    return err;
+  }

   return GRUB_ERR_NONE;
 }
@@ -1570,12 +1635,17 @@ doublebuf_pageflipping_init (struct
grub_video_mode_info *mode_info,
   framebuffer.pages[0] = page0_ptr;
   framebuffer.pages[1] = page1_ptr;

-  framebuffer.current_dirty.first_line
-    = framebuffer.back_target->mode_info.height;
-  framebuffer.current_dirty.last_line = 0;
-  framebuffer.previous_dirty.first_line
-    = framebuffer.back_target->mode_info.height;
-  framebuffer.previous_dirty.last_line = 0;
+  /* reset current_dirty rect */
+  framebuffer.current_dirty.y =
framebuffer.back_target->mode_info.original_height;
+  framebuffer.current_dirty.height = 0;
+  framebuffer.current_dirty.x =
framebuffer.back_target->mode_info.original_width;
+  framebuffer.current_dirty.width = 0;
+
+   /* reset previous_dirty rect */
+  framebuffer.previous_dirty.y =
framebuffer.back_target->mode_info.original_height;
+  framebuffer.previous_dirty.height = 0;
+  framebuffer.previous_dirty.x =
framebuffer.back_target->mode_info.original_width;
+  framebuffer.previous_dirty.width = 0;

   /* Set the framebuffer memory data pointer and display the right page.
 */
   err = set_page_in (framebuffer.displayed_page);
@@ -1661,9 +1731,11 @@ grub_video_fb_setup (unsigned int mode_type,
unsigned int mode_mask,
   framebuffer.displayed_page = 0;
   framebuffer.render_page = 0;
   framebuffer.set_page = 0;
-  framebuffer.current_dirty.first_line
-    = framebuffer.back_target->mode_info.height;
-  framebuffer.current_dirty.last_line = 0;
+ /* reset transformed_add_rect */
+  framebuffer.current_dirty.y =
framebuffer.back_target->mode_info.original_height;
+  framebuffer.current_dirty.height = 0;
+  framebuffer.current_dirty.x =
framebuffer.back_target->mode_info.original_width;
+  framebuffer.current_dirty.width = 0;

   mode_info->mode_type &= ~GRUB_VIDEO_MODE_TYPE_DOUBLE_BUFFERED;

@@ -1694,6 +1766,9 @@ grub_video_fb_get_info_and_fini (struct
grub_video_mode_info *mode_info,
   grub_memcpy (mode_info, &(framebuffer.back_target->mode_info),
        sizeof (*mode_info));

+  mode_info->width = framebuffer.back_target->mode_info.original_width;
+  mode_info->height = framebuffer.back_target->mode_info.original_height;
+
   /* We are about to load a kernel.  Switch back to page zero, since some
      kernel drivers expect that.  */
   if (framebuffer.set_page && framebuffer.displayed_page != 0)
diff --git a/include/grub/fbutil.h b/include/grub/fbutil.h
index 78a1ab3b4..ad625bff9 100644
--- a/include/grub/fbutil.h
+++ b/include/grub/fbutil.h
@@ -61,4 +61,13 @@ grub_video_color_t get_pixel (struct
grub_video_fbblit_info *source,
 void set_pixel (struct grub_video_fbblit_info *source,
                 unsigned int x, unsigned int y, grub_video_color_t color);

+int
+trans_x(int x,int y, struct grub_video_mode_info *mode_info);
+
+int
+trans_y(int x, int y, struct grub_video_mode_info *mode_info);
+
+grub_video_rect_t grub_video_transform_rectangle (grub_video_rect_t r,
+                                                  const struct
grub_video_mode_info *mode_info);
+
 #endif /* ! GRUB_VBEUTIL_MACHINE_HEADER */
diff --git a/include/grub/video.h b/include/grub/video.h
index 9dac0f379..f05e70b26 100644
--- a/include/grub/video.h
+++ b/include/grub/video.h
@@ -75,6 +75,14 @@ typedef enum grub_video_mode_type
     GRUB_VIDEO_MODE_TYPE_INFO_MASK        = 0x00FF0000,
   } grub_video_mode_type_t;

+enum grub_video_rotation
+  {
+    GRUB_VIDEO_ROTATE_NONE,
+    GRUB_VIDEO_ROTATE_90,
+    GRUB_VIDEO_ROTATE_180,
+    GRUB_VIDEO_ROTATE_270
+  };
+
 /* The basic render target representing the whole display.  This always
    renders to the back buffer when double-buffering is in use.  */
 #define GRUB_VIDEO_RENDER_TARGET_DISPLAY \
@@ -122,12 +130,20 @@ enum grub_video_blit_operators

 struct grub_video_mode_info
 {
-  /* Width of the screen.  */
+  /* Width of the screen, before the rotation.  */
+  unsigned int original_width;
+
+  /* Height of the screen, before the rotation.  */
+  unsigned int original_height;
+
+  /* Width of the screen, after the rotation.  */
   unsigned int width;

-  /* Height of the screen.  */
+  /* Height of the screen, after the rotation.  */
   unsigned int height;

+  enum grub_video_rotation rotation;
+
   /* Mode type bitmask.  Contains information like is it Index color or
      RGB mode.  */
   grub_video_mode_type_t mode_type;
-- 
2.34.1

--000000000000b429c006197cbe39
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">From 79d5934af355f360a78438e0132b788a0f626ec9 Mon Sep 17 0=
0:00:00 2001<br>From: kbader94 &lt;<a href=3D"mailto:kyle.bader94@gmail.com=
">kyle.bader94@gmail.com</a>&gt;<br>Date: Sun, 26 May 2024 13:17:45 -0600<b=
r>Subject: [PATCH] PRELIMINARY framebuffer rotation patch<br><br>This patch=
 contains the minimum changes required to implement framebuffer orientation=
 rotation.<br><br>More and more frequently GNU/linux users are using nonsta=
ndard display orientations, such as portrait orientations. While linux supp=
orts rotating the framebuffer on startup via the fbcon=3Drotate:&lt;val&gt;=
 paramater, this parameter has no effect on GRUB, and GRUB has no alternati=
ve parameters to set the framebuffer rotation. This feature has previously =
been proposed, with an attempted patch here: <a href=3D"https://lists.gnu.o=
rg/archive/html/grub-devel/2010-02/msg00158.html">https://lists.gnu.org/arc=
hive/html/grub-devel/2010-02/msg00158.html</a>.<br><br>This patch implement=
s a basic framebuffer rotation by:<br>=C2=A0 =C2=A0* =C2=A0adding a rotatio=
n env_var<br>=C2=A0 =C2=A0* =C2=A0modifying the dirty function to support 2=
d dirty regions, with accompanying changes to doublebuf_pageflipping_update=
_screen and doublebuf_blit_update_screen, and associated init functions.<br=
>=C2=A0 =C2=A0* =C2=A0modifying mode_info to contain orignal_width and orig=
ina_height<br>=C2=A0 =C2=A0* =C2=A0modifying the blitting function to trans=
form coordinates to account for rotation<br>=C2=A0 =C2=A0* =C2=A0modifying =
the fbfill function as above<br>=C2=A0 =C2=A0* =C2=A0modifying the scroll f=
unction as above<br>=C2=A0 =C2=A0* =C2=A0modifying individual drivers(bochs=
.c) to use the original_sizes instead of the width and height<br><br>grub-c=
ore/video/fb/video_fb.c - dirty changes:<br><br>=C2=A0 =C2=A0The current im=
plementation of the dirty function only tracks changes to the y coordinates=
. This means updating even a small 2d region such as a single 16*16 charact=
er requires updating the entire &lt;screen_width&gt;*16 pixels. This patch =
revises the dirty methods to operate on 2d regions. This means the doublebu=
f functions responsible for updating the screen, doublebuf_blit_update_scre=
en and doublebuf_pageflipping_update_screen, also have to be changed so the=
y make multiple copies, one for each row of pixels to be updated, instead o=
f a single copy for the entire contigous block of pixels contained in the f=
ramebuffer.<br><br>include/grub/video.h mode_info - changes<br><br>=C2=A0 =
=C2=A0We need to differentiate the physical framebuffer size from the rende=
r area size, which is done by adding original_height and orignal_width memb=
ers to mode_info. Additionally, the rotation for the framebuffer will be sp=
efied by setting the new rotation member contained within mode_info<br><br>=
grub-core/video/fb/fbutil.c - add trans_x and trans_y helper functions<br><=
br>=C2=A0 =C2=A0These functions are used by the fbblit and fbfill functions=
 to transform coordinates prior to drawing.<br><br>grub-core/video/fb/fbbli=
t.c - check target rotation and transform appropriately<br><br>=C2=A0 =C2=
=A0As an initial proof of concept only the slow blitting operation is imple=
mented, however the same logic can easily be applied to other blitting oper=
ations and color formats.<br><br>grub-core/video/bochs.c - video driver cha=
nges requires<br><br>=C2=A0 =C2=A0Some video drivers may need changes to ac=
count for the fact that mode_info.width and height may not reflect the actu=
al width and height of the screen and/or framebuffer. The only driver I&#39=
;ve implemented and tested these changes on is the bochs.c driver.<br><br>F=
urther work required<br><br>=C2=A0 =C2=A0This patch is not final and is pre=
sented as a proof of concept, for your consideration and feedback. It works=
 in qemu, however other drivers besides bochs.c have yet to be implemented.=
 Additionally other blitting formats can be made to support rotations with =
optimized blitters, currently only the generic blitter is supported.<br><br=
>Setting the rotation<br><br>=C2=A0 =C2=A0The rotation can be set by settin=
g the rotation env var to 0, 90, or 270 by either entering the command set =
rotation=3D&lt;rotation&gt;, or placing the command in the grub.cfg file.<b=
r><br>=C2=A0Changes to be committed:<br>	modified: =C2=A0 grub-core/video/b=
ochs.c<br>	modified: =C2=A0 grub-core/video/fb/fbblit.c<br>	modified: =C2=
=A0 grub-core/video/fb/fbfill.c<br>	modified: =C2=A0 grub-core/video/fb/fbu=
til.c<br>	modified: =C2=A0 grub-core/video/fb/video_fb.c<br>	modified: =C2=
=A0 include/grub/fbutil.h<br>	modified: =C2=A0 include/grub/video.h<br>---<=
br>=C2=A0grub-core/video/bochs.c =C2=A0 =C2=A0 =C2=A0 | =C2=A0 4 +-<br>=C2=
=A0grub-core/video/fb/fbblit.c =C2=A0 | =C2=A063 +++++--<br>=C2=A0grub-core=
/video/fb/fbfill.c =C2=A0 | =C2=A029 +++-<br>=C2=A0grub-core/video/fb/fbuti=
l.c =C2=A0 | =C2=A056 +++++++<br>=C2=A0grub-core/video/fb/video_fb.c | 307 =
+++++++++++++++++++++-------------<br>=C2=A0include/grub/fbutil.h =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 | =C2=A0 9 +<br>=C2=A0include/grub/video.h =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0| =C2=A020 ++-<br>=C2=A07 files changed, 350 insert=
ions(+), 138 deletions(-)<br><br>diff --git a/grub-core/video/bochs.c b/gru=
b-core/video/bochs.c<br>index edc651697..5937d7486 100644<br>--- a/grub-cor=
e/video/bochs.c<br>+++ b/grub-core/video/bochs.c<br>@@ -172,7 +172,7 @@ gru=
b_video_bochs_video_fini (void)<br>=C2=A0static grub_err_t<br>=C2=A0doubleb=
uf_pageflipping_set_page (int page)<br>=C2=A0{<br>- =C2=A0int start =3D fra=
mebuffer.mode_info.height * page;<br>+ =C2=A0int start =3D framebuffer.mode=
_info.original_height * page;<br>=C2=A0<br>=C2=A0 =C2=A0vbe_write (start, B=
OCHS_VBE_Y_OFFSET);<br>=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>@@ -323,6 +323=
,8 @@ grub_video_bochs_setup (unsigned int width, unsigned int height,<br>=
=C2=A0 =C2=A0/* Fill mode info details. =C2=A0*/<br>=C2=A0 =C2=A0framebuffe=
r.mode_info.width =3D width;<br>=C2=A0 =C2=A0framebuffer.mode_info.height =
=3D height;<br>+ =C2=A0framebuffer.mode_info.original_width =3D width;<br>+=
 =C2=A0framebuffer.mode_info.original_height =3D height;<br>=C2=A0 =C2=A0fr=
amebuffer.mode_info.mode_type =3D GRUB_VIDEO_MODE_TYPE_RGB;<br>=C2=A0 =C2=
=A0framebuffer.mode_info.bpp =3D depth;<br>=C2=A0 =C2=A0framebuffer.mode_in=
fo.bytes_per_pixel =3D bytes_per_pixel;<br>diff --git a/grub-core/video/fb/=
fbblit.c b/grub-core/video/fb/fbblit.c<br>index 1010ef393..046b6f1b2 100644=
<br>--- a/grub-core/video/fb/fbblit.c<br>+++ b/grub-core/video/fb/fbblit.c<=
br>@@ -37,9 +37,9 @@<br>=C2=A0/* Generic replacing blitter (slow).=C2=A0 Wo=
rks for every supported format. =C2=A0*/<br>=C2=A0static void<br>=C2=A0grub=
_video_fbblit_replace (struct grub_video_fbblit_info *dst,<br>-			 =C2=A0 s=
truct grub_video_fbblit_info *src,<br>-			 =C2=A0 int x, int y, int width, =
int height,<br>-			 =C2=A0 int offset_x, int offset_y)<br>+				 =C2=A0 stru=
ct grub_video_fbblit_info *src,<br>+				 =C2=A0 int x, int y, int width, in=
t height,<br>+				 =C2=A0 int offset_x, int offset_y)<br>=C2=A0{<br>=C2=A0 =
=C2=A0int i;<br>=C2=A0 =C2=A0int j;<br>@@ -62,7 +62,8 @@ grub_video_fbblit_=
replace (struct grub_video_fbblit_info *dst,<br>=C2=A0	 =C2=A0dst_color =3D=
 grub_video_fb_map_rgba (src_red, src_green,<br>=C2=A0					 =C2=A0 =C2=A0 =
=C2=A0src_blue, src_alpha);<br>=C2=A0<br>-	 =C2=A0set_pixel (dst, x + i, y =
+ j, dst_color);<br>+	 =C2=A0set_pixel (dst, x + trans_x(i, j, dst-&gt;mode=
_info), <br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 y + trans_y(=
i,j, dst-&gt;mode_info), dst_color);<br>=C2=A0	}<br>=C2=A0 =C2=A0 =C2=A0}<b=
r>=C2=A0}<br>@@ -1162,9 +1163,9 @@ alpha_dilute (grub_uint8_t bg, grub_uint=
8_t fg, grub_uint8_t alpha)<br>=C2=A0/* Generic blending blitter.=C2=A0 Wor=
ks for every supported format. =C2=A0*/<br>=C2=A0static void<br>=C2=A0grub_=
video_fbblit_blend (struct grub_video_fbblit_info *dst,<br>-			 struct grub=
_video_fbblit_info *src,<br>-			 int x, int y, int width, int height,<br>-	=
		 int offset_x, int offset_y)<br>+				 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 struct grub_video_fbblit_info *src,<br>+				 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int x, int y, int width, i=
nt height,<br>+				 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 int offset_x, int offset_y)<br>=C2=A0{<br>=C2=A0 =C2=A0int i;<br>=C2=A0 =
=C2=A0int j;<br>@@ -1195,11 +1196,11 @@ grub_video_fbblit_blend (struct gru=
b_video_fbblit_info *dst,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0{<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dst_color =
=3D grub_video_fb_map_rgba (src_red, src_green,<br>=C2=A0						 =C2=A0src_b=
lue, src_alpha);<br>- =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0set_p=
ixel (dst, x + i, y + j, dst_color);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0set_pixel (dst, x + trans_x(i, j, dst-&gt;mode_info), y + =
trans_y(i,j, dst-&gt;mode_info), dst_color);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0continue;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0}<br>=C2=A0<br>- =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dst_color =
=3D get_pixel (dst, x + i, y + j);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0d=
st_color =3D get_pixel (dst, x + trans_x(i, j, dst-&gt;mode_info), y + tran=
s_y(i,j, dst-&gt;mode_info));<br>=C2=A0<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_video_fb_unmap_color_int (dst, dst_color, &amp;dst_red,<br>=
=C2=A0					 &amp;dst_green, &amp;dst_blue, &amp;dst_alpha);<br>@@ -1212,7 +=
1213,7 @@ grub_video_fbblit_blend (struct grub_video_fbblit_info *dst,<br>=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dst_color =3D grub_video_fb_map_rg=
ba (dst_red, dst_green, dst_blue,<br>=C2=A0					 =C2=A0 =C2=A0 =C2=A0dst_al=
pha);<br>=C2=A0<br>- =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0set_pixel (dst, x + =
i, y + j, dst_color);<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0set_pixel (dst=
, x + trans_x(i, j, dst-&gt;mode_info), y + trans_y(i,j, dst-&gt;mode_info)=
, dst_color);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>=C2=A0 =C2=A0 =C2=
=A0}<br>=C2=A0}<br>@@ -1936,6 +1937,48 @@ grub_video_fb_dispatch_blit (stru=
ct grub_video_fbblit_info *target,<br>=C2=A0			 =C2=A0 =C2=A0 unsigned int =
width, unsigned int height,<br>=C2=A0			 =C2=A0 =C2=A0 int offset_x, int of=
fset_y)<br>=C2=A0{<br>+ =C2=A0if (target-&gt;mode_info-&gt;rotation =3D=3D =
GRUB_VIDEO_ROTATE_90)<br>+ =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0int nx =
=3D y;<br>+ =C2=A0 =C2=A0 =C2=A0int ny =3D target-&gt;mode_info-&gt;width -=
 x - 1;<br>+ =C2=A0 =C2=A0 =C2=A0if (oper =3D=3D GRUB_VIDEO_BLIT_REPLACE)<b=
r>+	{<br>+	 =C2=A0/* No optimized replace operator found, use default (slow=
) blitter. =C2=A0*/<br>+	 =C2=A0grub_video_fbblit_replace (target, source, =
nx, ny, width, height,<br>+					offset_x, offset_y);<br>+	 =C2=A0return;<br=
>+	}<br>+ =C2=A0 =C2=A0 =C2=A0else<br>+	{<br>+	 =C2=A0/* No optimized repla=
ce operator found, use default (slow) blitter. =C2=A0*/<br>+	 =C2=A0grub_vi=
deo_fbblit_blend (target, source, nx, ny, width, height,<br>+				 =C2=A0 =
=C2=A0 =C2=A0offset_x, offset_y);<br>+	 =C2=A0return;<br>+	}<br>+ =C2=A0 =
=C2=A0}<br>+<br>+ =C2=A0/* TODO: dispatch 180 */<br>+<br>+ =C2=A0if (target=
-&gt;mode_info-&gt;rotation =3D=3D GRUB_VIDEO_ROTATE_270)<br>+ =C2=A0 =C2=
=A0{<br>+ =C2=A0 =C2=A0 =C2=A0int nx =3D target-&gt;mode_info-&gt;height - =
y - 1;<br>+ =C2=A0 =C2=A0 =C2=A0int ny =3D x;<br>+ =C2=A0 =C2=A0 =C2=A0if (=
oper =3D=3D GRUB_VIDEO_BLIT_REPLACE)<br>+	{<br>+	 =C2=A0/* No optimized rep=
lace operator found, use default (slow) blitter. =C2=A0*/<br>+	 =C2=A0grub_=
video_fbblit_replace (target, source, nx, ny, width, height,<br>+					 offs=
et_x, offset_y);<br>+	 =C2=A0return;<br>+	}<br>+ =C2=A0 =C2=A0 =C2=A0else<b=
r>+	{<br>+	 =C2=A0/* No optimized replace operator found, use default (slow=
) blitter. =C2=A0*/<br>+	 =C2=A0grub_video_fbblit_blend (target, source, nx=
, ny, width, height,<br>+				 =C2=A0 =C2=A0 =C2=A0 offset_x, offset_y);<br>=
+	 =C2=A0return;<br>+	}<br>+ =C2=A0 =C2=A0}<br>+<br>=C2=A0 =C2=A0if (oper =
=3D=3D GRUB_VIDEO_BLIT_REPLACE)<br>=C2=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* Try to figure out more optimized version for replace operat=
or. =C2=A0*/<br>diff --git a/grub-core/video/fb/fbfill.c b/grub-core/video/=
fb/fbfill.c<br>index 49fa16b92..051dcded0 100644<br>--- a/grub-core/video/f=
b/fbfill.c<br>+++ b/grub-core/video/fb/fbfill.c<br>@@ -33,6 +33,7 @@<br>=C2=
=A0#include &lt;grub/types.h&gt;<br>=C2=A0#include &lt;grub/safemath.h&gt;<=
br>=C2=A0#include &lt;grub/video.h&gt;<br>+#include &lt;grub/misc.h&gt;<br>=
=C2=A0<br>=C2=A0/* Generic filler that works for every supported mode. =C2=
=A0*/<br>=C2=A0static void<br>@@ -185,28 +186,38 @@ grub_video_fb_fill_disp=
atch (struct grub_video_fbblit_info *target,<br>=C2=A0			 =C2=A0 =C2=A0 gru=
b_video_color_t color, int x, int y,<br>=C2=A0			 =C2=A0 =C2=A0 unsigned in=
t width, unsigned int height)<br>=C2=A0{<br>+ =C2=A0grub_video_rect_t orig =
=3D {<br>+ =C2=A0 =C2=A0.x =3D x,<br>+ =C2=A0 =C2=A0.y =3D y,<br>+ =C2=A0 =
=C2=A0.width =3D width,<br>+ =C2=A0 =C2=A0.height =3D height<br>+ =C2=A0};<=
br>+ =C2=A0grub_video_rect_t tran =3D grub_video_transform_rectangle (orig,=
 target-&gt;mode_info);<br>+ =C2=A0<br>=C2=A0 =C2=A0/* Try to figure out mo=
re optimized version.=C2=A0 Note that color is already<br>=C2=A0 =C2=A0 =C2=
=A0 mapped to target format so we can make assumptions based on that. =C2=
=A0*/<br>=C2=A0 =C2=A0switch (target-&gt;mode_info-&gt;bytes_per_pixel)<br>=
=C2=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0case 4:<br>- =C2=A0 =C2=A0 =C2=
=A0grub_video_fbfill_direct32 (target, color, x, y,<br>-				 =C2=A0width, h=
eight);<br>+ =C2=A0 =C2=A0 =C2=A0grub_video_fbfill_direct32 (target, color,=
 tran.x, tran.y,<br>+				 =C2=A0tran.width, tran.height);<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0return;<br>=C2=A0 =C2=A0 =C2=A0case 3:<br>- =C2=A0 =C2=A0 =C2=
=A0grub_video_fbfill_direct24 (target, color, x, y,<br>-				 =C2=A0width, h=
eight);<br>+ =C2=A0 =C2=A0 =C2=A0grub_video_fbfill_direct24 (target, color,=
 tran.x, tran.y,<br>+				 =C2=A0tran.width, tran.height);<br>+ =C2=A0 =C2=
=A0 =C2=A0return;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>=C2=A0 =C2=A0 =
=C2=A0case 2:<br>- =C2=A0 =C2=A0 =C2=A0grub_video_fbfill_direct16 (target, =
color, x, y,<br>- =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0width, height);<br>+ =C2=A0 =C2=A0 =C2=A0grub_video_fbfill_direct=
16 (target, color, tran.x, tran.y,<br>+				 =C2=A0tran.width, tran.height);=
<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>=C2=A0 =C2=A0 =C2=A0case 1:<br>- =
=C2=A0 =C2=A0 =C2=A0grub_video_fbfill_direct8 (target, color, x, y,<br>-			=
	 =C2=A0 =C2=A0 =C2=A0 width, height);<br>+ =C2=A0 =C2=A0 =C2=A0grub_video_=
fbfill_direct8 (target, color, tran.x, tran.y,<br>+				 =C2=A0tran.width, t=
ran.height);<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0return;<br>=C2=A0 =C2=A0 =C2=A0}=
<br>=C2=A0<br>=C2=A0 =C2=A0/* No optimized version found, use default (slow=
) filler. =C2=A0*/<br>- =C2=A0grub_video_fbfill (target, color, x, y, width=
, height);<br>+ =C2=A0grub_video_fbfill =C2=A0(target, color, tran.x, tran.=
y,<br>+				 =C2=A0tran.width, tran.height);<br>=C2=A0}<br>diff --git a/grub=
-core/video/fb/fbutil.c b/grub-core/video/fb/fbutil.c<br>index 25ef39f47..4=
936a82ba 100644<br>--- a/grub-core/video/fb/fbutil.c<br>+++ b/grub-core/vid=
eo/fb/fbutil.c<br>@@ -149,3 +149,59 @@ set_pixel (struct grub_video_fbblit_=
info *source,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>=C2=A0 =C2=A0 =C2=A0}=
<br>=C2=A0}<br>+<br>+int <br>+trans_x(int x,int y, struct grub_video_mode_i=
nfo *mode_info)<br>+{<br>+ =C2=A0 =C2=A0switch (mode_info-&gt;rotation) {<b=
r>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_90:<br>+ =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return y;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0ca=
se GRUB_VIDEO_ROTATE_180:<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret=
urn -x;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_270:<br>+ =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -y;<br>+ =C2=A0 =C2=A0 =C2=
=A0 =C2=A0case GRUB_VIDEO_ROTATE_NONE:<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0defa=
ult:<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return x;<br>+ =C2=A0 =
=C2=A0}<br>+}<br>+<br>+int <br>+trans_y(int x, int y, struct grub_video_mod=
e_info *mode_info)<br>+{<br>+ =C2=A0 =C2=A0switch (mode_info-&gt;rotation) =
{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_90:<br>+ =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return -x;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=
=A0case GRUB_VIDEO_ROTATE_180:<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0return -y;<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_270:<b=
r>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return x;<br>+ =C2=A0 =C2=A0 =
=C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_NONE:<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0d=
efault:<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return y;<br>+ =C2=A0=
 =C2=A0}<br>+}<br>+<br>+grub_video_rect_t grub_video_transform_rectangle (g=
rub_video_rect_t r, const struct grub_video_mode_info *mode_info)<br>+{<br>=
+ =C2=A0grub_video_rect_t n;<br>+ =C2=A0switch (mode_info-&gt;rotation)<br>=
+ =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_NONE:<br>+ =C2=A0=
 =C2=A0 =C2=A0return r;<br>+ =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_90:<br>+ =
=C2=A0 =C2=A0 =C2=A0n.width =3D r.height;<br>+ =C2=A0 =C2=A0 =C2=A0n.height=
 =3D r.width;<br>+ =C2=A0 =C2=A0 =C2=A0n.x =3D r.y;<br>+ =C2=A0 =C2=A0 =C2=
=A0n.y =3D mode_info-&gt;width - r.x - r.width;<br>+ =C2=A0 =C2=A0 =C2=A0re=
turn n;<br>+ =C2=A0 =C2=A0case GRUB_VIDEO_ROTATE_180:<br>+ =C2=A0 =C2=A0cas=
e GRUB_VIDEO_ROTATE_270:<br>+ =C2=A0 =C2=A0 =C2=A0n.width =3D r.height;<br>=
+ =C2=A0 =C2=A0 =C2=A0n.height =3D r.width;<br>+ =C2=A0 =C2=A0 =C2=A0n.x =
=3D mode_info-&gt;height - r.y - r.height;<br>+ =C2=A0 =C2=A0 =C2=A0n.y =3D=
 r.x;<br>+ =C2=A0 =C2=A0 =C2=A0return n;<br>+ =C2=A0 =C2=A0}<br>+ =C2=A0ret=
urn r;<br>+}<br>\ No newline at end of file<br>diff --git a/grub-core/video=
/fb/video_fb.c b/grub-core/video/fb/video_fb.c<br>index fa4ebde26..438bfde0=
0 100644<br>--- a/grub-core/video/fb/video_fb.c<br>+++ b/grub-core/video/fb=
/video_fb.c<br>@@ -26,18 +26,12 @@<br>=C2=A0#include &lt;grub/bitmap.h&gt;<=
br>=C2=A0#include &lt;grub/dl.h&gt;<br>=C2=A0#include &lt;grub/safemath.h&g=
t;<br>+#include &lt;grub/env.h&gt;<br>=C2=A0<br>=C2=A0GRUB_MOD_LICENSE (&qu=
ot;GPLv3+&quot;);<br>=C2=A0<br>=C2=A0typedef grub_err_t (*grub_video_fb_dou=
blebuf_update_screen_t) (void);<br>=C2=A0typedef volatile void *framebuf_t;=
<br>-<br>-struct dirty<br>-{<br>- =C2=A0int first_line;<br>- =C2=A0int last=
_line;<br>-};<br>-<br>=C2=A0static struct<br>=C2=A0{<br>=C2=A0 =C2=A0struct=
 grub_video_fbrender_target *render_target;<br>@@ -47,8 +41,8 @@ static str=
uct<br>=C2=A0<br>=C2=A0 =C2=A0unsigned int palette_size;<br>=C2=A0<br>- =C2=
=A0struct dirty current_dirty;<br>- =C2=A0struct dirty previous_dirty;<br>+=
 =C2=A0struct grub_video_rect current_dirty;<br>+ =C2=A0struct grub_video_r=
ect previous_dirty;<br>=C2=A0<br>=C2=A0 =C2=A0/* For page flipping strategy=
. =C2=A0*/<br>=C2=A0 =C2=A0int displayed_page; =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 /* The page # that is the front buffer. =C2=A0*/<br>@@ -831,14 +825,=
38 @@ grub_video_fb_unmap_color_int (struct grub_video_fbblit_info * source=
,<br>=C2=A0}<br>=C2=A0<br>=C2=A0static void<br>-dirty (int y, int height)<b=
r>+dirty (int x, int y, int width, int height)<br>=C2=A0{<br>+ =C2=A0grub_v=
ideo_rect_t *current_dirty =3D &amp;framebuffer.current_dirty;<br>+ =C2=A0/=
* TODO: convert this and other functions to use rect type for cleaner code =
*/<br>+ =C2=A0grub_video_rect_t additive_rect =3D {<br>+ =C2=A0 =C2=A0.x =
=3D x,<br>+ =C2=A0 =C2=A0.y =3D y,<br>+ =C2=A0 =C2=A0.width =3D width,<br>+=
 =C2=A0 =C2=A0.height =3D height<br>+ =C2=A0};<br>+<br>+ =C2=A0grub_video_r=
ect_t transformed_add_rect =3D grub_video_transform_rectangle (additive_rec=
t, &amp;framebuffer.render_target-&gt;mode_info);<br>+<br>=C2=A0 =C2=A0if (=
framebuffer.render_target !=3D framebuffer.back_target)<br>=C2=A0 =C2=A0 =
=C2=A0return;<br>- =C2=A0if (framebuffer.current_dirty.first_line &gt; y)<b=
r>- =C2=A0 =C2=A0framebuffer.current_dirty.first_line =3D y;<br>- =C2=A0if =
(framebuffer.current_dirty.last_line &lt; y + height)<br>- =C2=A0 =C2=A0fra=
mebuffer.current_dirty.last_line =3D y + height;<br>+<br>+ =C2=A0/* extend =
transformed_add_rect bounds if dirty x min is less than current x */<br>+ =
=C2=A0if (transformed_add_rect.x &lt; current_dirty-&gt;x) <br>+ =C2=A0 =C2=
=A0current_dirty-&gt;x =3D transformed_add_rect.x;<br>+<br>+ =C2=A0/* exten=
d transformed_add_rect bounds if dirty x max is greater than current width =
*/<br>+ =C2=A0if (transformed_add_rect.x + transformed_add_rect.width &gt; =
current_dirty-&gt;x + current_dirty-&gt;width)<br>+ =C2=A0 =C2=A0current_di=
rty-&gt;width =3D (transformed_add_rect.x + transformed_add_rect.width) - c=
urrent_dirty-&gt;x;<br>+<br>+ =C2=A0/* extend transformed_add_rect bounds i=
f dirty y min is less than current y */<br>+ =C2=A0if (transformed_add_rect=
.y &lt; current_dirty-&gt;y)<br>+ =C2=A0 =C2=A0current_dirty-&gt;y =3D tran=
sformed_add_rect.y;<br>+<br>+ =C2=A0/* extend transformed_add_rect bounds i=
f dirty y max is greater than current height */<br>+ =C2=A0if (transformed_=
add_rect.y + transformed_add_rect.height &gt; current_dirty-&gt;y + current=
_dirty-&gt;height)<br>+ =C2=A0 =C2=A0current_dirty-&gt;height =3D (transfor=
med_add_rect.y + transformed_add_rect.height) - current_dirty-&gt;y;<br>+<b=
r>=C2=A0}<br>=C2=A0<br>=C2=A0grub_err_t<br>@@ -896,14 +914,13 @@ grub_video=
_fb_fill_rect (grub_video_color_t color, int x, int y,<br>=C2=A0 =C2=A0x +=
=3D area_x;<br>=C2=A0 =C2=A0y +=3D area_y;<br>=C2=A0<br>- =C2=A0dirty (y, h=
eight);<br>-<br>=C2=A0 =C2=A0/* Use fbblit_info to encapsulate rendering. =
=C2=A0*/<br>=C2=A0 =C2=A0target.mode_info =3D &amp;framebuffer.render_targe=
t-&gt;mode_info;<br>=C2=A0 =C2=A0target.data =3D framebuffer.render_target-=
&gt;data;<br>=C2=A0<br>+ =C2=A0dirty (x, y, width, height);<br>=C2=A0 =C2=
=A0grub_video_fb_fill_dispatch (&amp;target, color, x, y,<br>-			 =C2=A0 =
=C2=A0 =C2=A0 width, height);<br>+			 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0width, height);<br>=C2=A0 =
=C2=A0return GRUB_ERR_NONE;<br>=C2=A0}<br>=C2=A0<br>@@ -1008,8 +1025,7 @@ g=
rub_video_fb_blit_source (struct grub_video_fbblit_info *source,<br>=C2=A0 =
=C2=A0target.mode_info =3D &amp;framebuffer.render_target-&gt;mode_info;<br=
>=C2=A0 =C2=A0target.data =3D framebuffer.render_target-&gt;data;<br>=C2=A0=
<br>- =C2=A0/* Do actual blitting. =C2=A0*/<br>- =C2=A0dirty (y, height);<b=
r>+ =C2=A0dirty (x, y, width, height);<br>=C2=A0 =C2=A0grub_video_fb_dispat=
ch_blit (&amp;target, source, oper, x, y, width, height,<br>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 offset_x, offset_y);<br>=C2=A0<br>@@ -1049,6 +1065=
,8 @@ grub_video_fb_scroll (grub_video_color_t color, int dx, int dy)<br>=
=C2=A0{<br>=C2=A0 =C2=A0int width;<br>=C2=A0 =C2=A0int height;<br>+ =C2=A0i=
nt tx; /* transformed scroll coords */<br>+ =C2=A0int ty; /* transformed sc=
roll coords */<br>=C2=A0 =C2=A0int src_x;<br>=C2=A0 =C2=A0int src_y;<br>=C2=
=A0 =C2=A0int dst_x;<br>@@ -1058,37 +1076,42 @@ grub_video_fb_scroll (grub_=
video_color_t color, int dx, int dy)<br>=C2=A0 =C2=A0if ((dx =3D=3D 0) &amp=
;&amp; (dy =3D=3D 0))<br>=C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>=C2=
=A0<br>- =C2=A0width =3D framebuffer.render_target-&gt;viewport.width - gru=
b_abs (dx);<br>- =C2=A0height =3D framebuffer.render_target-&gt;viewport.he=
ight - grub_abs (dy);<br>-<br>- =C2=A0dirty (framebuffer.render_target-&gt;=
viewport.y,<br>+ =C2=A0dirty (framebuffer.render_target-&gt;viewport.x,<br>=
+	 framebuffer.render_target-&gt;viewport.y,<br>+	 framebuffer.render_targe=
t-&gt;viewport.width,<br>=C2=A0	 framebuffer.render_target-&gt;viewport.hei=
ght);<br>=C2=A0<br>- =C2=A0if (dx &lt; 0)<br>+ =C2=A0tx =3D trans_x(dx,dy, =
&amp;framebuffer.render_target-&gt;mode_info);<br>+ =C2=A0ty =3D trans_y(dx=
,dy, &amp;framebuffer.render_target-&gt;mode_info);<br>+<br>+ =C2=A0width =
=3D framebuffer.render_target-&gt;mode_info.original_width - grub_abs (tx);=
<br>+ =C2=A0height =3D framebuffer.render_target-&gt;mode_info.original_hei=
ght - grub_abs (ty);<br>+<br>+ =C2=A0if (tx &lt; 0)<br>=C2=A0 =C2=A0 =C2=A0=
{<br>- =C2=A0 =C2=A0 =C2=A0src_x =3D framebuffer.render_target-&gt;viewport=
.x - dx;<br>+ =C2=A0 =C2=A0 =C2=A0src_x =3D framebuffer.render_target-&gt;v=
iewport.x - tx;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0dst_x =3D framebuffer.render_=
target-&gt;viewport.x;<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0 =C2=A0else<br>=C2=
=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0src_x =3D framebuffer.rend=
er_target-&gt;viewport.x;<br>- =C2=A0 =C2=A0 =C2=A0dst_x =3D framebuffer.re=
nder_target-&gt;viewport.x + dx;<br>+ =C2=A0 =C2=A0 =C2=A0dst_x =3D framebu=
ffer.render_target-&gt;viewport.x + tx;<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0<=
br>- =C2=A0if (dy &lt; 0)<br>+ =C2=A0if (ty &lt; 0)<br>=C2=A0 =C2=A0 =C2=A0=
{<br>- =C2=A0 =C2=A0 =C2=A0src_y =3D framebuffer.render_target-&gt;viewport=
.y - dy;<br>+ =C2=A0 =C2=A0 =C2=A0src_y =3D framebuffer.render_target-&gt;v=
iewport.y - ty;<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0dst_y =3D framebuffer.render_=
target-&gt;viewport.y;<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0 =C2=A0else<br>=C2=
=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0src_y =3D framebuffer.rend=
er_target-&gt;viewport.y;<br>- =C2=A0 =C2=A0 =C2=A0dst_y =3D framebuffer.re=
nder_target-&gt;viewport.y + dy;<br>+ =C2=A0 =C2=A0 =C2=A0dst_y =3D framebu=
ffer.render_target-&gt;viewport.y + ty;<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0<=
br>=C2=A0 =C2=A0/* 2. Check if there is need to copy data. =C2=A0*/<br>- =
=C2=A0if ((grub_abs (dx) &lt; framebuffer.render_target-&gt;viewport.width)=
<br>- =C2=A0 =C2=A0 =C2=A0 &amp;&amp; (grub_abs (dy) &lt; framebuffer.rende=
r_target-&gt;viewport.height))<br>+ =C2=A0if ((grub_abs (tx) &lt; framebuff=
er.render_target-&gt;viewport.width)<br>+ =C2=A0 =C2=A0 =C2=A0 &amp;&amp; (=
grub_abs (ty) &lt; framebuffer.render_target-&gt;viewport.height))<br>=C2=
=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0/* 3. Move data in render =
target. =C2=A0*/<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_video_fbblit_inf=
o target;<br>@@ -1103,14 +1126,14 @@ grub_video_fb_scroll (grub_video_color=
_t color, int dx, int dy)<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0linelen =3D width *=
 target.mode_info-&gt;bytes_per_pixel;<br>=C2=A0#define DO_SCROLL =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Check vertica=
l direction of the move. =C2=A0*/ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 \<br>- =C2=A0 =C2=A0 =C2=A0if (dy &lt; 0 || (dy =3D=
=3D 0 &amp;&amp; dx &lt; 0)) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>+ =C2=A0 =C2=A0 =
=C2=A0if (ty &lt; 0 || (ty =3D=3D 0 &amp;&amp; tx &lt; 0)) =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>=C2=A0	{ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0\<br>=C2=A0	 =C2=A0dst =3D (void *) grub_video_fb_get_video_pt=
r (&amp;target, =C2=A0 =C2=A0 =C2=A0 \<br>=C2=A0						 =C2=A0 =C2=A0 =C2=A0=
dst_x, dst_y); \<br>=C2=A0	 =C2=A0src =3D (void *) grub_video_fb_get_video_=
ptr (&amp;target,	 =C2=A0 =C2=A0 \<br>=C2=A0						 =C2=A0 =C2=A0 =C2=A0src_=
x, src_y); \<br>=C2=A0	 =C2=A0/* 3a. Move data upwards. =C2=A0*/ =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0\<br>-	 =C2=A0for (j =3D 0; j &lt; height; j++) =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 \<br>+	 =C2=A0for (j =3D 0; j &lt; height; j++) =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0	 =C2=A0 =C2=A0{ =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i=
 &lt; linelen; i++) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0		*(dst++) =3D *(src++);	 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 \<br>@@ -1129,7 +1152,7 @@ grub_video_fb_scroll (grub_=
video_color_t color, int dx, int dy)<br>=C2=A0					 =C2=A0 =C2=A0 src_y + h=
eight - 1); =C2=A0 =C2=A0\<br>=C2=A0	 =C2=A0dst--; =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 \<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0src--; =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 \<br>-	 =C2=A0for (j =3D 0; j &lt; height; j++) =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>+	 =C2=A0for (j =3D 0; j &lt; height; =
j++) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0	 =C2=A0 =C2=A0{ =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i=
 &lt; linelen; i++) =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0\<br>=C2=A0		*(dst--) =3D *(src--); =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 \<br>@@ -1186,12 +1209,12 @@ grub_video_=
fb_scroll (grub_video_color_t color, int dx, int dy)<br>=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0dy =3D -framebuffer.render_target-&gt;viewport.height;<br>=
=C2=A0<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_video_fb_fill_rect (color, 0, fra=
mebuffer.render_target-&gt;viewport.height + dy,<br>- =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0framebuffer.render_target-&gt;viewport.width, -dy);<br>+		=
		 =C2=A0 =C2=A0 =C2=A0 framebuffer.render_target-&gt;viewport.width, -dy);=
<br>=C2=A0 =C2=A0 =C2=A0}<br>=C2=A0<br>=C2=A0 =C2=A0/* 4b. Fill left &amp; =
right parts. =C2=A0*/<br>=C2=A0 =C2=A0if (dx &gt; 0)<br>- =C2=A0 =C2=A0grub=
_video_fb_fill_rect (color, 0, 0,<br>+ =C2=A0 grub_video_fb_fill_rect (colo=
r, 0, 0,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dx, framebuffer.render_targ=
et-&gt;viewport.height);<br>=C2=A0 =C2=A0else if (dx &lt; 0)<br>=C2=A0 =C2=
=A0 =C2=A0{<br>@@ -1199,7 +1222,7 @@ grub_video_fb_scroll (grub_video_color=
_t color, int dx, int dy)<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dx =3D -fram=
ebuffer.render_target-&gt;viewport.width;<br>=C2=A0<br>=C2=A0 =C2=A0 =C2=A0=
 =C2=A0grub_video_fb_fill_rect (color, framebuffer.render_target-&gt;viewpo=
rt.width + dx, 0,<br>- =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0-dx, framebuffer=
.render_target-&gt;viewport.height);<br>+				 =C2=A0 =C2=A0 =C2=A0 -dx, fra=
mebuffer.render_target-&gt;viewport.height);<br>=C2=A0 =C2=A0 =C2=A0}<br>=
=C2=A0<br>=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>@@ -1229,6 +1252,9 @@ grub_=
video_fb_create_render_target (struct grub_video_fbrender_target **result,<=
br>=C2=A0 =C2=A0/* TODO: Implement other types too.<br>=C2=A0 =C2=A0 =C2=A0=
 Currently only 32bit render targets are supported. =C2=A0*/<br>=C2=A0<br>+=
 =C2=A0/* only used by text_layers, so do not rotate */<br>+ =C2=A0target-&=
gt;mode_info.rotation =3D GRUB_VIDEO_ROTATE_NONE;<br>+<br>=C2=A0 =C2=A0/* M=
ark render target as allocated. =C2=A0*/<br>=C2=A0 =C2=A0target-&gt;is_allo=
cated =3D 1;<br>=C2=A0<br>@@ -1254,6 +1280,8 @@ grub_video_fb_create_render=
_target (struct grub_video_fbrender_target **result,<br>=C2=A0 =C2=A0/* Set=
up render target format. =C2=A0*/<br>=C2=A0 =C2=A0target-&gt;mode_info.widt=
h =3D width;<br>=C2=A0 =C2=A0target-&gt;mode_info.height =3D height;<br>+ =
=C2=A0target-&gt;mode_info.original_width =3D width;<br>+ =C2=A0target-&gt;=
mode_info.original_height =3D height;<br>=C2=A0 =C2=A0switch (mode_type)<br=
>=C2=A0 =C2=A0 =C2=A0{<br>=C2=A0 =C2=A0 =C2=A0case GRUB_VIDEO_MODE_TYPE_IND=
EX_COLOR<br>@@ -1337,29 +1365,51 @@ grub_video_fb_create_render_target_from=
_pointer (struct grub_video_fbrender_targ<br>=C2=A0<br>=C2=A0 =C2=A0grub_me=
mcpy (&amp;(target-&gt;mode_info), mode_info, sizeof (target-&gt;mode_info)=
);<br>=C2=A0<br>+ =C2=A0const char *rot_env =3D grub_env_get(&quot;rotation=
&quot;);<br>+<br>+ =C2=A0if (!rot_env) {<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0ta=
rget-&gt;mode_info.rotation =3D GRUB_VIDEO_ROTATE_NONE;<br>+ =C2=A0 =C2=A0}=
 else if (grub_strcmp(rot_env, &quot;90&quot;) =3D=3D 0) {<br>+ =C2=A0 =C2=
=A0 =C2=A0 =C2=A0target-&gt;mode_info.rotation =3D GRUB_VIDEO_ROTATE_90;<br=
>+ =C2=A0 =C2=A0} else if (grub_strcmp(rot_env, &quot;270&quot;) =3D=3D 0) =
{<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0target-&gt;mode_info.rotation =3D GRUB_VI=
DEO_ROTATE_270;<br>+ =C2=A0 =C2=A0} else {<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0=
target-&gt;mode_info.rotation =3D GRUB_VIDEO_ROTATE_NONE;<br>+ =C2=A0 =C2=
=A0}<br>+<br>+ =C2=A0target-&gt;mode_info.original_width =3D mode_info-&gt;=
width;<br>+ =C2=A0target-&gt;mode_info.original_height =3D mode_info-&gt;he=
ight;<br>+<br>+ =C2=A0if (target-&gt;mode_info.rotation =3D=3D GRUB_VIDEO_R=
OTATE_90<br>+ =C2=A0 =C2=A0 =C2=A0|| target-&gt;mode_info.rotation =3D=3D G=
RUB_VIDEO_ROTATE_270)<br>+ =C2=A0 =C2=A0{<br>+ =C2=A0 =C2=A0 =C2=A0target-&=
gt;mode_info.width =3D target-&gt;mode_info.original_height;<br>+ =C2=A0 =
=C2=A0 =C2=A0target-&gt;mode_info.height =3D target-&gt;mode_info.original_=
width;<br>+ =C2=A0 =C2=A0}<br>+<br>=C2=A0 =C2=A0/* Reset viewport, region a=
nd area to match new mode. =C2=A0*/<br>=C2=A0 =C2=A0target-&gt;viewport.x =
=3D 0;<br>=C2=A0 =C2=A0target-&gt;viewport.y =3D 0;<br>- =C2=A0target-&gt;v=
iewport.width =3D mode_info-&gt;width;<br>- =C2=A0target-&gt;viewport.heigh=
t =3D mode_info-&gt;height;<br>+ =C2=A0target-&gt;viewport.width =3D target=
-&gt;mode_info.width;<br>+ =C2=A0target-&gt;viewport.height =3D target-&gt;=
mode_info.height;<br>=C2=A0<br>=C2=A0 =C2=A0target-&gt;region.x =3D 0;<br>=
=C2=A0 =C2=A0target-&gt;region.y =3D 0;<br>- =C2=A0target-&gt;region.width =
=3D mode_info-&gt;width;<br>- =C2=A0target-&gt;region.height =3D mode_info-=
&gt;height;<br>+ =C2=A0target-&gt;region.width =3D target-&gt;mode_info.wid=
th;<br>+ =C2=A0target-&gt;region.height =3D target-&gt;mode_info.height;<br=
>=C2=A0<br>=C2=A0 =C2=A0target-&gt;area_enabled =3D 0;<br>=C2=A0 =C2=A0targ=
et-&gt;area.x =3D 0;<br>=C2=A0 =C2=A0target-&gt;area.y =3D 0;<br>- =C2=A0ta=
rget-&gt;area.width =3D mode_info-&gt;width;<br>- =C2=A0target-&gt;area.hei=
ght =3D mode_info-&gt;height;<br>+ =C2=A0target-&gt;area.width =3D target-&=
gt;mode_info.width;<br>+ =C2=A0target-&gt;area.height =3D target-&gt;mode_i=
nfo.height;<br>=C2=A0 =C2=A0target-&gt;area_offset_x =3D 0;<br>=C2=A0 =C2=
=A0target-&gt;area_offset_y =3D 0;<br>=C2=A0<br>=C2=A0 =C2=A0/* Clear rende=
r target with black and maximum transparency. =C2=A0*/<br>- =C2=A0for (y =
=3D 0; y &lt; mode_info-&gt;height; y++)<br>+ =C2=A0for (y =3D 0; y &lt; ta=
rget-&gt;mode_info.original_height; y++)<br>=C2=A0 =C2=A0 =C2=A0grub_memset=
 (target-&gt;data + mode_info-&gt;pitch * y, 0,<br>-		 mode_info-&gt;bytes_=
per_pixel * mode_info-&gt;width);<br>+		 mode_info-&gt;bytes_per_pixel * ta=
rget-&gt;mode_info.original_width);<br>=C2=A0<br>=C2=A0 =C2=A0/* Save resul=
t to caller. =C2=A0*/<br>=C2=A0 =C2=A0*result =3D target;<br>@@ -1413,31 +1=
463,34 @@ grub_video_fb_get_active_render_target (struct grub_video_fbrende=
r_target **targ<br>=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>=C2=A0}<br>=C2=A0<=
br>-static grub_err_t<br>-doublebuf_blit_update_screen (void)<br>-{<br>- =
=C2=A0if (framebuffer.current_dirty.first_line<br>- =C2=A0 =C2=A0 =C2=A0&lt=
;=3D framebuffer.current_dirty.last_line)<br>- =C2=A0 =C2=A0{<br>- =C2=A0 =
=C2=A0 =C2=A0grub_size_t copy_size;<br>-<br>- =C2=A0 =C2=A0 =C2=A0if (grub_=
sub (framebuffer.current_dirty.last_line,<br>-		 =C2=A0 =C2=A0framebuffer.c=
urrent_dirty.first_line, &amp;copy_size) ||<br>-	 =C2=A0grub_mul (framebuff=
er.back_target-&gt;mode_info.pitch, copy_size, &amp;copy_size))<br>-	{<br>-=
	 =C2=A0/* Shouldn&#39;t happen, but if it does we&#39;ve a bug. */<br>-	 =
=C2=A0return GRUB_ERR_BUG;<br>-	}<br>-<br>- =C2=A0 =C2=A0 =C2=A0grub_memcpy=
 ((char *) framebuffer.pages[0] + framebuffer.current_dirty.first_line *<br=
>-		 =C2=A0 framebuffer.back_target-&gt;mode_info.pitch,<br>-		 =C2=A0 (cha=
r *) framebuffer.back_target-&gt;data + framebuffer.current_dirty.first_lin=
e *<br>-		 =C2=A0 framebuffer.back_target-&gt;mode_info.pitch,<br>-		 =C2=
=A0 copy_size);<br>+/* transfer 2D regions, one row of pixels at a time */<=
br>+static grub_err_t doublebuf_blit_update_screen(void) {<br>+ =C2=A0if (f=
ramebuffer.current_dirty.height &gt; 0 || framebuffer.current_dirty.width &=
gt; 0) {<br>+ =C2=A0 =C2=A0/* byte size of transformed_add_rect row */<br>+=
 =C2=A0 =C2=A0grub_size_t row_size =3D framebuffer.current_dirty.width * fr=
amebuffer.back_target-&gt;mode_info.bytes_per_pixel;<br>+<br>+ =C2=A0 =C2=
=A0/* address of transformed_add_rect&#39;s origin on render target */<br>+=
 =C2=A0 =C2=A0char *src_base =3D (char *)framebuffer.back_target-&gt;data +=
<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 framebuffer.current_dirty.y * framebuffer.back_target-&gt;mode_info.pitch =
+<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 framebuffer.current_dirty.x * framebuffer.back_target-&gt;mode_info.byt=
es_per_pixel;<br>+<br>+ =C2=A0 =C2=A0/* address of transformed_add_rect&#39=
;s origin on display target */<br>+ =C2=A0 =C2=A0char *dst_base =3D (char *=
)framebuffer.pages[0] +<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 framebuffer.current_dirty.y * framebuffer.back_tar=
get-&gt;mode_info.pitch +<br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 framebuffer.current_dirty.x * framebuffer.back_=
target-&gt;mode_info.bytes_per_pixel;<br>+<br>+ =C2=A0 =C2=A0/* blit each r=
ow from render_target to display */<br>+ =C2=A0 =C2=A0grub_size_t pitch =3D=
 framebuffer.back_target-&gt;mode_info.pitch;<br>+ =C2=A0 =C2=A0for (unsign=
ed int y =3D 0; y &lt; framebuffer.current_dirty.height; y++) {<br>+ =C2=A0=
 =C2=A0 =C2=A0grub_memcpy(dst_base + y * pitch, src_base + y * pitch, row_s=
ize);<br>=C2=A0 =C2=A0 =C2=A0}<br>- =C2=A0framebuffer.current_dirty.first_l=
ine<br>- =C2=A0 =C2=A0=3D framebuffer.back_target-&gt;mode_info.height;<br>=
- =C2=A0framebuffer.current_dirty.last_line =3D 0;<br>+ =C2=A0}<br>+<br>+ =
=C2=A0/* reset transformed_add_rect */<br>+ =C2=A0framebuffer.current_dirty=
.y =3D framebuffer.back_target-&gt;mode_info.original_height;<br>+ =C2=A0fr=
amebuffer.current_dirty.height =3D 0;<br>+ =C2=A0framebuffer.current_dirty.=
x =3D framebuffer.back_target-&gt;mode_info.original_width;<br>+ =C2=A0fram=
ebuffer.current_dirty.width =3D 0;<br>=C2=A0<br>=C2=A0 =C2=A0return GRUB_ER=
R_NONE;<br>=C2=A0}<br>@@ -1470,62 +1523,74 @@ grub_video_fb_doublebuf_blit_=
init (struct grub_video_fbrender_target **back,<br>=C2=A0 =C2=A0framebuffer=
.pages[0] =3D framebuf;<br>=C2=A0 =C2=A0framebuffer.displayed_page =3D 0;<b=
r>=C2=A0 =C2=A0framebuffer.render_page =3D 0;<br>- =C2=A0framebuffer.curren=
t_dirty.first_line =3D mode_info.height;<br>- =C2=A0framebuffer.current_dir=
ty.last_line =3D 0;<br>+ =C2=A0framebuffer.current_dirty.y =3D framebuffer.=
back_target-&gt;mode_info.original_height;<br>+ =C2=A0framebuffer.current_d=
irty.height =3D 0;<br>+ =C2=A0framebuffer.current_dirty.x =3D framebuffer.b=
ack_target-&gt;mode_info.original_width;<br>+ =C2=A0framebuffer.current_dir=
ty.width =3D 0;<br>=C2=A0<br>=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>=C2=A0}<=
br>=C2=A0<br>-static grub_err_t<br>-doublebuf_pageflipping_update_screen (v=
oid)<br>+static grub_err_t <br>+doublebuf_pageflipping_update_screen(void) =
<br>=C2=A0{<br>=C2=A0 =C2=A0int new_displayed_page;<br>=C2=A0 =C2=A0grub_er=
r_t err;<br>- =C2=A0int first_line, last_line;<br>-<br>- =C2=A0first_line =
=3D framebuffer.current_dirty.first_line;<br>- =C2=A0last_line =3D framebuf=
fer.current_dirty.last_line;<br>- =C2=A0if (first_line &gt; framebuffer.pre=
vious_dirty.first_line)<br>- =C2=A0 =C2=A0first_line =3D framebuffer.previo=
us_dirty.first_line;<br>- =C2=A0if (last_line &lt; framebuffer.previous_dir=
ty.last_line)<br>- =C2=A0 =C2=A0last_line =3D framebuffer.previous_dirty.la=
st_line;<br>=C2=A0<br>- =C2=A0if (first_line &lt;=3D last_line)<br>- =C2=A0=
 =C2=A0{<br>- =C2=A0 =C2=A0 =C2=A0grub_size_t copy_size;<br>-<br>- =C2=A0 =
=C2=A0 =C2=A0if (grub_sub (last_line, first_line, &amp;copy_size) ||<br>-	 =
=C2=A0grub_mul (framebuffer.back_target-&gt;mode_info.pitch, copy_size, &am=
p;copy_size))<br>-	{<br>-	 =C2=A0/* Shouldn&#39;t happen, but if it does we=
&#39;ve a bug. */<br>-	 =C2=A0return GRUB_ERR_BUG;<br>-	}<br>-<br>- =C2=A0 =
=C2=A0 =C2=A0grub_memcpy ((char *) framebuffer.pages[framebuffer.render_pag=
e] + first_line *<br>-		 =C2=A0 framebuffer.back_target-&gt;mode_info.pitch=
,<br>-		 =C2=A0 (char *) framebuffer.back_target-&gt;data + first_line *<br=
>-		 =C2=A0 framebuffer.back_target-&gt;mode_info.pitch,<br>-		 =C2=A0 copy=
_size);<br>+ =C2=A0/* compare current and previous dirty_rects, and use gre=
atest extents */<br>+ =C2=A0unsigned int min_x =3D framebuffer.current_dirt=
y.x;<br>+ =C2=A0unsigned int min_y =3D framebuffer.current_dirty.y;<br>+ =
=C2=A0unsigned int max_x =3D framebuffer.current_dirty.x + framebuffer.curr=
ent_dirty.width;<br>+ =C2=A0unsigned int max_y =3D framebuffer.current_dirt=
y.y + framebuffer.current_dirty.height; =C2=A0<br>+ =C2=A0if (framebuffer.p=
revious_dirty.x &lt; min_x)<br>+ =C2=A0 =C2=A0min_x =3D framebuffer.previou=
s_dirty.x;<br>+ =C2=A0if (framebuffer.previous_dirty.y &lt; min_y)<br>+ =C2=
=A0 =C2=A0min_y =3D framebuffer.previous_dirty.y;<br>+ =C2=A0if (framebuffe=
r.previous_dirty.x + framebuffer.previous_dirty.width &gt; max_x)<br>+ =C2=
=A0 =C2=A0max_x =3D framebuffer.previous_dirty.x + framebuffer.previous_dir=
ty.width;<br>+ =C2=A0if (framebuffer.previous_dirty.y + framebuffer.previou=
s_dirty.height &gt; max_y)<br>+ =C2=A0 =C2=A0max_y =3D framebuffer.previous=
_dirty.y + framebuffer.previous_dirty.height;<br>+ =C2=A0int dirty_width =
=3D max_x - min_x;<br>+ =C2=A0int dirty_height =3D max_y - min_y;<br>+<br>+=
 =C2=A0/* check if there is anything to do */<br>+ =C2=A0if (dirty_width &g=
t; 0 &amp;&amp; dirty_height &gt; 0) {<br>+ =C2=A0 =C2=A0/* byte size of di=
rty row */<br>+ =C2=A0 =C2=A0grub_size_t row_size =3D dirty_width * framebu=
ffer.back_target-&gt;mode_info.bytes_per_pixel;<br>+<br>+ =C2=A0 =C2=A0/* r=
ender target base address */<br>+ =C2=A0 =C2=A0char *src_base =3D (char *)f=
ramebuffer.back_target-&gt;data + min_y * framebuffer.back_target-&gt;mode_=
info.pitch + min_x * framebuffer.back_target-&gt;mode_info.bytes_per_pixel;=
<br>+<br>+ =C2=A0 =C2=A0/* display target base address */<br>+ =C2=A0 =C2=
=A0char *dst_base =3D (char *)framebuffer.pages[framebuffer.render_page] + =
min_y * framebuffer.back_target-&gt;mode_info.pitch + min_x * framebuffer.b=
ack_target-&gt;mode_info.bytes_per_pixel;<br>+<br>+ =C2=A0 =C2=A0/* blit ea=
ch row from render_target to display */<br>+ =C2=A0 =C2=A0grub_size_t pitch=
 =3D framebuffer.back_target-&gt;mode_info.pitch;<br>+ =C2=A0 =C2=A0for (in=
t y =3D 0; y &lt; dirty_height; y++) {<br>+ =C2=A0 =C2=A0 =C2=A0grub_memcpy=
(dst_base + y * pitch, src_base + y * pitch, row_size);<br>=C2=A0 =C2=A0 =
=C2=A0}<br>+ =C2=A0}<br>=C2=A0<br>+ =C2=A0/* reset transformed_add_rect */<=
br>=C2=A0 =C2=A0framebuffer.previous_dirty =3D framebuffer.current_dirty;<b=
r>- =C2=A0framebuffer.current_dirty.first_line<br>- =C2=A0 =C2=A0=3D frameb=
uffer.back_target-&gt;mode_info.height;<br>- =C2=A0framebuffer.current_dirt=
y.last_line =3D 0;<br>+ =C2=A0framebuffer.current_dirty.y =3D framebuffer.b=
ack_target-&gt;mode_info.original_height;<br>+ =C2=A0framebuffer.current_di=
rty.height =3D 0;<br>+ =C2=A0framebuffer.current_dirty.x =3D framebuffer.ba=
ck_target-&gt;mode_info.original_width;<br>+ =C2=A0framebuffer.current_dirt=
y.width =3D 0;<br>=C2=A0<br>- =C2=A0/* Swap the page numbers in the framebu=
ffer struct. =C2=A0*/<br>+ =C2=A0/* Swap the page numbers in the framebuffe=
r struct. */<br>=C2=A0 =C2=A0new_displayed_page =3D framebuffer.render_page=
;<br>=C2=A0 =C2=A0framebuffer.render_page =3D framebuffer.displayed_page;<b=
r>=C2=A0 =C2=A0framebuffer.displayed_page =3D new_displayed_page;<br>=C2=A0=
<br>=C2=A0 =C2=A0err =3D framebuffer.set_page (framebuffer.displayed_page);=
<br>- =C2=A0if (err)<br>+ =C2=A0if (err) <br>=C2=A0 =C2=A0 =C2=A0{<br>- =C2=
=A0 =C2=A0 =C2=A0/* Restore previous state. =C2=A0*/<br>- =C2=A0 =C2=A0 =C2=
=A0framebuffer.render_page =3D framebuffer.displayed_page;<br>- =C2=A0 =C2=
=A0 =C2=A0framebuffer.displayed_page =3D new_displayed_page;<br>- =C2=A0 =
=C2=A0 =C2=A0return err;<br>- =C2=A0 =C2=A0}<br>+ =C2=A0 =C2=A0 =C2=A0/* Re=
store previous state. */<br>+ =C2=A0 =C2=A0framebuffer.render_page =3D fram=
ebuffer.displayed_page;<br>+ =C2=A0 =C2=A0framebuffer.displayed_page =3D ne=
w_displayed_page;<br>+ =C2=A0 =C2=A0return err;<br>+ =C2=A0}<br>=C2=A0<br>=
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>=C2=A0}<br>@@ -1570,12 +1635,17 @@ do=
ublebuf_pageflipping_init (struct grub_video_mode_info *mode_info,<br>=C2=
=A0 =C2=A0framebuffer.pages[0] =3D page0_ptr;<br>=C2=A0 =C2=A0framebuffer.p=
ages[1] =3D page1_ptr;<br>=C2=A0<br>- =C2=A0framebuffer.current_dirty.first=
_line<br>- =C2=A0 =C2=A0=3D framebuffer.back_target-&gt;mode_info.height;<b=
r>- =C2=A0framebuffer.current_dirty.last_line =3D 0;<br>- =C2=A0framebuffer=
.previous_dirty.first_line<br>- =C2=A0 =C2=A0=3D framebuffer.back_target-&g=
t;mode_info.height;<br>- =C2=A0framebuffer.previous_dirty.last_line =3D 0;<=
br>+ =C2=A0/* reset current_dirty rect */<br>+ =C2=A0framebuffer.current_di=
rty.y =3D framebuffer.back_target-&gt;mode_info.original_height;<br>+ =C2=
=A0framebuffer.current_dirty.height =3D 0;<br>+ =C2=A0framebuffer.current_d=
irty.x =3D framebuffer.back_target-&gt;mode_info.original_width;<br>+ =C2=
=A0framebuffer.current_dirty.width =3D 0;<br>+<br>+ =C2=A0 /* reset previou=
s_dirty rect */<br>+ =C2=A0framebuffer.previous_dirty.y =3D framebuffer.bac=
k_target-&gt;mode_info.original_height;<br>+ =C2=A0framebuffer.previous_dir=
ty.height =3D 0;<br>+ =C2=A0framebuffer.previous_dirty.x =3D framebuffer.ba=
ck_target-&gt;mode_info.original_width;<br>+ =C2=A0framebuffer.previous_dir=
ty.width =3D 0;<br>=C2=A0<br>=C2=A0 =C2=A0/* Set the framebuffer memory dat=
a pointer and display the right page. =C2=A0*/<br>=C2=A0 =C2=A0err =3D set_=
page_in (framebuffer.displayed_page);<br>@@ -1661,9 +1731,11 @@ grub_video_=
fb_setup (unsigned int mode_type, unsigned int mode_mask,<br>=C2=A0 =C2=A0f=
ramebuffer.displayed_page =3D 0;<br>=C2=A0 =C2=A0framebuffer.render_page =
=3D 0;<br>=C2=A0 =C2=A0framebuffer.set_page =3D 0;<br>- =C2=A0framebuffer.c=
urrent_dirty.first_line<br>- =C2=A0 =C2=A0=3D framebuffer.back_target-&gt;m=
ode_info.height;<br>- =C2=A0framebuffer.current_dirty.last_line =3D 0;<br>+=
 /* reset transformed_add_rect */<br>+ =C2=A0framebuffer.current_dirty.y =
=3D framebuffer.back_target-&gt;mode_info.original_height;<br>+ =C2=A0frame=
buffer.current_dirty.height =3D 0;<br>+ =C2=A0framebuffer.current_dirty.x =
=3D framebuffer.back_target-&gt;mode_info.original_width;<br>+ =C2=A0frameb=
uffer.current_dirty.width =3D 0;<br>=C2=A0<br>=C2=A0 =C2=A0mode_info-&gt;mo=
de_type &amp;=3D ~GRUB_VIDEO_MODE_TYPE_DOUBLE_BUFFERED;<br>=C2=A0<br>@@ -16=
94,6 +1766,9 @@ grub_video_fb_get_info_and_fini (struct grub_video_mode_inf=
o *mode_info,<br>=C2=A0 =C2=A0grub_memcpy (mode_info, &amp;(framebuffer.bac=
k_target-&gt;mode_info),<br>=C2=A0	 =C2=A0 =C2=A0 =C2=A0 sizeof (*mode_info=
));<br>=C2=A0<br>+ =C2=A0mode_info-&gt;width =3D framebuffer.back_target-&g=
t;mode_info.original_width;<br>+ =C2=A0mode_info-&gt;height =3D framebuffer=
.back_target-&gt;mode_info.original_height;<br>+<br>=C2=A0 =C2=A0/* We are =
about to load a kernel.=C2=A0 Switch back to page zero, since some<br>=C2=
=A0 =C2=A0 =C2=A0 kernel drivers expect that. =C2=A0*/<br>=C2=A0 =C2=A0if (=
framebuffer.set_page &amp;&amp; framebuffer.displayed_page !=3D 0)<br>diff =
--git a/include/grub/fbutil.h b/include/grub/fbutil.h<br>index 78a1ab3b4..a=
d625bff9 100644<br>--- a/include/grub/fbutil.h<br>+++ b/include/grub/fbutil=
.h<br>@@ -61,4 +61,13 @@ grub_video_color_t get_pixel (struct grub_video_fb=
blit_info *source,<br>=C2=A0void set_pixel (struct grub_video_fbblit_info *=
source,<br>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0un=
signed int x, unsigned int y, grub_video_color_t color);<br>=C2=A0<br>+int =
<br>+trans_x(int x,int y, struct grub_video_mode_info *mode_info);<br>+<br>=
+int <br>+trans_y(int x, int y, struct grub_video_mode_info *mode_info);<br=
>+<br>+grub_video_rect_t grub_video_transform_rectangle (grub_video_rect_t =
r, <br>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct grub_video_mode_info *mode_i=
nfo);<br>+<br>=C2=A0#endif /* ! GRUB_VBEUTIL_MACHINE_HEADER */<br>diff --gi=
t a/include/grub/video.h b/include/grub/video.h<br>index 9dac0f379..f05e70b=
26 100644<br>--- a/include/grub/video.h<br>+++ b/include/grub/video.h<br>@@=
 -75,6 +75,14 @@ typedef enum grub_video_mode_type<br>=C2=A0 =C2=A0 =C2=A0G=
RUB_VIDEO_MODE_TYPE_INFO_MASK =C2=A0 =C2=A0 =C2=A0 =C2=A0=3D 0x00FF0000,<br=
>=C2=A0 =C2=A0} grub_video_mode_type_t;<br>=C2=A0<br>+enum grub_video_rotat=
ion<br>+ =C2=A0{<br>+ =C2=A0 =C2=A0GRUB_VIDEO_ROTATE_NONE,<br>+ =C2=A0 =C2=
=A0GRUB_VIDEO_ROTATE_90,<br>+ =C2=A0 =C2=A0GRUB_VIDEO_ROTATE_180,<br>+ =C2=
=A0 =C2=A0GRUB_VIDEO_ROTATE_270<br>+ =C2=A0};<br>+<br>=C2=A0/* The basic re=
nder target representing the whole display.=C2=A0 This always<br>=C2=A0 =C2=
=A0 renders to the back buffer when double-buffering is in use. =C2=A0*/<br=
>=C2=A0#define GRUB_VIDEO_RENDER_TARGET_DISPLAY \<br>@@ -122,12 +130,20 @@ =
enum grub_video_blit_operators<br>=C2=A0<br>=C2=A0struct grub_video_mode_in=
fo<br>=C2=A0{<br>- =C2=A0/* Width of the screen. =C2=A0*/<br>+ =C2=A0/* Wid=
th of the screen, before the rotation. =C2=A0*/<br>+ =C2=A0unsigned int ori=
ginal_width;<br>+<br>+ =C2=A0/* Height of the screen, before the rotation. =
=C2=A0*/<br>+ =C2=A0unsigned int original_height;<br>+<br>+ =C2=A0/* Width =
of the screen, after the rotation. =C2=A0*/<br>=C2=A0 =C2=A0unsigned int wi=
dth;<br>=C2=A0<br>- =C2=A0/* Height of the screen. =C2=A0*/<br>+ =C2=A0/* H=
eight of the screen, after the rotation. =C2=A0*/<br>=C2=A0 =C2=A0unsigned =
int height;<br>=C2=A0<br>+ =C2=A0enum grub_video_rotation rotation;<br>+<br=
>=C2=A0 =C2=A0/* Mode type bitmask.=C2=A0 Contains information like is it I=
ndex color or<br>=C2=A0 =C2=A0 =C2=A0 RGB mode. =C2=A0*/<br>=C2=A0 =C2=A0gr=
ub_video_mode_type_t mode_type;<br>-- <br>2.34.1<br><br></div>

--000000000000b429c006197cbe39--


--===============4348945636140466685==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4348945636140466685==--

