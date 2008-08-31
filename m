Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZiXE-0002AF-PD
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 04:43:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZiXB-000297-Rd
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:43:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZiX8-00028m-Pb
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:43:44 -0400
Received: from [199.232.76.173] (port=35423 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZiX8-00028j-Gi
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:43:42 -0400
Received: from gateway12.websitewelcome.com ([69.56.148.16]:59751)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KZiX7-00021q-DU
	for grub-devel@gnu.org; Sun, 31 Aug 2008 04:43:42 -0400
Received: (qmail 15904 invoked from network); 31 Aug 2008 07:04:31 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway12.websitewelcome.com with SMTP; 31 Aug 2008 07:04:31 -0000
Received: from c-67-185-142-228.hsd1.wa.comcast.net ([67.185.142.228]:43520
	helo=gamma.lan)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KZgro-0005hm-Cx
	for grub-devel@gnu.org; Sun, 31 Aug 2008 01:56:56 -0500
Date: Sat, 30 Aug 2008 23:56:55 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080830235655.56f41dc5@gamma.lan>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: multipart/signed; boundary="Sig_/sk1dz1hkW/77IXdqhLAH3l.";
	protocol="application/pgp-signature"; micalg=PGP-SHA1
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: [PATCH] GSoC #06 VBE optimization for BGR/BGRA color modes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 31 Aug 2008 08:43:46 -0000

--Sig_/sk1dz1hkW/77IXdqhLAH3l.
Content-Type: multipart/mixed; boundary="MP_/Wx=ngiIvHqo1Ys5jwYDPndI"

--MP_/Wx=ngiIvHqo1Ys5jwYDPndI
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

This patch adds optimized routines for video modes using BGR/BGRA color
format.  Most PC video cards use BGR (24-bit) or BGRA (32-bit) color
modes, so this is an extremely important change and provides a massive
performance benefit.

I also renamed the R8G8B8A8 and R8B8B8 modes to RGBA8888 and RGB888,
etc., since it began to be highly unreadable when B8G8R8A8 was added
into the mix.  It seems that having the color components (letters)
grouped together in the name makes it much easier for me to determine
the mode name at a glance.

Regards,
Colin

--MP_/Wx=ngiIvHqo1Ys5jwYDPndI
Content-Type: text/plain; name=06_ChangeLog.txt
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=06_ChangeLog.txt

2008-08-30  Colin D Bennett <colin@gibibit.com>

	VBE performance optimization.  Added optimized rendering functions for
	BGR/BGRA render targets.

	* include/grub/i386/pc/vbeblit.h
	(grub_video_i386_vbeblit_R8G8B8A8_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbeblit_RGBA8888_RGBA8888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbeblit_RGB888_RGBA8888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8_R8G8B8X8): Renamed from this...
	(grub_video_i386_vbeblit_RGB888_RGBX8888): ...to this.
	(grub_video_i386_vbeblit_index_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbeblit_index_RGBA8888): ...to this.
	(grub_video_i386_vbeblit_index_R8G8B8X8): Renamed from this...
	(grub_video_i386_vbeblit_index_RGBX8888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8A8_R8G8B8): Renamed from this...
	(grub_video_i386_vbeblit_RGBA8888_RGB888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8_R8G8B8): Renamed from this...
	(grub_video_i386_vbeblit_RGB888_RGB888): ...to this.
	(grub_video_i386_vbeblit_index_R8G8B8): Renamed from this...
	(grub_video_i386_vbeblit_index_RGB888): ...to this.
	(grub_video_i386_vbeblit_BGRX8888_RGBX8888): New prototype.
	(grub_video_i386_vbeblit_BGRA8888_RGB888): New prototype.
	(grub_video_i386_vbeblit_BGR888_RGB888): New prototype.
	(grub_video_i386_vbeblit_BGRA8888_RGBA8888): New prototype.
	(grub_video_i386_vbeblit_BGR888_RGBA8888): New prototype.
	(grub_video_i386_vbeblit_BGR888_RGBX8888): New prototype.
	(grub_video_i386_vbeblit_R8G8B8X8_R8G8B8X8): Renamed from this...
	(grub_video_i386_vbeblit_direct32_copy): ...to this.

	* video/i386/pc/vbeblit.c
	(grub_video_i386_vbeblit_R8G8B8A8_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbeblit_RGBA8888_RGBA8888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbeblit_RGB888_RGBA8888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8_R8G8B8X8): Renamed from this...
	(grub_video_i386_vbeblit_RGB888_RGBX8888): ...to this.
	(grub_video_i386_vbeblit_index_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbeblit_index_RGBA8888): ...to this.
	(grub_video_i386_vbeblit_index_R8G8B8X8): Renamed from this...
	(grub_video_i386_vbeblit_index_RGBX8888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8A8_R8G8B8): Renamed from this...
	(grub_video_i386_vbeblit_RGBA8888_RGB888): ...to this.
	(grub_video_i386_vbeblit_R8G8B8_R8G8B8): Renamed from this...
	(grub_video_i386_vbeblit_RGB888_RGB888): ...to this.
	(grub_video_i386_vbeblit_index_R8G8B8): Renamed from this...
	(grub_video_i386_vbeblit_index_RGB888): ...to this.
	(grub_video_i386_vbeblit_BGRX8888_RGBX8888): New function.
	(grub_video_i386_vbeblit_BGRA8888_RGB888): New function.
	(grub_video_i386_vbeblit_BGR888_RGB888): New function.
	(grub_video_i386_vbeblit_BGRA8888_RGBA8888): New function.
	(grub_video_i386_vbeblit_BGR888_RGBA8888): New function.
	(grub_video_i386_vbeblit_BGR888_RGBX8888): New function.
	(grub_video_i386_vbeblit_R8G8B8X8_R8G8B8X8): Renamed from this...
	(grub_video_i386_vbeblit_direct32_copy): ...to this.

	* include/grub/i386/pc/vbefill.h
	(grub_video_i386_vbefill_R8G8B8A8): Renamed from this..
	(grub_video_i386_vbefill_direct32): ...to this.
	(grub_video_i386_vbefill_R8G8B8): Renamed from this...
	(grub_video_i386_vbefill_direct24): ...to this.

	* include/grub/video.h (grub_video_blit_format): Added BGR/BGRA modes
	and renamed R8G8B8A->RGBA_8888.
	* video/bitmap.c (grub_video_bitmap_create): Use new blit format
	names.
	* video/i386/pc/vbe.c (grub_video_vbe_fill_rect): Use optimized
	BGR/BGRA fill routines; use new RGB/RGBA blit format names.
	(common_blitter): Use optimized BGR/BGRA blit routines; use new
	RGB/RGBA blit format names.

	* video/i386/pc/vbefill.c=20
	(grub_video_i386_vbefill_R8G8B8A8): Renamed from this...
	(grub_video_i386_vbefill_direct32): ...to this; don't re-calculate the
	video pointer position every row.
	(grub_video_i386_vbefill_R8G8B8): Renamed from this...
	(grub_video_i386_vbefill_direct24): ...to this; don't re-calculate the
	video pointer position every row.
	(grub_video_i386_vbefill_index): Don't re-calculate the video pointer
	position every row.

	* video/readers/jpeg.c (grub_jpeg_decode_sos): Use new blit format
	name.
	* video/readers/png.c (grub_png_decode_image_header): Likewise.
	* video/readers/tga.c (grub_video_reader_tga): Likewise.

	* video/video.c (grub_video_get_blit_format): Detect BGR/BGRA blit
	formats, and also detect a wider range of RGB/RGBA formats.

--MP_/Wx=ngiIvHqo1Ys5jwYDPndI
Content-Type: text/x-patch; name=06_vbe-bgr-optimization.patch
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=06_vbe-bgr-optimization.patch

=3D=3D=3D modified file 'include/grub/i386/pc/vbeblit.h'
--- include/grub/i386/pc/vbeblit.h	2007-07-21 22:32:33 +0000
+++ include/grub/i386/pc/vbeblit.h	2008-08-31 05:52:21 +0000
@@ -25,55 +25,93 @@
 struct grub_video_i386_vbeblit_info;
=20
 void
-grub_video_i386_vbeblit_R8G8B8A8_R8G8B8A8 (struct grub_video_i386_vbeblit_=
info *dst,
-                                           struct grub_video_i386_vbeblit_=
info *src,
-                                           int x, int y, int width, int he=
ight,
-                                           int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_R8G8B8X8_R8G8B8X8 (struct grub_video_i386_vbeblit_=
info *dst,
-                                           struct grub_video_i386_vbeblit_=
info *src,
-                                           int x, int y, int width, int he=
ight,
-                                           int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_R8G8B8_R8G8B8A8 (struct grub_video_i386_vbeblit_in=
fo *dst,
-                                         struct grub_video_i386_vbeblit_in=
fo *src,
-                                         int x, int y, int width, int heig=
ht,
-                                         int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_R8G8B8_R8G8B8X8 (struct grub_video_i386_vbeblit_in=
fo *dst,
-                                         struct grub_video_i386_vbeblit_in=
fo *src,
-                                         int x, int y, int width, int heig=
ht,
-                                         int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_index_R8G8B8A8 (struct grub_video_i386_vbeblit_inf=
o *dst,
-                                        struct grub_video_i386_vbeblit_inf=
o *src,
-                                        int x, int y, int width, int heigh=
t,
-                                        int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_index_R8G8B8X8 (struct grub_video_i386_vbeblit_inf=
o *dst,
-                                        struct grub_video_i386_vbeblit_inf=
o *src,
-                                        int x, int y, int width, int heigh=
t,
-                                        int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_R8G8B8A8_R8G8B8 (struct grub_video_i386_vbeblit_in=
fo *dst,
-                                         struct grub_video_i386_vbeblit_in=
fo *src,
-                                         int x, int y, int width, int heig=
ht,
-                                         int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_R8G8B8_R8G8B8 (struct grub_video_i386_vbeblit_info=
 *dst,
-                                       struct grub_video_i386_vbeblit_info=
 *src,
-                                       int x, int y, int width, int height,
-                                       int offset_x, int offset_y);
-
-void
-grub_video_i386_vbeblit_index_R8G8B8 (struct grub_video_i386_vbeblit_info =
*dst,
+grub_video_i386_vbeblit_BGRX8888_RGBX8888 (struct grub_video_i386_vbeblit_=
info *dst,
+                                           struct grub_video_i386_vbeblit_=
info *src,
+                                           int x, int y, int width, int he=
ight,
+                                           int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_BGRA8888_RGB888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo *src,
+                                         int x, int y, int width, int heig=
ht,
+                                         int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_BGR888_RGB888 (struct grub_video_i386_vbeblit_info=
 *dst,
+                                       struct grub_video_i386_vbeblit_info=
 *src,
+                                       int x, int y, int width, int height,
+                                       int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_BGRA8888_RGBA8888 (struct grub_video_i386_vbeblit_=
info *dst,
+                                           struct grub_video_i386_vbeblit_=
info *src,
+                                           int x, int y, int width, int he=
ight,
+                                           int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_BGR888_RGBA8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo *src,
+                                         int x, int y, int width, int heig=
ht,
+                                         int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_BGR888_RGBX8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo *src,
+                                         int x, int y, int width, int heig=
ht,
+                                         int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_RGBA8888_RGBA8888 (struct grub_video_i386_vbeblit_=
info *dst,
+                                           struct grub_video_i386_vbeblit_=
info *src,
+                                           int x, int y, int width, int he=
ight,
+                                           int offset_x, int offset_y);
+
+/* Direct copy for compatible 32 bpp blit formats.
+ * (RGBA8888->RGBA8888, BGRA8888->BGRA8888, etc.) */
+void
+grub_video_i386_vbeblit_direct32_copy (struct grub_video_i386_vbeblit_info=
 *dst,
+                                       struct grub_video_i386_vbeblit_info=
 *src,
+                                       int x, int y, int width, int height,
+                                       int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_RGB888_RGBA8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo *src,
+                                         int x, int y, int width, int heig=
ht,
+                                         int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_RGB888_RGBX8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo *src,
+                                         int x, int y, int width, int heig=
ht,
+                                         int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_index_RGBA8888 (struct grub_video_i386_vbeblit_inf=
o *dst,
+                                        struct grub_video_i386_vbeblit_inf=
o *src,
+                                        int x, int y, int width, int heigh=
t,
+                                        int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_index_RGBX8888 (struct grub_video_i386_vbeblit_inf=
o *dst,
+                                        struct grub_video_i386_vbeblit_inf=
o *src,
+                                        int x, int y, int width, int heigh=
t,
+                                        int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_RGBA8888_RGB888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo *src,
+                                         int x, int y, int width, int heig=
ht,
+                                         int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_RGB888_RGB888 (struct grub_video_i386_vbeblit_info=
 *dst,
+                                       struct grub_video_i386_vbeblit_info=
 *src,
+                                       int x, int y, int width, int height,
+                                       int offset_x, int offset_y);
+
+void
+grub_video_i386_vbeblit_index_RGB888 (struct grub_video_i386_vbeblit_info =
*dst,
                                       struct grub_video_i386_vbeblit_info =
*src,
                                       int x, int y, int width, int height,
                                       int offset_x, int offset_y);

=3D=3D=3D modified file 'include/grub/i386/pc/vbefill.h'
--- include/grub/i386/pc/vbefill.h	2007-07-21 22:32:33 +0000
+++ include/grub/i386/pc/vbefill.h	2008-08-31 05:52:21 +0000
@@ -25,14 +25,14 @@
 struct grub_video_i386_vbeblit_info;
=20
 void
-grub_video_i386_vbefill_R8G8B8A8 (struct grub_video_i386_vbeblit_info *dst,
+grub_video_i386_vbefill_direct32 (struct grub_video_i386_vbeblit_info *dst,
                                   grub_video_color_t color,  int x, int y,
                                   int width, int height);
=20
 void
-grub_video_i386_vbefill_R8G8B8 (struct grub_video_i386_vbeblit_info *dst,
-                                grub_video_color_t color, int x, int y,
-                                int width, int height);
+grub_video_i386_vbefill_direct24 (struct grub_video_i386_vbeblit_info *dst,
+                                  grub_video_color_t color, int x, int y,
+                                  int width, int height);
=20
 void
 grub_video_i386_vbefill_index (struct grub_video_i386_vbeblit_info *dst,

=3D=3D=3D modified file 'include/grub/video.h'
--- include/grub/video.h	2008-01-01 12:02:07 +0000
+++ include/grub/video.h	2008-08-31 05:52:21 +0000
@@ -55,14 +55,12 @@
 /* Defined blitting formats.  */
 enum grub_video_blit_format
   {
-    /* Follow exactly field & mask information.  */
-    GRUB_VIDEO_BLIT_FORMAT_RGBA,
-    /* Make optimization assumption.  */
-    GRUB_VIDEO_BLIT_FORMAT_R8G8B8A8,
-    /* Follow exactly field & mask information.  */
-    GRUB_VIDEO_BLIT_FORMAT_RGB,
-    /* Make optimization assumption.  */
-    GRUB_VIDEO_BLIT_FORMAT_R8G8B8,
+    GRUB_VIDEO_BLIT_FORMAT_RGBA,       /* General: Use fields & masks. */
+    GRUB_VIDEO_BLIT_FORMAT_RGBA_8888,  /* Optimized format. */
+    GRUB_VIDEO_BLIT_FORMAT_BGRA_8888,  /* Optimized format. */
+    GRUB_VIDEO_BLIT_FORMAT_RGB,        /* General: Use fields & masks. */
+    GRUB_VIDEO_BLIT_FORMAT_RGB_888,    /* Optimized format. */
+    GRUB_VIDEO_BLIT_FORMAT_BGR_888,    /* Optimized format. */
     /* When needed, decode color or just use value as is.  */
     GRUB_VIDEO_BLIT_FORMAT_INDEXCOLOR
   };

=3D=3D=3D modified file 'video/bitmap.c'
--- video/bitmap.c	2007-07-21 22:32:33 +0000
+++ video/bitmap.c	2008-08-31 05:52:21 +0000
@@ -78,7 +78,7 @@
=20
   switch (blit_format)
     {
-      case GRUB_VIDEO_BLIT_FORMAT_R8G8B8A8:
+      case GRUB_VIDEO_BLIT_FORMAT_RGBA_8888:
         mode_info->mode_type =3D GRUB_VIDEO_MODE_TYPE_RGB=20
                                | GRUB_VIDEO_MODE_TYPE_ALPHA;
         mode_info->bpp =3D 32;
@@ -94,7 +94,7 @@
         mode_info->reserved_field_pos =3D 24;
         break;
=20
-      case GRUB_VIDEO_BLIT_FORMAT_R8G8B8:
+      case GRUB_VIDEO_BLIT_FORMAT_RGB_888:
         mode_info->mode_type =3D GRUB_VIDEO_MODE_TYPE_RGB;
         mode_info->bpp =3D 24;
         mode_info->bytes_per_pixel =3D 3;

=3D=3D=3D modified file 'video/i386/pc/vbe.c'
--- video/i386/pc/vbe.c	2008-01-21 15:48:27 +0000
+++ video/i386/pc/vbe.c	2008-08-31 05:52:21 +0000
@@ -876,17 +876,24 @@
   target.data =3D render_target->data;
=20
   /* Try to figure out more optimized version.  */
-  if (target.mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R8G8B8A8)
-    {
-      grub_video_i386_vbefill_R8G8B8A8 (&target, color, x, y,=20
-                                        width, height);
-      return GRUB_ERR_NONE;
-    }
-
-  if (target.mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R8G8B8)
-    {
-      grub_video_i386_vbefill_R8G8B8 (&target, color, x, y,
-                                      width, height);
+  if (target.mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_BGRA_888=
8)
+    {
+      grub_video_i386_vbefill_direct32 (&target, color, x, y,=20
+                                        width, height);
+      return GRUB_ERR_NONE;
+    }
+
+  if (target.mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_RGBA_888=
8)
+    {
+      grub_video_i386_vbefill_direct32 (&target, color, x, y,=20
+                                        width, height);
+      return GRUB_ERR_NONE;
+    }
+
+  if (target.mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_RGB_888)
+    {
+      grub_video_i386_vbefill_direct24 (&target, color, x, y,
+                                        width, height);
       return GRUB_ERR_NONE;
     }
=20
@@ -985,19 +992,35 @@
   if (oper =3D=3D GRUB_VIDEO_BLIT_REPLACE)
     {
       /* Try to figure out more optimized version for replace operator.  */
-      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R8G=
8B8A8)
+      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_RGB=
A_8888)
         {
-          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_R8G8B8A8)
-            {
-              grub_video_i386_vbeblit_R8G8B8X8_R8G8B8X8 (target, source,
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_RGBA_8888)
+            {
+              grub_video_i386_vbeblit_direct32_copy (target, source,
+                                                     x, y, width, height,
+                                                     offset_x, offset_y);
+              return;
+            }
+
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_BGRA_8888)
+            {
+              grub_video_i386_vbeblit_BGRX8888_RGBX8888 (target, source,
                                                          x, y, width, heig=
ht,
                                                          offset_x, offset_=
y);
               return;
             }
=20
-          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_R8G8B8)
-            {
-              grub_video_i386_vbeblit_R8G8B8_R8G8B8X8 (target, source,
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_BGR_888)
+            {
+              grub_video_i386_vbeblit_BGR888_RGBX8888 (target, source,
+                                                       x, y, width, height,
+                                                       offset_x, offset_y);
+              return;
+            }
+
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_RGB_888)
+            {
+              grub_video_i386_vbeblit_RGB888_RGBX8888 (target, source,
                                                        x, y, width, height,
                                                        offset_x, offset_y);
               return;
@@ -1005,26 +1028,42 @@
=20
           if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_INDEXCOLOR)
             {
-              grub_video_i386_vbeblit_index_R8G8B8X8 (target, source,
+              grub_video_i386_vbeblit_index_RGBX8888 (target, source,
                                                       x, y, width, height,
                                                       offset_x, offset_y);
               return;
             }
         }
=20
-      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R8G=
8B8)
+      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_RGB=
_888)
         {
-          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_R8G8B8A8)
-            {
-              grub_video_i386_vbeblit_R8G8B8A8_R8G8B8 (target, source,
-                                                       x, y, width, height,
-                                                       offset_x, offset_y);
-              return;
-            }
-
-          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_R8G8B8)
-            {
-              grub_video_i386_vbeblit_R8G8B8_R8G8B8 (target, source,
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_BGRA_8888)
+            {
+              grub_video_i386_vbeblit_BGRA8888_RGB888 (target, source,
+                                                       x, y, width, height,
+                                                       offset_x, offset_y);
+              return;
+            }
+
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_RGBA_8888)
+            {
+              grub_video_i386_vbeblit_RGBA8888_RGB888 (target, source,
+                                                       x, y, width, height,
+                                                       offset_x, offset_y);
+              return;
+            }
+
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_BGR_888)
+            {
+              grub_video_i386_vbeblit_BGR888_RGB888 (target, source,
+                                                     x, y, width, height,
+                                                     offset_x, offset_y);
+              return;
+            }
+
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_RGB_888)
+            {
+              grub_video_i386_vbeblit_RGB888_RGB888 (target, source,
                                                      x, y, width, height,
                                                      offset_x, offset_y);
               return;
@@ -1032,13 +1071,24 @@
=20
           if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_INDEXCOLOR)
             {
-              grub_video_i386_vbeblit_index_R8G8B8 (target, source,
+              grub_video_i386_vbeblit_index_RGB888 (target, source,
                                                     x, y, width, height,
                                                     offset_x, offset_y);
               return;
             }
         }
=20
+      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_BGR=
A_8888)
+        {
+          if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_BGRA_8888)
+            {
+              grub_video_i386_vbeblit_direct32_copy (target, source,
+                                                     x, y, width, height,
+                                                     offset_x, offset_y);
+              return;
+            }
+        }
+
       if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_IND=
EXCOLOR)
         {
           if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT=
_INDEXCOLOR)
@@ -1057,19 +1107,35 @@
   else
     {
       /* Try to figure out more optimized blend operator.  */
-      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R8G=
8B8A8)
+      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_RGB=
A_8888)
       {
-        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
8G8B8A8)
-        {
-          grub_video_i386_vbeblit_R8G8B8A8_R8G8B8A8 (target, source,
-              x, y, width, height,
-              offset_x, offset_y);
-          return;
-        }
-
-        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
8G8B8)
-        {
-          grub_video_i386_vbeblit_R8G8B8_R8G8B8A8 (target, source,
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_B=
GRA_8888)
+        {
+          grub_video_i386_vbeblit_BGRA8888_RGBA8888 (target, source,
+              x, y, width, height,
+              offset_x, offset_y);
+          return;
+        }
+
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
GBA_8888)
+        {
+          grub_video_i386_vbeblit_RGBA8888_RGBA8888 (target, source,
+              x, y, width, height,
+              offset_x, offset_y);
+          return;
+        }
+
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_B=
GR_888)
+        {
+          grub_video_i386_vbeblit_BGR888_RGBA8888 (target, source,
+              x, y, width, height,
+              offset_x, offset_y);
+          return;
+        }
+
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
GB_888)
+        {
+          grub_video_i386_vbeblit_RGB888_RGBA8888 (target, source,
               x, y, width, height,
               offset_x, offset_y);
           return;
@@ -1077,26 +1143,42 @@
=20
         if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_I=
NDEXCOLOR)
         {
-          grub_video_i386_vbeblit_index_R8G8B8A8 (target, source,
+          grub_video_i386_vbeblit_index_RGBA8888 (target, source,
               x, y, width, height,
               offset_x, offset_y);
           return;
         }
       }
=20
-      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R8G=
8B8)
+      if (source->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_RGB=
_888)
       {
-        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
8G8B8A8)
-        {
-          grub_video_i386_vbeblit_R8G8B8A8_R8G8B8 (target, source,
-              x, y, width, height,
-              offset_x, offset_y);
-          return;
-        }
-
-        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
8G8B8)
-        {
-          grub_video_i386_vbeblit_R8G8B8_R8G8B8 (target, source,
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_B=
GRA_8888)
+        {
+          grub_video_i386_vbeblit_BGRA8888_RGB888 (target, source,
+              x, y, width, height,
+              offset_x, offset_y);
+          return;
+        }
+
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
GBA_8888)
+        {
+          grub_video_i386_vbeblit_RGBA8888_RGB888 (target, source,
+              x, y, width, height,
+              offset_x, offset_y);
+          return;
+        }
+
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_B=
GR_888)
+        {
+          grub_video_i386_vbeblit_BGR888_RGB888 (target, source,
+              x, y, width, height,
+              offset_x, offset_y);
+          return;
+        }
+
+        if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_R=
GB_888)
+        {
+          grub_video_i386_vbeblit_RGB888_RGB888 (target, source,
               x, y, width, height,
               offset_x, offset_y);
           return;
@@ -1104,7 +1186,7 @@
=20
         if (target->mode_info->blit_format =3D=3D GRUB_VIDEO_BLIT_FORMAT_I=
NDEXCOLOR)
         {
-          grub_video_i386_vbeblit_index_R8G8B8 (target, source,
+          grub_video_i386_vbeblit_index_RGB888 (target, source,
               x, y, width, height,
               offset_x, offset_y);
           return;

=3D=3D=3D modified file 'video/i386/pc/vbeblit.c'
--- video/i386/pc/vbeblit.c	2008-01-01 12:02:07 +0000
+++ video/i386/pc/vbeblit.c	2008-08-31 05:52:21 +0000
@@ -35,7 +35,343 @@
 #include <grub/video.h>
=20
 void
-grub_video_i386_vbeblit_R8G8B8A8_R8G8B8A8 (struct grub_video_i386_vbeblit_=
info *dst,
+grub_video_i386_vbeblit_BGRX8888_RGBX8888 (struct grub_video_i386_vbeblit_=
info
+                                           *dst,
+                                           struct grub_video_i386_vbeblit_=
info
+                                           *src, int x, int y, int width,
+                                           int height, int offset_x,
+                                           int offset_y)
+{
+  int i;
+  int j;
+  grub_uint8_t *srcptr;
+  grub_uint8_t *dstptr;
+  unsigned srcrowskip;
+  unsigned dstrowskip;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  srcrowskip =3D
+    src->mode_info->pitch - src->mode_info->bytes_per_pixel * width;
+  dstrowskip =3D
+    dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+
+  srcptr =3D (grub_uint8_t *) get_data_ptr (src, offset_x, offset_y);
+  dstptr =3D (grub_uint8_t *) get_data_ptr (dst, x, y);
+  for (j =3D 0; j < height; j++)
+    {
+      for (i =3D 0; i < width; i++)
+        {
+          grub_uint8_t r =3D *srcptr++;
+          grub_uint8_t g =3D *srcptr++;
+          grub_uint8_t b =3D *srcptr++;
+          grub_uint8_t a =3D *srcptr++;
+
+          *dstptr++ =3D b;
+          *dstptr++ =3D g;
+          *dstptr++ =3D r;
+          *dstptr++ =3D a;
+        }
+      srcptr +=3D srcrowskip;
+      dstptr +=3D dstrowskip;
+    }
+}
+
+void
+grub_video_i386_vbeblit_BGRA8888_RGB888 (struct grub_video_i386_vbeblit_in=
fo
+                                         *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo
+                                         *src, int x, int y, int width,
+                                         int height, int offset_x,
+                                         int offset_y)
+{
+  int i;
+  int j;
+  grub_uint8_t *srcptr;
+  grub_uint8_t *dstptr;
+  unsigned srcrowskip;
+  unsigned dstrowskip;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  srcrowskip =3D
+    src->mode_info->pitch - src->mode_info->bytes_per_pixel * width;
+  dstrowskip =3D
+    dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+
+  srcptr =3D (grub_uint8_t *) get_data_ptr (src, offset_x, offset_y);
+  dstptr =3D (grub_uint8_t *) get_data_ptr (dst, x, y);
+  for (j =3D 0; j < height; j++)
+    {
+      for (i =3D 0; i < width; i++)
+        {
+          grub_uint8_t r =3D *srcptr++;
+          grub_uint8_t g =3D *srcptr++;
+          grub_uint8_t b =3D *srcptr++;
+
+          *dstptr++ =3D b;
+          *dstptr++ =3D g;
+          *dstptr++ =3D r;
+          *dstptr++ =3D 255;      /* Alpha component: Set opaque. */
+        }
+      srcptr +=3D srcrowskip;
+      dstptr +=3D dstrowskip;
+    }
+}
+
+void
+grub_video_i386_vbeblit_BGR888_RGB888 (struct grub_video_i386_vbeblit_info
+                                         *dst,
+                                         struct grub_video_i386_vbeblit_in=
fo
+                                         *src, int x, int y, int width,
+                                         int height, int offset_x,
+                                         int offset_y)
+{
+  int i;
+  int j;
+  grub_uint8_t *srcptr;
+  grub_uint8_t *dstptr;
+  unsigned srcrowskip;
+  unsigned dstrowskip;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  srcrowskip =3D
+    src->mode_info->pitch - src->mode_info->bytes_per_pixel * width;
+  dstrowskip =3D
+    dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+
+  srcptr =3D (grub_uint8_t *) get_data_ptr (src, offset_x, offset_y);
+  dstptr =3D (grub_uint8_t *) get_data_ptr (dst, x, y);
+  for (j =3D 0; j < height; j++)
+    {
+      for (i =3D 0; i < width; i++)
+        {
+          grub_uint8_t r =3D *srcptr++;
+          grub_uint8_t g =3D *srcptr++;
+          grub_uint8_t b =3D *srcptr++;
+
+          *dstptr++ =3D b;
+          *dstptr++ =3D g;
+          *dstptr++ =3D r;
+        }
+      srcptr +=3D srcrowskip;
+      dstptr +=3D dstrowskip;
+    }
+}
+
+void
+grub_video_i386_vbeblit_BGRA8888_RGBA8888 (struct grub_video_i386_vbeblit_=
info *dst,
+                                           struct grub_video_i386_vbeblit_=
info *src,
+                                           int x, int y, int width, int he=
ight,
+                                           int offset_x, int offset_y)
+{
+  grub_uint32_t *srcptr;
+  grub_uint32_t *dstptr;
+  unsigned srcrowskip;
+  unsigned dstrowskip;
+  int i;
+  int j;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  srcrowskip =3D
+    src->mode_info->pitch - src->mode_info->bytes_per_pixel * width;
+  dstrowskip =3D
+    dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+
+  srcptr =3D (grub_uint32_t *) get_data_ptr (src, offset_x, offset_y);
+  dstptr =3D (grub_uint32_t *) get_data_ptr (dst, x, y);
+
+  for (j =3D 0; j < height; j++)
+    {
+      for (i =3D 0; i < width; i++)
+        {
+          grub_uint32_t color;
+          unsigned int sr;
+          unsigned int sg;
+          unsigned int sb;
+          unsigned int a;
+          unsigned int dr;
+          unsigned int dg;
+          unsigned int db;
+
+          color =3D *srcptr++;
+
+          a =3D color >> 24;
+
+          if (a =3D=3D 0)
+            {
+              /* Skip transparent source pixels.  */
+              dstptr++;
+              continue;
+            }
+
+          sr =3D (color >> 0) & 0xFF;
+          sg =3D (color >> 8) & 0xFF;
+          sb =3D (color >> 16) & 0xFF;
+
+          if (a =3D=3D 255)
+            {
+              /* Opaque pixel shortcut.  */
+              dr =3D sr;
+              dg =3D sg;
+              db =3D sb;
+            }
+          else
+            {
+              /* General pixel color blending.  */
+              color =3D *dstptr;
+
+              dr =3D (color >> 16) & 0xFF;
+              dr =3D (dr * (255 - a) + sr * a) / 255;
+              dg =3D (color >> 8) & 0xFF;
+              dg =3D (dg * (255 - a) + sg * a) / 255;
+              db =3D (color >> 0) & 0xFF;
+              db =3D (db * (255 - a) + sb * a) / 255;
+            }
+
+          color =3D (a << 24) | (dr << 16) | (dg << 8) | db;
+
+          *dstptr++ =3D color;
+        }
+
+      srcptr =3D (grub_uint32_t *) (((grub_uint8_t *) srcptr) + srcrowskip=
);
+      dstptr =3D (grub_uint32_t *) (((grub_uint8_t *) dstptr) + dstrowskip=
);
+    }
+}
+
+void
+grub_video_i386_vbeblit_BGR888_RGBA8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                          struct grub_video_i386_vbeblit_i=
nfo *src,
+                                          int x, int y, int width, int hei=
ght,
+                                          int offset_x, int offset_y)
+{
+  grub_uint32_t *srcptr;
+  grub_uint8_t *dstptr;
+  unsigned srcrowskip;
+  unsigned dstrowskip;
+  int i;
+  int j;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  srcrowskip =3D
+    src->mode_info->pitch - src->mode_info->bytes_per_pixel * width;
+  dstrowskip =3D
+    dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+
+  srcptr =3D (grub_uint32_t *) get_data_ptr (src, offset_x, offset_y);
+  dstptr =3D (grub_uint8_t *) get_data_ptr (dst, x, y);
+
+  for (j =3D 0; j < height; j++)
+    {
+      for (i =3D 0; i < width; i++)
+        {
+          grub_uint32_t color;
+          unsigned int sr;
+          unsigned int sg;
+          unsigned int sb;
+          unsigned int a;
+          unsigned int dr;
+          unsigned int dg;
+          unsigned int db;
+
+          color =3D *srcptr++;
+
+          a =3D color >> 24;
+
+          if (a =3D=3D 0)
+            {
+              /* Skip transparent source pixels.  */
+              dstptr +=3D 3;
+              continue;
+            }
+
+          sr =3D (color >> 0) & 0xFF;
+          sg =3D (color >> 8) & 0xFF;
+          sb =3D (color >> 16) & 0xFF;
+
+          if (a =3D=3D 255)
+            {
+              /* Opaque pixel shortcut.  */
+              dr =3D sr;
+              dg =3D sg;
+              db =3D sb;
+            }
+          else
+            {
+              /* General pixel color blending.  */
+              color =3D *dstptr;
+
+              db =3D dstptr[0];
+              db =3D (db * (255 - a) + sb * a) / 255;
+              dg =3D dstptr[1];
+              dg =3D (dg * (255 - a) + sg * a) / 255;
+              dr =3D dstptr[2];
+              dr =3D (dr * (255 - a) + sr * a) / 255;
+            }
+
+          *dstptr++ =3D db;
+          *dstptr++ =3D dg;
+          *dstptr++ =3D dr;
+        }
+
+      srcptr =3D (grub_uint32_t *) (((grub_uint8_t *) srcptr) + srcrowskip=
);
+      dstptr +=3D dstrowskip;
+    }
+}
+
+void
+grub_video_i386_vbeblit_BGR888_RGBX8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
+                                          struct grub_video_i386_vbeblit_i=
nfo *src,
+                                          int x, int y, int width, int hei=
ght,
+                                          int offset_x, int offset_y)
+{
+  grub_uint32_t *srcptr;
+  grub_uint8_t *dstptr;
+  unsigned srcrowskip;
+  unsigned dstrowskip;
+  int i;
+  int j;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  srcrowskip =3D
+    src->mode_info->pitch - src->mode_info->bytes_per_pixel * width;
+  dstrowskip =3D
+    dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * width;
+
+  srcptr =3D (grub_uint32_t *) get_data_ptr (src, offset_x, offset_y);
+  dstptr =3D (grub_uint8_t *) get_data_ptr (dst, x, y);
+
+  for (j =3D 0; j < height; j++)
+    {
+      for (i =3D 0; i < width; i++)
+        {
+          grub_uint32_t color;
+          grub_uint8_t sr;
+          grub_uint8_t sg;
+          grub_uint8_t sb;
+
+          color =3D *srcptr++;
+
+          sr =3D (color >> 0) & 0xFF;
+          sg =3D (color >> 8) & 0xFF;
+          sb =3D (color >> 16) & 0xFF;
+
+          *dstptr++ =3D sb;
+          *dstptr++ =3D sg;
+          *dstptr++ =3D sr;
+        }
+
+      srcptr =3D (grub_uint32_t *) (((grub_uint8_t *) srcptr) + srcrowskip=
);
+      dstptr +=3D dstrowskip;
+    }
+}
+
+void
+grub_video_i386_vbeblit_RGBA8888_RGBA8888 (struct grub_video_i386_vbeblit_=
info *dst,
                                            struct grub_video_i386_vbeblit_=
info *src,
                                            int x, int y, int width, int he=
ight,
                                            int offset_x, int offset_y)
@@ -101,10 +437,10 @@
 }
=20
 void
-grub_video_i386_vbeblit_R8G8B8X8_R8G8B8X8 (struct grub_video_i386_vbeblit_=
info *dst,
-                                           struct grub_video_i386_vbeblit_=
info *src,
-                                           int x, int y, int width, int he=
ight,
-                                           int offset_x, int offset_y)
+grub_video_i386_vbeblit_direct32_copy (struct grub_video_i386_vbeblit_info=
 *dst,
+                                       struct grub_video_i386_vbeblit_info=
 *src,
+                                       int x, int y, int width, int height,
+                                       int offset_x, int offset_y)
 {
   int j;
   grub_uint32_t *srcptr;
@@ -126,7 +462,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_R8G8B8_R8G8B8A8 (struct grub_video_i386_vbeblit_in=
fo *dst,
+grub_video_i386_vbeblit_RGB888_RGBA8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
                                          struct grub_video_i386_vbeblit_in=
fo *src,
                                          int x, int y, int width, int heig=
ht,
                                          int offset_x, int offset_y)
@@ -193,7 +529,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_R8G8B8_R8G8B8X8 (struct grub_video_i386_vbeblit_in=
fo *dst,
+grub_video_i386_vbeblit_RGB888_RGBX8888 (struct grub_video_i386_vbeblit_in=
fo *dst,
                                          struct grub_video_i386_vbeblit_in=
fo *src,
                                          int x, int y, int width, int heig=
ht,
                                          int offset_x, int offset_y)
@@ -231,7 +567,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_index_R8G8B8A8 (struct grub_video_i386_vbeblit_inf=
o *dst,
+grub_video_i386_vbeblit_index_RGBA8888 (struct grub_video_i386_vbeblit_inf=
o *dst,
                                         struct grub_video_i386_vbeblit_inf=
o *src,
                                         int x, int y, int width, int heigh=
t,
                                         int offset_x, int offset_y)
@@ -295,7 +631,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_index_R8G8B8X8 (struct grub_video_i386_vbeblit_inf=
o *dst,
+grub_video_i386_vbeblit_index_RGBX8888 (struct grub_video_i386_vbeblit_inf=
o *dst,
                                         struct grub_video_i386_vbeblit_inf=
o *src,
                                         int x, int y, int width, int heigh=
t,
                                         int offset_x, int offset_y)
@@ -332,7 +668,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_R8G8B8A8_R8G8B8 (struct grub_video_i386_vbeblit_in=
fo *dst,
+grub_video_i386_vbeblit_RGBA8888_RGB888 (struct grub_video_i386_vbeblit_in=
fo *dst,
                                          struct grub_video_i386_vbeblit_in=
fo *src,
                                          int x, int y, int width, int heig=
ht,
                                          int offset_x, int offset_y)
@@ -368,7 +704,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_R8G8B8_R8G8B8 (struct grub_video_i386_vbeblit_info=
 *dst,
+grub_video_i386_vbeblit_RGB888_RGB888 (struct grub_video_i386_vbeblit_info=
 *dst,
                                        struct grub_video_i386_vbeblit_info=
 *src,
                                        int x, int y, int width, int height,
                                        int offset_x, int offset_y)
@@ -393,7 +729,7 @@
 }
=20
 void
-grub_video_i386_vbeblit_index_R8G8B8 (struct grub_video_i386_vbeblit_info =
*dst,
+grub_video_i386_vbeblit_index_RGB888 (struct grub_video_i386_vbeblit_info =
*dst,
                                       struct grub_video_i386_vbeblit_info =
*src,
                                       int x, int y, int width, int height,
                                       int offset_x, int offset_y)

=3D=3D=3D modified file 'video/i386/pc/vbefill.c'
--- video/i386/pc/vbefill.c	2007-07-21 22:32:33 +0000
+++ video/i386/pc/vbefill.c	2008-08-31 05:52:21 +0000
@@ -34,51 +34,63 @@
 #include <grub/video.h>
=20
 void
-grub_video_i386_vbefill_R8G8B8A8 (struct grub_video_i386_vbeblit_info *dst,
+grub_video_i386_vbefill_direct32 (struct grub_video_i386_vbeblit_info *dst,
                                   grub_video_color_t color, int x, int y,
                                   int width, int height)
 {
   int i;
   int j;
   grub_uint32_t *dstptr;
-
-  /* We do not need to worry about data being out of bounds
-     as we assume that everything has been checked before.  */
+  grub_size_t rowskip;
+
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  rowskip =3D dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * wi=
dth;
+
+  /* Get the start address. */
+  dstptr =3D (grub_uint32_t *) grub_video_vbe_get_video_ptr (dst, x, y);
=20
   for (j =3D 0; j < height; j++)
     {
-      dstptr =3D (grub_uint32_t *)grub_video_vbe_get_video_ptr (dst, x, y =
+ j);
-
       for (i =3D 0; i < width; i++)
         *dstptr++ =3D color;
+
+      /* Advance the dest pointer to the right location on the next line. =
*/
+      dstptr =3D (grub_uint32_t *) (((char *) dstptr) + rowskip);
     }
 }
=20
 void
-grub_video_i386_vbefill_R8G8B8 (struct grub_video_i386_vbeblit_info *dst,
-                                grub_video_color_t color, int x, int y,
-                                int width, int height)
+grub_video_i386_vbefill_direct24 (struct grub_video_i386_vbeblit_info *dst,
+                                  grub_video_color_t color, int x, int y,
+                                  int width, int height)
 {
   int i;
   int j;
+  grub_size_t rowskip;
   grub_uint8_t *dstptr;
-  grub_uint8_t fillr =3D (grub_uint8_t)((color >> 0) & 0xFF);
-  grub_uint8_t fillg =3D (grub_uint8_t)((color >> 8) & 0xFF);
-  grub_uint8_t fillb =3D (grub_uint8_t)((color >> 16) & 0xFF);
+  grub_uint8_t fill0 =3D (grub_uint8_t)((color >> 0) & 0xFF);
+  grub_uint8_t fill1 =3D (grub_uint8_t)((color >> 8) & 0xFF);
+  grub_uint8_t fill2 =3D (grub_uint8_t)((color >> 16) & 0xFF);
=20
-  /* We do not need to worry about data being out of bounds
-     as we assume that everything has been checked before.  */
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  rowskip =3D dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * wi=
dth;
+ =20
+  /* Get the start address. */
+  dstptr =3D (grub_uint8_t *) grub_video_vbe_get_video_ptr (dst, x, y);
=20
   for (j =3D 0; j < height; j++)
     {
-      dstptr =3D (grub_uint8_t *)grub_video_vbe_get_video_ptr (dst, x, y +=
 j);
-
       for (i =3D 0; i < width; i++)
         {
-          *dstptr++ =3D fillr;
-          *dstptr++ =3D fillg;
-          *dstptr++ =3D fillb;
+          *dstptr++ =3D fill0;
+          *dstptr++ =3D fill1;
+          *dstptr++ =3D fill2;
         }
+
+      /* Advance the dest pointer to the right location on the next line. =
*/
+      dstptr +=3D rowskip;
     }
 }
=20
@@ -89,18 +101,24 @@
 {
   int i;
   int j;
+  grub_size_t rowskip;
   grub_uint8_t *dstptr;
   grub_uint8_t fill =3D (grub_uint8_t)color & 0xFF;
=20
-  /* We do not need to worry about data being out of bounds
-     as we assume that everything has been checked before.  */
+  /* Calculate the number of bytes to advance from the end of one line
+   * to the beginning of the next line. */
+  rowskip =3D dst->mode_info->pitch - dst->mode_info->bytes_per_pixel * wi=
dth;
+
+  /* Get the start address. */
+  dstptr =3D (grub_uint8_t *) grub_video_vbe_get_video_ptr (dst, x, y);
=20
   for (j =3D 0; j < height; j++)
     {
-      dstptr =3D (grub_uint8_t *)grub_video_vbe_get_video_ptr (dst, x, y +=
 j);
-
       for (i =3D 0; i < width; i++)
         *dstptr++ =3D fill;
+     =20
+      /* Advance the dest pointer to the right location on the next line. =
*/
+      dstptr +=3D rowskip;
     }
 }
=20
@@ -112,9 +130,6 @@
   int i;
   int j;
=20
-  /* We do not need to worry about data being out of bounds
-     as we assume that everything has been checked before.  */
-
   for (j =3D 0; j < height; j++)
     for (i =3D 0; i < width; i++)
       set_pixel (dst, x+i, y+j, color);

=3D=3D=3D modified file 'video/readers/jpeg.c'
--- video/readers/jpeg.c	2008-08-01 03:06:55 +0000
+++ video/readers/jpeg.c	2008-08-31 05:52:21 +0000
@@ -542,7 +542,7 @@
=20
   if (grub_video_bitmap_create (data->bitmap, data->image_width,
 				data->image_height,
-				GRUB_VIDEO_BLIT_FORMAT_R8G8B8))
+				GRUB_VIDEO_BLIT_FORMAT_RGB_888))
     return grub_errno;
=20
   data->bit_mask =3D 0x0;

=3D=3D=3D modified file 'video/readers/png.c'
--- video/readers/png.c	2008-08-01 03:06:55 +0000
+++ video/readers/png.c	2008-08-31 05:52:21 +0000
@@ -231,7 +231,7 @@
     {
       if (grub_video_bitmap_create (data->bitmap, data->image_width,
 				    data->image_height,
-				    GRUB_VIDEO_BLIT_FORMAT_R8G8B8))
+				    GRUB_VIDEO_BLIT_FORMAT_RGB_888))
 	return grub_errno;
       data->bpp =3D 3;
     }
@@ -239,7 +239,7 @@
     {
       if (grub_video_bitmap_create (data->bitmap, data->image_width,
 				    data->image_height,
-				    GRUB_VIDEO_BLIT_FORMAT_R8G8B8A8))
+				    GRUB_VIDEO_BLIT_FORMAT_RGBA_8888))
 	return grub_errno;
       data->bpp =3D 4;
     }

=3D=3D=3D modified file 'video/readers/tga.c'
--- video/readers/tga.c	2008-08-01 03:06:55 +0000
+++ video/readers/tga.c	2008-08-31 05:52:21 +0000
@@ -397,7 +397,7 @@
     {
       grub_video_bitmap_create (bitmap, header.image_width,
                                 header.image_height,
-                                GRUB_VIDEO_BLIT_FORMAT_R8G8B8A8);
+                                GRUB_VIDEO_BLIT_FORMAT_RGBA_8888);
       if (grub_errno !=3D GRUB_ERR_NONE)
         {
           grub_file_close (file);
@@ -420,7 +420,7 @@
     {
       grub_video_bitmap_create (bitmap, header.image_width,
                                 header.image_height,
-                                GRUB_VIDEO_BLIT_FORMAT_R8G8B8);
+                                GRUB_VIDEO_BLIT_FORMAT_RGB_888);
       if (grub_errno !=3D GRUB_ERR_NONE)
         {
           grub_file_close (file);

=3D=3D=3D modified file 'video/video.c'
--- video/video.c	2008-01-01 12:02:07 +0000
+++ video/video.c	2008-08-31 05:52:21 +0000
@@ -152,15 +152,22 @@
   if (mode_info->bpp =3D=3D 32)
     {
       if ((mode_info->red_mask_size =3D=3D 8)
+          && (mode_info->red_field_pos =3D=3D 16)
+          && (mode_info->green_mask_size =3D=3D 8)
+          && (mode_info->green_field_pos =3D=3D 8)
+          && (mode_info->blue_mask_size =3D=3D 8)
+          && (mode_info->blue_field_pos =3D=3D 0))
+        {
+          return GRUB_VIDEO_BLIT_FORMAT_BGRA_8888;
+        }
+      if ((mode_info->red_mask_size =3D=3D 8)
           && (mode_info->red_field_pos =3D=3D 0)
           && (mode_info->green_mask_size =3D=3D 8)
           && (mode_info->green_field_pos =3D=3D 8)
           && (mode_info->blue_mask_size =3D=3D 8)
-          && (mode_info->blue_field_pos =3D=3D 16)
-          && (mode_info->reserved_mask_size =3D=3D 8)
-          && (mode_info->reserved_field_pos =3D=3D 24))
+          && (mode_info->blue_field_pos =3D=3D 16))
         {
-          return GRUB_VIDEO_BLIT_FORMAT_R8G8B8A8;
+          return GRUB_VIDEO_BLIT_FORMAT_RGBA_8888;
         }
     }
=20
@@ -168,13 +175,22 @@
   if (mode_info->bpp =3D=3D 24)
     {
       if ((mode_info->red_mask_size =3D=3D 8)
+          && (mode_info->red_field_pos =3D=3D 16)
+          && (mode_info->green_mask_size =3D=3D 8)
+          && (mode_info->green_field_pos =3D=3D 8)
+          && (mode_info->blue_mask_size =3D=3D 8)
+          && (mode_info->blue_field_pos =3D=3D 0))
+        {
+          return GRUB_VIDEO_BLIT_FORMAT_BGR_888;
+        }
+      if ((mode_info->red_mask_size =3D=3D 8)
           && (mode_info->red_field_pos =3D=3D 0)
           && (mode_info->green_mask_size =3D=3D 8)
           && (mode_info->green_field_pos =3D=3D 8)
           && (mode_info->blue_mask_size =3D=3D 8)
           && (mode_info->blue_field_pos =3D=3D 16))
         {
-          return GRUB_VIDEO_BLIT_FORMAT_R8G8B8;
+          return GRUB_VIDEO_BLIT_FORMAT_RGB_888;
         }
     }
=20


--MP_/Wx=ngiIvHqo1Ys5jwYDPndI--

--Sig_/sk1dz1hkW/77IXdqhLAH3l.
Content-Type: application/pgp-signature; name=signature.asc
Content-Disposition: attachment; filename=signature.asc

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v2.0.9 (GNU/Linux)

iEYEARECAAYFAki6QLoACgkQokx8fzcGbYdKVQCeK2nxnxzSDcsNetL3/wWWO6nX
yOsAn1E1d7NyetlVES3zmRgYI5bTW4qP
=ZPw5
-----END PGP SIGNATURE-----

--Sig_/sk1dz1hkW/77IXdqhLAH3l.--


