Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V0B13-0008KA-1W
	for mharc-grub-devel@gnu.org; Fri, 19 Jul 2013 09:46:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56537)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1V0B0w-0008HZ-KR
	for grub-devel@gnu.org; Fri, 19 Jul 2013 09:46:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1V0B0t-0000mB-En
	for grub-devel@gnu.org; Fri, 19 Jul 2013 09:46:30 -0400
Received: from collab.rosalab.ru ([195.19.76.181]:57798)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1V0AwJ-0007Co-27
	for grub-devel@gnu.org; Fri, 19 Jul 2013 09:41:43 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 7D4C778E8002
	for <grub-devel@gnu.org>; Fri, 19 Jul 2013 17:41:39 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id c5cyxAZ2pUF8 for <grub-devel@gnu.org>;
	Fri, 19 Jul 2013 17:41:38 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [217.199.216.178])
	by collab.rosalab.ru (Postfix) with ESMTPSA id D4BEE29C1AA
	for <grub-devel@gnu.org>; Fri, 19 Jul 2013 17:41:38 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: [PATCH] [8/11] grub-core/gfxmenu/gui_list.c - new option:
	scrollbar_slice
Date: Fri, 19 Jul 2013 17:41:38 +0400
Message-ID: <2002440.cKTnSvmPFE@icedphoenix>
User-Agent: KMail/4.10.4 (Linux/3.8.0-26-generic; KDE/4.10.4; x86_64; ; )
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPart1494207.mzNOUci2OE"
Content-Transfer-Encoding: 7Bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 195.19.76.181
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 19 Jul 2013 13:46:33 -0000

This is a multi-part message in MIME format.

--nextPart1494207.mzNOUci2OE
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

scrollbar_slice = "east" \ "center" \ "west"

Typically, the scrollbar is drawn in the east slice.

Now we can decide where we would like it to be drawn.

"east", default value, works the same way as it was before.

"west" scrollbar is drawn to the left from the entry list, in the west slice.

"center" scrollbar is drawn in the center slice of the boot menu. That way we 
don't need to make special east slice of the menu decoration box 
(menu_pixmap_style). moreover, we no longer need to use menu_pixmap_style if 
we would like to see the scrollbar in the theme we are making. If there is no 
need to draw the scrollbar then item's width is maximal. If we need to draw 
the scrollbar then item's width will be decreased so the scrollbar will be 
drawn on the free space.

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru
--nextPart1494207.mzNOUci2OE
Content-Disposition: attachment; filename="grub-list-scrollbar-slice.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8"; name="grub-list-scrollbar-slice.patch"

diff -Naur grub-new7/grub-core/gfxmenu/gui_list.c grub-new8/grub-core/gfxmenu/gui_list.c
--- grub-new7/grub-core/gfxmenu/gui_list.c	2013-07-18 17:50:44.251123544 +0400
+++ grub-new8/grub-core/gfxmenu/gui_list.c	2013-07-19 16:34:43.385698385 +0400
@@ -25,6 +25,12 @@
 #include <grub/gfxwidgets.h>
 #include <grub/color.h>
 
+enum scrollbar_slices {
+  SCROLLBAR_SLICE_WEST,
+  SCROLLBAR_SLICE_CENTER,
+  SCROLLBAR_SLICE_EAST
+};
+
 struct grub_gui_list_impl
 {
   struct grub_gui_list list;
@@ -59,6 +65,7 @@
   int scrollbar_thumb_top_offset;
   int scrollbar_thumb_bottom_offset;
   int scrollbar_width;
+  int scrollbar_slice;
 
   int first_shown_index;
 
@@ -136,6 +143,9 @@
   return (self->menu_box != 0 && self->selected_item_box != 0);
 }
 
+static void
+list_get_minimal_size (void *vself, unsigned *width, unsigned *height);
+
 static int
 check_scrollbar (list_impl_t self)
 {
@@ -196,6 +206,18 @@
               self->scrollbar_thumb_top_offset = 0;
               self->scrollbar_thumb_bottom_offset = 0;
             }
+
+          /* Checks for scrollbar_slice option.  */
+          if (self->scrollbar_slice == SCROLLBAR_SLICE_CENTER)
+            {
+              unsigned min_menu_width, min_menu_height;
+              list_get_minimal_size (self, &min_menu_width, &min_menu_height);
+              if ((int) min_menu_width + self->scrollbar_width > (int) self->bounds.width)
+                {
+                  self->draw_scrollbar = 0;
+                  return 0;
+                }
+            }
         }
     }
 
@@ -331,7 +353,7 @@
 			   oviewport.width - 2 * boxpad,
 			   oviewport.height - 2 * boxpad);
 
-  int cwidth = oviewport.width - 2 * boxpad - 2;
+  int cwidth = oviewport.width - 2 * boxpad;
   if (selbox->get_border_width)
     cwidth -= selbox->get_border_width (selbox);
   selbox->set_content_size (selbox, cwidth, item_height);
@@ -433,11 +455,12 @@
     int box_top_pad = box->get_top_pad (box);
     int box_right_pad = box->get_right_pad (box);
     int box_bottom_pad = box->get_bottom_pad (box);
-    grub_video_rect_t vpsave2, content_rect;
+    grub_video_rect_t vpsave2, content_rect, scrollbar_rect;
     int num_shown_items = get_num_shown_items (self);
     int drawing_scrollbar = (self->draw_scrollbar
 			     && (num_shown_items < self->view->menu->size)
 			     && check_scrollbar (self));
+    int scrollbar_width = self->scrollbar_width;
 
     content_rect.x = box_left_pad;
     content_rect.y = box_top_pad;
@@ -446,6 +469,36 @@
 
     box->set_content_size (box, content_rect.width, content_rect.height);
 
+    scrollbar_rect.width = scrollbar_width;
+    scrollbar_rect.y = content_rect.y;
+    scrollbar_rect.height = content_rect.height;
+    switch (self->scrollbar_slice)
+      {
+        case SCROLLBAR_SLICE_WEST:
+          content_rect.x += 2;
+          content_rect.width -= 2;
+          scrollbar_rect.x = box_left_pad - scrollbar_width;
+          if (scrollbar_width > box_left_pad)
+            {
+              scrollbar_rect.x = 0;
+              scrollbar_rect.width = box_left_pad;
+            }
+          break;
+        case SCROLLBAR_SLICE_CENTER:
+          content_rect.width -= 2;
+          if (drawing_scrollbar)
+            content_rect.width -= scrollbar_width;
+          scrollbar_rect.x = self->bounds.width - box_right_pad
+                             - scrollbar_width;
+          break;
+        case SCROLLBAR_SLICE_EAST:
+          content_rect.width -= 2;
+          scrollbar_rect.x = self->bounds.width - box_right_pad;
+          if (scrollbar_width > box_right_pad)
+            scrollbar_rect.width = box_right_pad;
+          break;
+      }
+
     box->draw (box, 0, 0);
 
     grub_gui_set_viewport (&content_rect, &vpsave2);
@@ -454,16 +507,12 @@
 
     if (drawing_scrollbar)
       {
-        /* Draw the scrollbar in the east slice. */
-        content_rect.x = self->bounds.width - box_right_pad;
-        content_rect.width = box_right_pad;
-
-        grub_gui_set_viewport (&content_rect, &vpsave2);
+        grub_gui_set_viewport (&scrollbar_rect, &vpsave2);
         draw_scrollbar (self,
                         self->first_shown_index, num_shown_items,
                         0, self->view->menu->size,
-                        self->scrollbar_width,
-                        content_rect.height);
+                        scrollbar_width,
+                        scrollbar_rect.height);
         grub_gui_restore_viewport (&vpsave2);
       }
   }
@@ -657,6 +706,15 @@
     {
       self->scrollbar_width = grub_strtoul (value, 0, 10);
     }
+  else if (grub_strcmp (name, "scrollbar_slice") == 0)
+    {
+      if (grub_strcmp (value, "west") == 0)
+        self->scrollbar_slice = SCROLLBAR_SLICE_WEST;
+      else if (grub_strcmp (value, "center") == 0)
+        self->scrollbar_slice = SCROLLBAR_SLICE_CENTER;
+      else if (grub_strcmp (value, "east") == 0)
+        self->scrollbar_slice = SCROLLBAR_SLICE_EAST;
+    }
   else if (grub_strcmp (name, "scrollbar") == 0)
     {
       self->draw_scrollbar = grub_strcmp (value, "false") != 0;
@@ -764,6 +822,7 @@
   self->scrollbar_thumb_top_offset = 0;
   self->scrollbar_thumb_bottom_offset = 0;
   self->scrollbar_width = 16;
+  self->scrollbar_slice = SCROLLBAR_SLICE_EAST;
 
   self->first_shown_index = 0;
 

--nextPart1494207.mzNOUci2OE
Content-Disposition: attachment; filename="west.png"
Content-Transfer-Encoding: base64
Content-Type: image/png; name="west.png"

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

--nextPart1494207.mzNOUci2OE
Content-Disposition: attachment; filename="center.png"
Content-Transfer-Encoding: base64
Content-Type: image/png; name="center.png"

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
4oJLXja09gGAzswAACqSfyf2btcJd2+19frl3u66P+prws9vGGSXu2dAbe//51/bXjRY7zb4b203
b1lrnW79L7pGvJfyvRvkCQC1rv0b9vtVvv2qlA3jFuspCrWIrvfwAACqZgYAUIlOd8W/4JKXDXw2
MW8gNT533d878OrxjGena+47hRllBv/9WRjgNi/Nv9yhfX258r0adFZJt/4N+/1azCn3raFGkcUY
kM+9tllcsOmFLjUAgEVmBgBQiWHfFT+v/blttF873e355aNR7kx14371dg19reFfkz+oGuQJAOVe
n2G/X4uj8RKFsq/NsH5+sobXxOAfAEbDDABgKFofJVb1WfrmwUP+tOz5bXdat5jKnlmd36/8GQ/F
14h3ewoB5S3G+zVsvQ7+h2nhuv+l0R8ASNWy2Yjw5ctXNV9ZztdibGOQr2EqmgWweHfpX6xrmpun
Wrf3orcz1r3OqGgeVC2Ns8/jbNjv17D1OvjvZRZNrxpv+mfwT2qq/pvd69/uUR8XLdVjKV++Uv5y
CQAwNK2zACKKQ4G8G5UNMp1/fnr2wjTt4Wm8Br9xv7vd/K7swKvbNentZ6Krvda+Uz87va69lm8s
N8rwYrHer2HqZfDf7eaGVXxuFgb/pv0DwKi5BAAYqsbH+EXkhwKtWqf3dx4Qdg4MOj0Cr6op8p0u
LWgdMHU/K98+8BrkkYr77o/Qw362bq+xTuf+598csHF9b+Wby43KYr9fVWu6GWSHECL//c3/PBbf
dLLzsgs3ndc07b9sfwCA4TIDABiqTrMA8m6clnemvtMN1jrf8b7zQLPaO9Hn9z1vu0U3iiu/v+Wn
T5e9FCDv8Yp5r01+ueLBbft+LP5guF+L/X5Vq9by7+43M8x7f7vPmslrr9Oy3voDAAxP7e+Hfxkw
JOPvc5Y9q+Jt/HpqqtL2nrJpU9uy6enp0vWzEmd2s4aD/MZyWcvBf6c2WssV1enWnzL9LdKpL2Xa
y6ubV6+XbXTan06veZV9yit3/iUvj4iICzedW/r9zdvOMN6/Xusu5vvVT//yFH1WyvSrqEwv25mv
329/YBxt3ry5bdnTzjhjKNt6yqZNMT09HaefdVbu+o9edlls3rw5nrN161C2PzS1Wjzm8subl2VZ
fGDDhtH0ByZMFi4BAAY0yGPXyh749zJA6FZ20MHGIPUXc3+r3lY/+z2MOovx+vdavqqfzyoGwv22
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

--nextPart1494207.mzNOUci2OE
Content-Disposition: attachment; filename="center2.png"
Content-Transfer-Encoding: base64
Content-Type: image/png; name="center2.png"

iVBORw0KGgoAAAANSUhEUgAABAAAAAMqCAYAAAAcjTNdAAAABHNCSVQICAgIfAhkiAAAAAlwSFlz
AAAOxAAADsQBlSsOGwAAIABJREFUeJzs3XmcJGV9P/Bv7/aeHLtcioIKoohKFAXFKyIo3nc03gxo
1CQmnlHAa5ckiGg8o6LxYvGKMd75xcQDRY0X4g888vO+LwQElGXPmfr9MTszfVRVV3dXT8/08377
Gtmtep6nnupj9nk+9VR346c/+kEWwPLWaMz+Z7DKef8ZuH7H1mp1SzaVt9O7fv7uagfpKlvSdqNy
xztKlpTLLdJVPr+BRu7m4hNoVOtU2+6CHvaoU7Vso3tTaZ3uEoPUqVy3QhtDtTtA20tOVn140fdA
pGLbraWyzjo92sjd21Kn0fL8zLXdXSer9JrP5mpWOq2OY/Wss1Ag75Szrp3l5XMPmhXtKWigq3zv
crN/LTnZrP0vVbveo9WCOi0bW9+nbU9j4YNStrG8RPUnvUe1/of+3a8TGL/Gcv93cgyyiGiOuxNA
DeYGnwMFAXMjlsbC3/oKA9rrz1VqHSIUt5NTKsv/a347JfULDtw6MJt/tArqdJXNGrnlZku1TAxK
2uwqWVJu4U8tU+2u8p2DsT3PY8fmRknZ7vJZS52cznXNVbLeocB8nc6Ozf2ns/2caURZMJAzKJ3f
UjBAaJQMZHvVrdJGYbtVBywV217s4U/tw/8BJhS9J2zdJTofp6zoechafz90NrLwe7LtCI1ofRsU
HrW/if5Cwbom+3ll53vYmKvT8i5utJdd0P47rv1XY+kv1JbyHb+H8w7VyPnd2n0Ke3aWlMz5vVnS
akGdwo0Le9p+D7Y8RhXqVzpso6vBUnO/Shee4/7qtx86J/AAlp1GRDTleDBB6ggCcgctfdTvCAIG
On7rXyu31TtMiI4S3VeeyibuHWVLwoDSNtvKzw5CF/5atIqgbaq9MFzNbbd7YyNyJgM9AoHuOnmz
m4JBe5XyXfXyg4HuYxT8q5UTDizU6/EvXdmAto+rxJWvRNR8Ba2otWGvjHRdMR+z2vpTeLW+Z8Wc
8KukbE7B6q+m9r/m1+vdeE6MVrFOtbKzmwt3VGs5t3pWvDsnrKywK/dAPQ5dVqq4WrVGe7fTu9Hy
dsofjOr9WGK/B4DhWQEAk6iWICAi2zMh7W8e0Trw3XO1bJAVBa01OrKF3m31DhPy5/nFE/fuY3eO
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
P2J7/ak3hv8H5371XppUVLIAAAAASUVORK5CYII=

--nextPart1494207.mzNOUci2OE
Content-Disposition: attachment; filename="east.png"
Content-Transfer-Encoding: base64
Content-Type: image/png; name="east.png"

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
rxMAAAAASUVORK5CYII=

--nextPart1494207.mzNOUci2OE--


