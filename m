Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UIj7v-0002Co-D0
	for mharc-grub-devel@gnu.org; Thu, 21 Mar 2013 13:18:07 -0400
Received: from eggs.gnu.org ([208.118.235.92]:38471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UIj7l-0001zo-UF
	for grub-devel@gnu.org; Thu, 21 Mar 2013 13:18:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UIj7j-0000gw-Vh
	for grub-devel@gnu.org; Thu, 21 Mar 2013 13:17:57 -0400
Received: from collab.rosalab.ru ([217.199.216.181]:44459)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UIj7i-0000gi-Ry
	for grub-devel@gnu.org; Thu, 21 Mar 2013 13:17:55 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 20A9929C356
	for <grub-devel@gnu.org>; Thu, 21 Mar 2013 21:17:53 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id hFNYvjEzpT5m for <grub-devel@gnu.org>;
	Thu, 21 Mar 2013 21:17:52 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [10.168.1.56])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 1FF9329C256
	for <grub-devel@gnu.org>; Thu, 21 Mar 2013 21:17:52 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: [PATCH] multistring support in gui_label
Date: Thu, 21 Mar 2013 21:17:51 +0400
Message-ID: <4838766.9HCQWO6nyy@icedphoenix>
User-Agent: KMail/4.9.5 (Linux/3.5.0-26-generic; KDE/4.9.5; x86_64; ; )
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPart1409809.yxBi7yOH9X"
Content-Transfer-Encoding: 7Bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 217.199.216.181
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
X-List-Received-Date: Thu, 21 Mar 2013 17:18:03 -0000

This is a multi-part message in MIME format.

--nextPart1409809.yxBi7yOH9X
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"

This time I've managed not to break backward compatibility.

New option in label - "multistring"

It is "false" by default.

when it is set to "true" (not "false") text is beeing output on multiple 
lines.

see screenshots included

let me know if I've made smth wrong.

Thanks. :)
_______________
theme.txt:

+ label {
        left = 100
        top = 20
        height = 100
        width = 600
        color = "cyan"
        align = "right"
        text = "@KEYMAP_LONG@"
       multistring = "true"
}
+ label {
        left = 100
        top = 120
        height = 300
        width = 60
        color = "cyan"
        align = "right"
        text = "@KEYMAP_LONG@"
       multistring = "true"
}
+ label {
        left = 20
        top = 50
        height = 600
        width = 1
        color = "cyan"
        align = "right"
        text = "@KEYMAP_LONG@"
       multistring = "true"
}


-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru
--nextPart1409809.yxBi7yOH9X
Content-Disposition: attachment; filename="grub-2.00-label-multistring.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8"; name="grub-2.00-label-multistring.patch"

diff -Naur grub-2.00/grub-core/gfxmenu/gui_label.c grub-new/grub-core/gfxmenu/gui_label.c
--- grub-2.00/grub-core/gfxmenu/gui_label.c	2012-03-03 16:00:50.000000000 +0400
+++ grub-new/grub-core/gfxmenu/gui_label.c	2013-03-21 20:36:26.574105575 +0400
@@ -21,6 +21,7 @@
 #include <grub/misc.h>
 #include <grub/gui.h>
 #include <grub/font.h>
+#include <grub/charset.h>
 #include <grub/gui_string_util.h>
 #include <grub/i18n.h>
 
@@ -51,11 +52,22 @@
   grub_font_t font;
   grub_video_rgba_color_t color;
   int value;
+  int multistring;
   enum align_mode align;
 };
 
 typedef struct grub_gui_label *grub_gui_label_t;
 
+static int
+is_whitespace (char c)
+{
+  return (c == ' '
+          || c == '\t'
+          || c == '\r'
+          || c == '\n'
+          || c == '\f');
+}
+
 static void
 label_destroy (void *vself)
 {
@@ -79,17 +91,81 @@
   return grub_strcmp (type, "component") == 0;
 }
 
-static void
-label_paint (void *vself, const grub_video_rect_t *region)
+static int
+label_end_of_word (char *buf, int len, int pos)
 {
-  grub_gui_label_t self = vself;
+  while ((pos < len) && (!is_whitespace (buf[pos])))
+    {
+      pos++;
+    }
+  return pos;
+}
 
-  if (! self->visible)
-    return;
+static int
+label_string_width (char *buf, grub_font_t font, int beg, int end)
+{
+  char *tmpstr = grub_new_substring (buf, beg, end);
+  int result = grub_font_get_string_width (font, tmpstr);
+  grub_free (tmpstr);
+  return result;
+}
 
-  if (!grub_video_have_common_points (region, &self->bounds))
-    return;
+static int
+label_get_max_symbols(char *buf, grub_font_t font, int max_width,
+                      int start, int end, int *result_width, int isvertical)
+{
+  grub_uint32_t *ptr;
+  grub_ssize_t logical_len;
+  grub_uint32_t *logical;
+  struct grub_unicode_glyph glyph;
+
+  char *tmpstr = grub_new_substring (buf, start, end);
+  logical_len = grub_utf8_to_ucs4_alloc (tmpstr, &logical, 0);
+  grub_free (tmpstr);
+  if (logical_len < 0)
+    return end;
+  ptr = logical;
+
+  if (isvertical)
+    {
+      ptr += grub_unicode_aglomerate_comb (ptr,
+					   logical_len - (ptr - logical),
+					   &glyph);
+      *result_width += grub_font_get_constructed_device_width (font, &glyph);
+      grub_free (glyph.combining);
+
+      int result = start + grub_get_num_of_utf8_bytes (logical, 1);
+      grub_free (logical);
+      return result;
+    }
+
+  int cnt = 0;
+  int last_width;
+  int str_width = *result_width;
+  while ((str_width <= max_width) && (ptr < logical + logical_len))
+    {
+      cnt ++;
+      ptr += grub_unicode_aglomerate_comb (ptr,
+					   logical_len - (ptr - logical),
+					   &glyph);
+      last_width = str_width;
+      str_width += grub_font_get_constructed_device_width (font, &glyph);
+      grub_free (glyph.combining);
+    }
+  if (str_width > max_width)
+    {
+      cnt --;
+      str_width = last_width;
+    }
+  int result = start + grub_get_num_of_utf8_bytes (logical, cnt);
+  grub_free (logical);
+  *result_width = str_width;
+  return result;
+}
 
+static void
+label_paint (grub_gui_label_t self)
+{
   /* Calculate the starting x coordinate.  */
   int left_x;
   if (self->align == align_left)
@@ -100,19 +176,115 @@
   else if (self->align == align_right)
     left_x = (self->bounds.width
               - grub_font_get_string_width (self->font, self->text));
-  else
-    return;   /* Invalid alignment.  */
 
   if (left_x < 0 || left_x > (int) self->bounds.width)
     left_x = 0;
 
-  grub_video_rect_t vpsave;
-  grub_gui_set_viewport (&self->bounds, &vpsave);
   grub_font_draw_string (self->text,
                          self->font,
                          grub_video_map_rgba_color (self->color),
                          left_x,
                          grub_font_get_ascent (self->font));
+}
+
+static void
+label_paint_multistring (grub_gui_label_t self)
+{
+  int baseline = grub_font_get_ascent (self->font);
+  int text_height = grub_font_get_max_char_height (self->font);
+  int left_x = 0;
+  int l_width = self->bounds.width;
+  int l_lastend;
+  char *l_tmpstr;
+
+  char *buf = self->text;
+  int pos = 0;
+  int end = 0;
+  int len = grub_strlen(buf);
+  grub_font_t font = self->font;
+  int str_width = 0;
+  int word_width = 0;
+
+  int isvertical = (l_width == grub_font_get_max_char_width (self->font));
+
+  while (pos < len)
+  {
+    l_lastend = end;
+    if (is_whitespace (buf[end]))
+      {
+        end ++;
+      } else {
+        end = label_end_of_word (buf, len, end); // non-empty string
+        if (!isvertical && is_whitespace (buf[pos]))
+          {
+            pos = l_lastend; // remove whitespaces from the start of a string
+            str_width = 0;
+          }
+      }
+    word_width = label_string_width (buf, font, l_lastend, end);
+    if (isvertical || (str_width + word_width > l_width)) // can't add new word
+      {
+        if (isvertical || (word_width > l_width)) // word is too big
+          { // print as many symbols
+            end = label_get_max_symbols (buf, font, l_width, l_lastend, end,
+                                         &str_width, isvertical);
+          } else { // newline
+            end = l_lastend;
+          }
+      } else { // new word can be printed in the same line
+        str_width += word_width;
+        if (end < len) // if there are any other word
+          continue;
+      }
+    /* Remove whitespaces from the end of a string */
+    l_lastend = end;
+    if (!isvertical)
+      {
+        while ((end - pos > 1) && is_whitespace (buf[end - 1]))
+          end --;
+        str_width -= label_string_width(buf, font, end, l_lastend);
+      }
+    /* Calculate the starting x coordinate.  */
+    if (self->align == align_center)
+      left_x = (l_width - str_width) / 2;
+    else if (self->align == align_right)
+      left_x = (l_width - str_width);
+    l_tmpstr = grub_new_substring (buf, pos, end);
+    grub_font_draw_string (l_tmpstr,
+                           font,
+                           grub_video_map_rgba_color (self->color),
+                           left_x,
+                           baseline);
+    grub_free (l_tmpstr);
+    baseline += text_height;
+    str_width = 0;
+    /* Return saved state of "end" */
+    end = l_lastend;
+    pos = l_lastend;
+  }
+}
+
+static void
+label_paint_dispatcher (void *vself, const grub_video_rect_t *region)
+{
+  grub_gui_label_t self = vself;
+  if (! self->visible)
+    return;
+
+  if (!grub_video_have_common_points (region, &self->bounds))
+    return;
+
+  if ((!self->align == align_left) &&
+      (!self->align == align_center) &&
+      (!self->align == align_right))
+    return;    /* Invalid alignment */
+
+  grub_video_rect_t vpsave;
+  grub_gui_set_viewport (&self->bounds, &vpsave);
+  if (self->multistring)
+    label_paint_multistring(self);
+  else
+    label_paint(self);
   grub_gui_restore_viewport (&vpsave);
 }
 
@@ -148,9 +320,15 @@
 label_get_minimal_size (void *vself, unsigned *width, unsigned *height)
 {
   grub_gui_label_t self = vself;
-  *width = grub_font_get_string_width (self->font, self->text);
-  *height = (grub_font_get_ascent (self->font)
-             + grub_font_get_descent (self->font));
+  if (self->multistring)
+    {
+      *width = grub_font_get_max_char_width (self->font);
+      *height = grub_font_get_max_char_height (self->font);
+    } else {
+      *width = grub_font_get_string_width (self->font, self->text);
+      *height = (grub_font_get_ascent (self->font)
+                 + grub_font_get_descent (self->font));
+    }
 }
 
 static void
@@ -231,6 +409,10 @@
 	grub_gfxmenu_timeout_register ((grub_gui_component_t) self,
 				       label_set_state);
     }
+  else if (grub_strcmp (name, "multistring") == 0)
+    {
+      self->multistring = grub_strcmp (value, "false") != 0;
+    }
   return GRUB_ERR_NONE;
 }
 
@@ -239,7 +421,7 @@
   .destroy = label_destroy,
   .get_id = label_get_id,
   .is_instance = label_is_instance,
-  .paint = label_paint,
+  .paint = label_paint_dispatcher,
   .set_parent = label_set_parent,
   .get_parent = label_get_parent,
   .set_bounds = label_set_bounds,
@@ -264,5 +446,6 @@
   label->color.blue = 0;
   label->color.alpha = 255;
   label->align = align_left;
+  label->multistring = 0;
   return (grub_gui_component_t) label;
 }

--nextPart1409809.yxBi7yOH9X
Content-Disposition: attachment; filename="after-label.png"
Content-Transfer-Encoding: base64
Content-Type: image/png; name="after-label.png"

iVBORw0KGgoAAAANSUhEUgAABAAAAAMACAYAAAC6uhUNAAAABmJLR0QA/wD/AP+gvaeTAAAACXBI
WXMAAA7EAAAOxAGVKw4bAAAAB3RJTUUH3QMVEQswmtpYDAAAIABJREFUeNrt3WvMbN1BF/C1ZiYp
bwsVYuIHjYboB8JVMKU0QBWUa7VEBaFaA0kT0NogUQwQuaM1hVgTIKWAsQkEqC03I1C5KoglBYnc
IX5QNEY0RqMUaCGcvZcf3mc/75p19t6z57L2ntnz+yUn55lZz77Mmnmec9Z/3WKKMQUAAABgtVII
YReS9j8AAACs3UYVAAAAgAAAAAAAEAAAAAAAAgAAAABAAAAAAAAIAAAAAIAL2dkEEAAAANYtBSMA
AAAA4C4IAAAAAEAAAAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAADApeyeqAMAAABYtRSMAAAAAIC7
IAAAAAAAAQAAAAAgAAAAAAAEACzveW2792etr/GWr1fr/k8979Bx1/T5qfWZvsT5jjnH2M9nrZ/d
S38uruln89C1L/3ZvoWflSWlGC9SF+/RNGffw/Pa9qzznFsPNa596Ly1rnsLdbeG1w5Qy04VrP8/
YL+32ez9xzR/vJbXeMvXq3X/p5536Li563nM7263VRpal3iNU8/xvLbd+/nMX8vz2vbxNV775+Ka
fjYPXXuoTtf8s7KG38+XOEetn6dr/j0fUwrv3u3u9jPk5xBAAHC3YkqD/yCWDagyLDj0/DFlUxpE
x5yzbDD1XW/onKfc67nXO+W1n1I25T5rvL5TXvuh92DonPln+hL1eenP0tT/nP7eZvP4Wn5vs3kM
6FKMB1/jKcbu89DrO/XzvNTPytBxQ79brv1n5dRz9tVJ3+f+UNkxv+f7zlv2yMaUJjfK85EE5XH5
efOy/Pnu66HysXOOnbf2axgqK1/b89p28LhjXts579Op9Tn1nMde75knTxYPfQCuNgAwUHH92pHH
Kcbw7uw/b13ZM20b3pX94/m8tn38vqFjDpWNOeZ6XVn3/fmx7cRznnKv515vyrnL48bOOVR26D5P
fX2n3ueh/+ANvQdTz9ke8Vkqy9oLvLdl2TNtO/lzn1IK6bkHIcX4eGzXWHj3BUfsDL2vh+r6Xdvt
/r0u9LNyzvvwru2297lb+VkZ+uxO/f35zMNzeR2Mlb2raDxN+Z1c3kuKMTy/aUIbwuNnZ+g1jIkp
7Z3zPZrm2c9kjOEFT570loWHY8rvaR++b/C4kXs9dNzgz/mJr2GsbOi1Zb9cwu/sduEFT57s/xtd
vLZD1yuPH/o9fkp9TvgF2fvayusNvfZjfmcB3IsUjAC4C89kvTF9/9Hs62ns/uOWP849v2kG/9M6
Vjb2H4ix6/WNYsifO+U1DB039p/QQ9cbG20x9dz5cWPnHCo7dJ+nvr5D93morocMfV5OPefYcUM9
6+d8lmr01ueNqWeOCJKOeY9P/flb8mflnPfhlPf9mn5Wxl7fofrsysbqoCyLKe392zHld/KU+zzl
34ex67WbzV59Tn2fpnwG+17H2PWu7ff81J+HS/w+O7U+z/mddezPOwDPEgDcgTwlP+YfxaFejbxx
UoYKY2WnXu9Sr535PmenNHT7Pi+nvn+3/lnqfk7z+nl35bU7buVnZQ0/07fwGvpGVJz7mc4/z3mP
+Lnnnftnc63/rsSHnvNnsqkK/g0FEABwo/+oX/K47vluSO3Uslr3Ofc5uVxdH/q8XPqze22fpWeK
odNlI7+75hyLWd3Kz8oafqZv4TXUGNnSna8bmn6r9bnmf1fy38n+DQUQAHBHuvmg5XNdQ6V8Lm/Q
DJWder2pDanymHPPee71Trn/Y8455XrPnDiP/NjjTq3rsfuf+hks73XsuFPr7JhzHvuZ747NG1xT
6vKSowJu5Wfl1Pdh7PNyKz8r5/4uOOe9O/ez1H2+n58t2nZMz3KKsbdXuuyxnnruU3u6T73eMa9h
all53nKNgedniwQeO+KiO/7Ueqk9csBIBYAzf4/+brBGypod6sU5NF+z/Ee3fL5vXuVQ2ZR7Hbpe
ObdwaK7h2P2U5efMdbzk6z803/rU6536Xgwdd8z7MPWah+5xymdw6F6nlJ1an8dc79TP/KHzvUdK
4XcvODLg3Hn/c/ysnPo+HPN5udaflVPrs7t2+feUsqE6O/X11XjPp5Yf+v0y9ZhL/K6b4/f8Ke9f
t7je7zxsHZhiDO/5+79/VHBwSn3W+P0CwMDvTgEAwO3p5mf7Ty9wyQZ1vkjjOYs2AnC9AYBtAAFu
zG8fuS0fwJT/FJZTFX57uw3+nwiwrt/18V1GAAAA+I9hhalAAFxXAGARQIAb9IJsIbLfMUT3ovU6
pT6n1P/Uc831Oem713PLr/V1d43Z93ryJPz2nS4Qd8rr1+AHWD8BAMCN/udew79OvU7RNapeMLJS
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
AElFTkSuQmCC

--nextPart1409809.yxBi7yOH9X
Content-Disposition: attachment; filename="before-label.png"
Content-Transfer-Encoding: base64
Content-Type: image/png; name="before-label.png"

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
YznzccY+nITabmq7ju23W4P2pT49fZvX9Bz9cr9XX7Zt0nmaK/cR5z2mzpbOQUp7ydU+c4/lc1P6
l9rg2nlYqpcjZsPkulaF/ubN/v5WVaLik1lLbtfeS7aWZM69Ty41eQrtb9oBl967Ejqe6fI973XM
Wf6191un7i/1XCytt+U8xO5z7Rhj2uDSscYsS63PLftLbfNr2/u3vq/+lnFmwN73/T+ir6Sehy3t
5ax9JbU+h31P/x+zbKnOUst3xDmPXb42vsSuk2Ose8Q4n3L+hld2/vr69VZ9XVf//o9/bHo4SanP
I8aXI+6bcpdvz+cIXH0sSK2XI49l6zncc0/wyGvAnueElHupmOtt7OcYrJVjbjZFrrF87vNW9txP
xLbrlHM3129Tn6tixqU3fy8AAHiM4f3ZpucCOR98xx/SOP0Z4MxjFu9wDipfAwjwEP+38Wv5AGJu
5KbTaf/vfq/c2wFnHbOqqjJGvfM5qH8xAwAA4Jo3cwe8FQjgyDHLOPW+AYAPAQQAuCg30oAxiy28
AQMAAAAEAAAAAIAAAAAAABAAAAAAAAIAAAAA4EGaVh0AAABA0frKDAAAAAB4CgIAAAAAEAAAAAAA
AgAAAABAAAAAAAAIAAAAAAABAAAAAJBL06oDAAAAKFpfmQEAAAAAT0EAAAAAAAIAAAAAQACw4Kuu
e/NfiR5drtz7O+r4U7e7tN6Z2s9RbTrH9rZsI9Q/j+q7udvFmfrm2r5zt+0r9JUSxue92zjDNfC9
xvmrt8W+rqvft+1D1xvaSsr67DsfMfWfem5zl2c8rkyPZ+/ys5b7jMei/Fxdc1Qj/d/b7c3NwPjn
Ujrilfd31PGnbndpvUfXc8jP9/shN7c5yhi7ja+67k3/HJflq677XMazt4sz9c21fS/Vacl9pYTx
ee82ptfBkq5Ta9s9ahy5Qt3tqfMS6u2K57Hu++rn+73q67r6+PKy+Dc/Nc0pyjTXToZjD11vQsvP
ek11nTtnG0QAEGyoSx12+gA1DQvWfr9lWcwD0ZZtTh+Y5va3tM2UY927v5SypyyLOc4jypdS9rVz
sLTNcZvOUZ+529KWh5KhLP97u30O6Pq6Xi1jitBxrpUvtT2/V19ZWm9pbDl7X0nd5lydzLX7tWVb
xvnYmRGPLPvwak3MNS712ni2cX7u99NXroYHrtjlofFsWO+IbW7d39YHrPH2hn+Pt5u7fKl1suVY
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
AADIpWnVAQAAABTPDAAAAAAQAAAAAAACAAAAAEAAAAAAAAgAAAAAAAEAAAAAIAAAAAAAojWtOgAA
AIDimQEAAAAAAgAAAABAAAAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAQLSmVwcAAABQPDMAAAAA
QAAAAAAACAAAAAAAAQAAAAAgAAAAAAAEAAAAAEAuTasOAAAAoHhmAAAAAIAAAAAAABAAAAAAAAIA
AAAAQAAAAAAACAAAAAAAAQAAAAAQrWnVAQAAABTPDAAAAAAQAAAAAAACAAAAAEAAAAAAAAgAAAAA
AAEAAAAAIAAAAAAAojWtOgAAAIDimQEAAAAAAgAAAABAAAAAAAAIAAAAAAABAAAAACAAAAAAAHJp
OnUAAAAAxTMDAAAAAAQAAAAAgAAAAAAAEAAAAAAAAgAAAABAAAAAAAAIAAAAAIBoTasOAAAAoHhm
AAAAAIAAAAAAABAAAAAAAAIAAAAAQAAAAAAACAAAAAAAAQAAAAAQrenUAQAAABTPDAAAAAAQAAAA
AAACAAAAAEAAAAAAAAgAAAAAAAEAAAAAkEvTqgMAAAAonhkAAAAAIAAAAAAABAAAAACAAAAAAAAQ
AAAAAAACAAAAAEAAAAAAAERrOnUAAAAAxTMDAAAAAAQAAAAAgAAAAAAAEAAAAAAAAgAAAABAAAAA
AAAIAAAAAIBoTasOAAAAoHhmAAAAAIAAAAAAABAAAAAAAAIAAAAAQAAAAAAACAAAAACAXHwNIAAA
ADwBMwAAAABAAAAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAgAAAAAAAiNZ06gAAAACKZwYAAAAA
CAAAAAAAAQAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAAAANGaVh0AAABA8cwAAAAAAAEAAAAAIAAA
AAAABAAAAACAAAAAAAAQAAAAAAC5NJ06AAAAgOKZAQAAAAACAAAAAEAAAAAAAAgAAAAAAAEAAAAA
IAAAAAAABAAAAABAtKZVBwAAAFA8MwAAAABAAAAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAgAAA
AAAAiNZ06gAAAACKZwYAAAAACAAAAAAAAQAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAAAANGaVh0A
AABA8cwAAAAAAAEAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAAC5NJ06AAAAgOKZAQAAAAACAAAA
AEAAAAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAABAtKZVBwAAAFA8MwAAAABAAAAAAAAIAAAAAAAB
AAAAACAAAAAAAAQAAAAAgAAAAAAAiNZ06gDlId8+AAAIbElEQVQAAACKZwYAAAAACAAAAAAAAQAA
AAAgAAAAAAAEAAAAAIAAAAAAAMijrppWLQAAAEDxzAAAAACA4vUCAAAAAHgGAgAAAAAQAAAAAAAC
AAAAAEAAAAAAAAgAAAAAgIeoq6ZVCwAAAFA4XwMIAAAAT0EAAAAAAMWrBQAAAADwDAQAAAAAUDyf
AQAAAABPQQAAAAAAAgAAAADg+uqq6dQCAAAAFM8MAAAAABAAAAAAANfnWwAAAADgKQgAAAAAQAAA
AAAACAAAAACAS2hadQAAAADFMwMAAAAABAAAAACAAAAAAAAQAAAAAAACAAAAAEAAAAAAAAgAAAAA
gEh11bRqAQAAAIpnBgAAAAAIAAAAAIDr6wUAAAAA8AwEAAAAACAAAAAAAAQAAAAAgAAAAAAAOIem
VwcAAABQPDMAAAAAoHi1AAAAAACegQAAAAAAitcLAAAAAOAZCAAAAABAAAAAAACUoGnVAQAAABTP
DAAAAAAQAAAAAADXVwsAAAAAoHy+BhAAAACeggAAAAAABAAAAADA9fkMAAAAAHgKTasOAAAAoHhm
AAAAAIAAAAAAALg+XwMIAAAAT8CHAAIAAMBTEAAAAACAAAAAAAAQAAAAAACX0HTqAAAAAArnWwAA
AADgKQgAAAAAQAAAAAAACAAAAAAAAQAAAABwBrUAAAAAAMrXV02rFgAAAKB4ZgAAAACAAAAAAAAQ
AAAAAAACAAAAAEAAAAAAADyErwEEAACApyAAAAAAgCfQtOoAAAAAimcGAAAAABSvFwAAAABA+XwI
IAAAADwFAQAAAAAIAAAAAAABAAAAAHABPgQQAAAAnkBdNZ1aAAAAgOKZAQAAAAACAAAAAEAAAAAA
AAgAAAAAgDPwLQAAAADwFAQAAAAA8AR8DSAAAAAUrzYDAAAAAJ6BAAAAAAAEAAAAAIAAAAAAABAA
AAAAAGfQCwAAAACgfL4FAAAAAJ5C06oDAAAAKJy3AAAAAMBTEAAAAABA8XwGAAAAADwBbwEAAACA
J2AGAAAAADwFAQAAAAAIAAAAAIASNK06AAAAgOKZAQAAAAACAAAAAEAAAAAAAAgAAAAAgDPoBQAA
AADwDAQAAAAA8ASaTh0AAABA8cwAAAAAgOLVAgAAAAB4BgIAAAAAEAAAAAAAAgAAAABAAAAAAAAI
AAAAAIAHaVp1AAAAAMUzAwAAAAAEAAAAAIAAAAAAABAAAAAAAAIAAAAAQAAAAAAACAAAAACAaE2n
DgAAAKBwvRkAAAAA8AwEAAAAAFC8WgAAAAAAz0AAAAAAAAIAAAAAQAAAAAAAXELTqgMAAAAonhkA
AAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAAACAAAAAEAAAAAAAERrWnUAAAAAxTMDAAAAAAQAAAAA
gAAAAAAAEAAAAAAAAgAAAABAAAAAAAAIAAAAAIBoTacOAAAAoHhmAAAAAIAAAAAAABAAAAAAAAIA
AAAAQAAAAAAACAAAAAAAAQAAAAAQrWnVAQAAABTPDAAAAAAQAAAAAAACAAAAAEAAAAAAAAgAAAAA
AAEAAAAAkEvTqQMAAAAonhkAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAAACAAAAAEAAAAAAAERr
OnUAAAAAxTMDAAAAAAQAAAAAgAAAAAAAEAAAAAAAAgAAAABAAAAAAAAIAAAAAIBozYs6AAAAgOKZ
AQAAAAACAAAAAEAAAAAAAAgAAAAAAAEAAAAAIAAAAAAAcmk6dQAAAADFMwMAAAAABAAAAACAAAAA
AAAQAAAAAAACAAAAAEAAAAAAAAgAAAAAgGhNpw4AAACgeGYAAAAAgAAAAAAAEAAAAAAAAgAAAABA
AAAAAAAIAAAAAAABAAAAABCtadUBAAAAFM8MAAAAABAAAAAAAAIAAAAAQAAAAAAACAAAAAAAAQAA
AACQi68BBAAAgCdgBgAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAgAAAAAAAEAAAAAAA0ZpOHQAA
AEDxzAAAAAAAAQAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAAAAAIAAAAAIFrTqQMAAAAonhkAAAAA
IAAAAAAABAAAAACAAAAAAAAQAAAAAAACAAAAACCXplUHAAAAUDwzAAAAAEAAAAAAAAgAAAAAAAEA
AAAAIAAAAAAABAAAAACAAAAAAACI1rTqAAAAAIpnBgAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAA
gAAAAAAAEAAAAAAA0ZpOHQAAAEDxzAAAAAAAAQAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAAAALk0
rToAAACA4pkBAAAAAAIAAAAAQAAAAAAACAAAAAAAAQAAAAAgAAAAAAAEAAAAAEC0plMHAAAAUDwz
AAAAAEAAAAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAACAAAAAAACI1ryoAwAAACieGQAAAAAgAAAA
AAAEAAAAAIAAAAAAABAAAAAAAAIAAAAAIJemVwcAAABQPDMAAAAAQAAAAAAACAAAAAAAAQAAAAAg
AAAAAAAEAAAAAIAAAAAAAIjWtOoAAAAAimcGAAAAAAgAAAAAAAEAAAAAIAAAAAAABAAAAACAAAAA
AAAQAAAAAADRmk4dAAAAQPHMAAAAAAABAAAAACAAAAAAAAQAAAAAgAAAAAAAEAAAAAAAuTStOgAA
AIDimQEAAAAAAgAAAABAAAAAAAAIAAAAAAABAAAAACAAAAAAAAQAAAAAQLSmVQcAAABQPDMAAAAA
QAAAAAAACAAAAAAAAQAAAAAgAAAAAAAEAAAAAIAAAAAAAIjWtOoAAAAAimcGAAAAAAgAAAAAAAEA
AAAAIAAAAAAABAAAAACAAAAAAADI5f8BJErGG5p9Ei8AAAAASUVORK5CYII=

--nextPart1409809.yxBi7yOH9X--


