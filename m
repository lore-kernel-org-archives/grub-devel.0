Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KYt44-0004YK-31
	for mharc-grub-devel@gnu.org; Thu, 28 Aug 2008 21:46:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KYt42-0004Xm-PI
	for grub-devel@gnu.org; Thu, 28 Aug 2008 21:46:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KYt40-0004Ws-NR
	for grub-devel@gnu.org; Thu, 28 Aug 2008 21:46:14 -0400
Received: from [199.232.76.173] (port=39987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KYt40-0004Wk-FB
	for grub-devel@gnu.org; Thu, 28 Aug 2008 21:46:12 -0400
Received: from mandel.name ([85.214.43.148]:38230)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <olaf@mandel.name>) id 1KYt3z-0003EX-AG
	for grub-devel@gnu.org; Thu, 28 Aug 2008 21:46:12 -0400
Received: from gucky.stanford.edu ([171.64.56.203])
	by mandel.name with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.63)
	(envelope-from <olaf@mandel.name>) id 1KYt3r-0005eL-Vq
	for grub-devel@gnu.org; Fri, 29 Aug 2008 03:46:04 +0200
Message-ID: <48B75500.9080706@mandel.name>
Date: Thu, 28 Aug 2008 18:46:40 -0700
From: Olaf Mandel <olaf@mandel.name>
User-Agent: IceDove 1.5.0.14eol (X11/20080724)
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Enigmail-Version: 0.94.2.0
OpenPGP: id=33398848
Content-Type: multipart/signed; micalg=pgp-sha1;
	protocol="application/pgp-signature";
	boundary="------------enig55E9F31FCE63F6B07F8DB3F6"
X-SA-Exim-Connect-IP: 171.64.56.203
X-SA-Exim-Rcpt-To: grub-devel@gnu.org
X-SA-Exim-Mail-From: olaf@mandel.name
X-SA-Exim-Scanned: No (on mandel.name); SAEximRunCond expanded to false
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Subject: [patch] background_image: image centering and scaling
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
X-List-Received-Date: Fri, 29 Aug 2008 01:46:15 -0000

This is an OpenPGP/MIME signed message (RFC 2440 and 3156)
--------------enig55E9F31FCE63F6B07F8DB3F6
Content-Type: multipart/mixed;
 boundary="------------090403030706080300000500"

This is a multi-part message in MIME format.
--------------090403030706080300000500
Content-Type: text/plain; charset=ISO-8859-15
Content-Transfer-Encoding: quoted-printable

Hello,

on (some) computers with LCD monitors, the image is not automatically
scaled to full screen if the video mode is set to a lower resolution. So
the user has to set the gfxmode variable to the correct value in this
case. But then the background image provided by their distribution needs
to be rescaled by the user to fit the new screen resolution of grub.

It would be much preferable (IMO) to have grub2 rescale an existing
image automatically on loading. This seems to be the cleaner, more
sustainable solution: no extra files in the file system, works nicely
even if the user changes the screen resolution manually, ...

This patch adds two new functions to video/bitmap.c:
grub_video_bitmap_scale() and grub_video_bitmap_scale_keepaspect(). They
are called from term/gfxterm.c after reading in the bitmap in
grub_gfxterm_background_image_cmd(). At the moment, the scaling
algorithm used is very simple, no interpolation is used. But this should
be a good starting point to expand into smooth scaling later.

Additionally, this patch adds the ability to place the bitmap at any
position of the screen, not only in the top/left corner. This is done by
extending redraw_screen_rect() to also clear the areas to the left and
top of the image.

These changes can be controlled at by editing term/gfxterm.c: the three
preprocessor variables BITMAP_CENTERED, BITMAP_SCALED and
BITMAP_KEEPASPECTRATIO default to 1, but setting them to 0 restores the
old behavior.

This patch fixes one minor bug in grub_gfxterm_background_image_cmd():
the stored height of the bitmap was its width. This caused the screen to
not be cleared correctly in some cases.

TODO:
* Use a better scaling algorithm (linear or bi-linear interpolation).
* Change the scaling algorithm to work in-place. At the moment, a new
memory location is acquired, and the old one is freed after copying
(change malloc -> realloc).

Best regards,
Olaf Mandel
--=20
Olaf Mandel   <olaf@mandel.name>   <http://www.olaf.mandel.name/>
PGP key:      1024D/33398848 2002-09-19
Fingerprint:  0E33 BEA6 1A71 9C5E 62BD  FC0E 99A7 D2C6 3339 8848

--------------090403030706080300000500
Content-Type: text/x-patch;
 name="centering+scaling.diff"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline;
 filename="centering+scaling.diff"

Index: video/bitmap.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- video/bitmap.c	(revision 1832)
+++ video/bitmap.c	(working copy)
@@ -245,6 +245,82 @@
   return bitmap->data;
 }
=20
+grub_err_t
+grub_video_bitmap_scale (struct grub_video_bitmap **out,
+                         struct grub_video_bitmap *in,
+                         unsigned int width, unsigned int height)
+{
+  grub_err_t res;
+  unsigned int x, y;
+  unsigned int w, h;
+
+  if (!in)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid argument.");
+  w =3D in->mode_info.width;
+  h =3D in->mode_info.height;
+
+  res =3D grub_video_bitmap_create (out, width, height,
+                                  in->mode_info.blit_format);
+  if (res !=3D GRUB_ERR_NONE)
+    return res;
+
+  /* This is a very simple scaling, just copying the pixel value of the
+   * pixel to the top / left of the correct position.  */
+  for (y =3D 0; y < height; ++y)
+  {
+    unsigned int offsy =3D y * (*out)->mode_info.pitch;
+    unsigned int oldy;
+    unsigned int oldoffsy;
+
+    oldy =3D y * h / height;
+    oldoffsy =3D oldy * in->mode_info.pitch;
+
+    for (x =3D 0; x < width; ++x)
+    {
+      unsigned int offsx =3D x * in->mode_info.bytes_per_pixel;
+      unsigned int oldx;
+      unsigned int oldoffsx;
+
+      oldx =3D x * w / width;
+      oldoffsx =3D oldx * in->mode_info.bytes_per_pixel;
+
+      grub_memcpy ((char *)(*out)->data + offsy + offsx,
+                   (char *)in->data + oldoffsy + oldoffsx,
+                   in->mode_info.bytes_per_pixel);
+    }
+  }
+
+  return GRUB_ERR_NONE;
+}
+
+grub_err_t
+grub_video_bitmap_scale_keepaspect (struct grub_video_bitmap **out,
+                                    struct grub_video_bitmap *in,
+                                    unsigned int maxwidth,
+                                    unsigned int maxheight)
+{
+  unsigned int w;
+  unsigned int h;
+  unsigned int width =3D maxwidth;
+  unsigned int height =3D maxheight;
+
+  if (!in)
+    return grub_error (GRUB_ERR_BAD_ARGUMENT, "Invalid argument.");
+  w =3D in->mode_info.width;
+  h =3D in->mode_info.height;
+
+  /* Is the new region wider than the old bitmap? Use products instead o=
f
+   * fractions.  */
+  if ( w * maxheight < maxwidth * h)
+    width =3D w * maxheight / h;
+
+  /* Is the new region higher than the old bitmap?  */
+  if ( w * maxheight > maxwidth * h)
+    height =3D h * maxwidth / w;
+
+  return grub_video_bitmap_scale (out, in, width, height);
+}
+
 /* Initialize bitmap module.  */
 GRUB_MOD_INIT(video_bitmap)
 {
Index: include/grub/bitmap.h
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- include/grub/bitmap.h	(revision 1832)
+++ include/grub/bitmap.h	(working copy)
@@ -67,4 +67,12 @@
=20
 void *grub_video_bitmap_get_data (struct grub_video_bitmap *bitmap);
=20
+grub_err_t grub_video_bitmap_scale (struct grub_video_bitmap **out,
+                                    struct grub_video_bitmap *in,
+                                    unsigned int width, unsigned int hei=
ght);
+
+grub_err_t grub_video_bitmap_scale_keepaspect (struct grub_video_bitmap =
**out,
+                                               struct grub_video_bitmap =
*in,
+                                               unsigned int maxwidth,
+                                               unsigned int maxheight);
 #endif /* ! GRUB_BITMAP_HEADER */
Index: ChangeLog
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- ChangeLog	(revision 1832)
+++ ChangeLog	(working copy)
@@ -1,3 +1,13 @@
+2008-08-28  Olaf Mandel  <olaf@mandel.name>
+
+	* term/gfxterm.c: Correctly store height of background image, add
+	support for centering images on viewport (opposed to having them in
+	the upper-left corner). Use new scaling feature below.
+
+	* video/bitmap.c: Add ability to scale pictures to arbitrary
+	dimensions (very simple scaling at the moment, linear or bilinear
+	scaling would be better).
+
 2008-08-28  Robert Millan  <rmh@aybabtu.com>
=20
 	* util/biosdisk.c (find_grub_drive): Declare missing `i' variable.
Index: term/gfxterm.c
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
--- term/gfxterm.c	(revision 1832)
+++ term/gfxterm.c	(working copy)
@@ -43,6 +43,10 @@
 #define DEFAULT_NORMAL_COLOR    0x07
 #define DEFAULT_HIGHLIGHT_COLOR 0x70
=20
+#define BITMAP_CENTERED         1
+#define BITMAP_SCALED           1
+#define BITMAP_KEEPASPECTRATIO  1
+
 struct grub_dirty_region
 {
   int top_left_x;
@@ -112,6 +116,8 @@
=20
 static struct grub_video_render_target *text_layer;
=20
+static int bitmap_x;
+static int bitmap_y;
 static unsigned int bitmap_width;
 static unsigned int bitmap_height;
 static struct grub_video_bitmap *bitmap;
@@ -513,43 +519,95 @@
     {
       /* Render bitmap as background.  */
       grub_video_blit_bitmap (bitmap, GRUB_VIDEO_BLIT_REPLACE, x, y,=20
-                              x, y,=20
+                              x - bitmap_x, y - bitmap_y,
                               width, height);
      =20
       /* If bitmap is smaller than requested blit area, use background=20
          color.  */
       color =3D virtual_screen.bg_color;
=20
+      /* Fill top side of the bitmap (including corners) if needed.  */
+      if ((int)y < bitmap_y)
+        {
+          int h =3D height;
+         =20
+          if (y + h > bitmap_y)
+            {
+              h =3D bitmap_y - y;
+            }
+         =20
+          /* Render background layer.  */
+          grub_video_fill_rect (color, x, y, width, h);       =20
+        }
+
+      /* Fill left side of the bitmap if needed.  */
+      if ((x < bitmap_x) && (y < bitmap_y + bitmap_height)
+          && (y + height > bitmap_y))
+        {
+          int w =3D width;
+          int h =3D height;
+          unsigned int ty =3D y;
+
+          if (x + w > bitmap_x)
+            {
+              w =3D bitmap_x - x;
+            }
+
+          if (ty < bitmap_y)
+            {
+              h -=3D bitmap_y - ty;
+              ty =3D bitmap_y;
+            }
+         =20
+          if (ty + h > bitmap_y + bitmap_height)
+            {
+              h =3D bitmap_y + bitmap_height - ty;
+            }
+         =20
+          /* Render background layer.  */
+          grub_video_fill_rect (color, x, ty, w, h);       =20
+        }
+=20
       /* Fill right side of the bitmap if needed.  */
-      if ((x + width >=3D bitmap_width) && (y < bitmap_height))
+      if ((x + width > bitmap_x + bitmap_width)
+          && (y < bitmap_y + bitmap_height) && (y + height > bitmap_y))
         {
-          int w =3D (x + width) - bitmap_width;
+          int w =3D width;
           int h =3D height;
           unsigned int tx =3D x;
+          unsigned int ty =3D y;
=20
-          if (y + height >=3D bitmap_height)
+          if (tx < bitmap_x + bitmap_width)
             {
-              h =3D bitmap_height - y;
+              w -=3D bitmap_x + bitmap_width - tx;
+              tx =3D bitmap_x + bitmap_width;
             }
          =20
-          if (bitmap_width > tx)
+          if (ty < bitmap_y)
             {
-              tx =3D bitmap_width;
+              h -=3D bitmap_y - ty;
+              ty =3D bitmap_y;
             }
          =20
+          if (ty + h > bitmap_y + bitmap_height)
+            {
+              h =3D bitmap_y + bitmap_height - ty;
+            }
+
           /* Render background layer.  */
-          grub_video_fill_rect (color, tx, y, w, h);       =20
+          grub_video_fill_rect (color, tx, ty, w, h);       =20
         }
      =20
-      /* Fill bottom side of the bitmap if needed.  */
-      if (y + height >=3D bitmap_height)
+      /* Fill bottom side of the bitmap (including corners) if needed.  =
*/
+      if (y + height > bitmap_y + bitmap_height)
         {
-          int h =3D (y + height) - bitmap_height;
+          int h =3D height;
           unsigned int ty =3D y;
          =20
-          if (bitmap_height > ty)
+          if (ty < bitmap_y + bitmap_height)
             {
-              ty =3D bitmap_height;
+              h -=3D bitmap_y + bitmap_height - ty;
+              ty =3D bitmap_y + bitmap_height;
             }
          =20
           /* Render background layer.  */
@@ -1041,10 +1099,36 @@
     /* If bitmap was loaded correctly, display it.  */
     if (bitmap)
       {
+        /* Scale the bitmap if desired. There is the option of preservin=
g
+         * the aspect ratio of the bitmap.  */
+#if BITMAP_SCALED
+        struct grub_video_bitmap *scaled_bitmap =3D 0;
+#  if BITMAP_KEEPASPECTRATIO
+        grub_video_bitmap_scale_keepaspect (&scaled_bitmap, bitmap,
+                                            mode_info.width, mode_info.h=
eight);
+#  else
+        grub_video_bitmap_scale (&scaled_bitmap, bitmap,
+                                 mode_info.width, mode_info.height);
+#  endif
+        if (grub_errno !=3D GRUB_ERR_NONE)
+          return grub_errno;
+        grub_video_bitmap_destroy (bitmap);
+        bitmap =3D scaled_bitmap;
+#endif
+
         /* Determine bitmap dimensions.  */
         bitmap_width =3D grub_video_bitmap_get_width (bitmap);
-        bitmap_height =3D grub_video_bitmap_get_width (bitmap);
+        bitmap_height =3D grub_video_bitmap_get_height (bitmap);
        =20
+        /* Either center bitmap or put it in upper left corner.  */
+#if BITMAP_CENTERED
+        bitmap_x =3D ((int)mode_info.width-(int)bitmap_width)/2;
+        bitmap_y =3D ((int)mode_info.height-(int)bitmap_height)/2;
+#else
+        bitmap_x =3D 0;
+        bitmap_y =3D 0;
+#endif
+
         /* Mark whole screen as dirty.  */
         dirty_region_reset ();
         dirty_region_add (0, 0, mode_info.width, mode_info.height);

--------------090403030706080300000500--

--------------enig55E9F31FCE63F6B07F8DB3F6
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1.4.9 (GNU/Linux)

iEYEARECAAYFAki3VQQACgkQmafSxjM5iEgVUwCg/dCdx8wght+RGp0o3XFzJmJ9
hVwAoPUR+28w/ttmVryGXomROrHwbT1g
=TC5Y
-----END PGP SIGNATURE-----

--------------enig55E9F31FCE63F6B07F8DB3F6--


