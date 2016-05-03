Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1axhFX-00070G-NV
	for mharc-grub-devel@gnu.org; Tue, 03 May 2016 16:48:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49803)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nbishop@neverware.com>) id 1axhFO-0006iY-U7
	for grub-devel@gnu.org; Tue, 03 May 2016 16:48:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nbishop@neverware.com>) id 1axhFC-0007pU-Sg
	for grub-devel@gnu.org; Tue, 03 May 2016 16:48:41 -0400
Received: from mail-yw0-x22a.google.com ([2607:f8b0:4002:c05::22a]:34128)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nbishop@neverware.com>) id 1axhFB-0007hr-Kg
	for grub-devel@gnu.org; Tue, 03 May 2016 16:48:34 -0400
Received: by mail-yw0-x22a.google.com with SMTP id j74so39783172ywg.1
	for <grub-devel@gnu.org>; Tue, 03 May 2016 13:48:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=neverware.com; s=google;
	h=mime-version:date:message-id:subject:from:to;
	bh=KSy3M6zYds6HbpSSa8wYVvDPwg7HkkTM/DInzMGWzk0=;
	b=ltCj3HuFMWMN0zUWNUc8wUWQj+OBPul34n2mYgxl1x+WS5YKp48QKw07PzR91lfexQ
	ShvvLdZWGpkhjE24cK3O2RCN1rLKX5GUAZqRbB8uDUUu/R5YY9fXnwZqehHDEqScDxTY
	uF3+s6tFrzmmgcscCkC4VB6u5Zoxw7QOjyGv0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:date:message-id:subject:from:to;
	bh=KSy3M6zYds6HbpSSa8wYVvDPwg7HkkTM/DInzMGWzk0=;
	b=kTaG/bPq45w9o2chUXU0BFjZYTbPg7OVWxZXZVr7hOr9WKNJfF4SV5HYVz5vKkT/D/
	7aLSOwe6xd/FuvH894O5i5s5WijrXCnCKo/FZXPHdNIz8/5tivJk3xMZ25MRwibN6vDU
	16m+/44p+d6vg6xz6VI2B7G63he39rfobA7PEsvLKMgbzo5Kai68u/EFvwAnopfnMGLH
	H+vHgXAcwAVHpFD4yDmqVq/h1u2O3ng299Qkqt3b1wcpNY8hdxEwKMc6Dt7OqjaRVbRE
	oebm3Ni/vibP6mReal1l1/kfYf2g6WTwaArwZ91dW/kf/E6i5x2TgIcwj+CGkYog4+Vw
	kMUw==
X-Gm-Message-State: AOPr4FUmch4J3MXGUrLf6HXlZwyiBRut7DudNbIuX+AvViEYtV8To6HMRNxF9shz38tRyXW3vR2L94nDQVYjbQ==
MIME-Version: 1.0
X-Received: by 10.176.3.146 with SMTP id 18mr2406803uau.78.1462308495077; Tue,
	03 May 2016 13:48:15 -0700 (PDT)
Received: by 10.31.234.67 with HTTP; Tue, 3 May 2016 13:48:15 -0700 (PDT)
X-Originating-IP: [208.105.51.90]
Date: Tue, 3 May 2016 16:48:15 -0400
Message-ID: <CAB0M8MnXgkYsKYE9kmS4+OHL=YvJs+hQLNHXe+RsF0naR2X+tg@mail.gmail.com>
Subject: [PATCH] Add gfxmenu theme option: boot_menu.reserve_space_for_n_items
From: Nicholas Bishop <nbishop@neverware.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=94eb2c092ab067457e0531f63a93
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4002:c05::22a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 May 2016 20:48:54 -0000

--94eb2c092ab067457e0531f63a93
Content-Type: text/plain; charset=UTF-8

This option removes a hardcoded value of three that prevented the
boot_menu from being resized smaller than a certain height.

The new option is called reserve_space_for_n_items and defaults to
three, so themes that relied on the hardcoded value should continue to
work unchanged.
---
 docs/grub.texi               |  5 +++++
 grub-core/gfxmenu/gui_list.c | 14 +++++++++++++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 82f6fa4..5143946 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -2285,6 +2285,11 @@ The following is a list of the components and the
properties they support.
       ``menu_w.png``, `menu_nw.png``, etc.)
    @item item_pixmap_style
       @tab The image file pattern for the item styled box.
+   @item reserve_space_for_n_items
+      @tab Limit the minimum size of the menu such that at least this
+      many items can be shown. The actual menu height may be taller if
+      the ``height`` property is set. Minimum value is zero. Default
+      is ``3``.
    @item selected_item_pixmap_style
       @tab The image file pattern for the selected item highlight styled
box.
    @item scrollbar
diff --git a/grub-core/gfxmenu/gui_list.c b/grub-core/gfxmenu/gui_list.c
index 01477cd..6e32d7e 100644
--- a/grub-core/gfxmenu/gui_list.c
+++ b/grub-core/gfxmenu/gui_list.c
@@ -53,6 +53,8 @@ struct grub_gui_list_impl
   int selected_item_color_inherit;
   grub_video_rgba_color_t selected_item_color;

+  int reserve_space_for_n_items;
+
   int draw_scrollbar;
   int need_to_recreate_scrollbar;
   char *scrollbar_frame_pattern;
@@ -592,7 +594,7 @@ list_get_minimal_size (void *vself, unsigned *width,
unsigned *height)
       int boxpad = self->item_padding;
       int item_vspace = self->item_spacing;
       int item_height = self->item_height;
-      int num_items = 3;
+      int num_items = self->reserve_space_for_n_items;

       grub_gfxmenu_box_t box = self->menu_box;
       int box_left_pad = box->get_left_pad (box);
@@ -737,6 +739,14 @@ list_set_property (void *vself, const char *name,
const char *value)
     {
       self->item_spacing = grub_strtol (value, 0, 10);
     }
+  else if (grub_strcmp (name, "reserve_space_for_n_items") == 0)
+    {
+      self->reserve_space_for_n_items = grub_strtol (value, 0, 10);
+      if (self->reserve_space_for_n_items < 0)
+        {
+          self->reserve_space_for_n_items = 0;
+        }
+    }
   else if (grub_strcmp (name, "visible") == 0)
     {
       self->visible = grub_strcmp (value, "false") != 0;
@@ -914,6 +924,8 @@ grub_gui_list_new (void)
   self->selected_item_color_inherit = 1;  /* Default to using the
item_color.  */
   self->selected_item_color = default_fg_color;

+  self->reserve_space_for_n_items = 3;
+
   self->draw_scrollbar = 1;
   self->need_to_recreate_scrollbar = 1;
   self->scrollbar_frame = 0;
-- 
2.5.5

--94eb2c092ab067457e0531f63a93
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>This option removes a hardcoded value of three that p=
revented the</div><div>boot_menu from being resized smaller than a certain =
height.</div><div><br></div><div>The new option is called reserve_space_for=
_n_items and defaults to</div><div>three, so themes that relied on the hard=
coded value should continue to</div><div>work unchanged.</div><div>---</div=
><div>=C2=A0docs/grub.texi =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 | =C2=A05 +++++</div><div>=C2=A0grub-core/gfxmenu/gui_list.c | 14 ++++++++=
+++++-</div><div>=C2=A02 files changed, 18 insertions(+), 1 deletion(-)</di=
v><div><br></div><div>diff --git a/docs/grub.texi b/docs/grub.texi</div><di=
v>index 82f6fa4..5143946 100644</div><div>--- a/docs/grub.texi</div><div>++=
+ b/docs/grub.texi</div><div>@@ -2285,6 +2285,11 @@ The following is a list=
 of the components and the properties they support.</div><div>=C2=A0 =C2=A0=
 =C2=A0 =C2=A0``menu_w.png``, `menu_nw.png``, etc.)</div><div>=C2=A0 =C2=A0=
 @item item_pixmap_style</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0@tab The imag=
e file pattern for the item styled box.</div><div>+ =C2=A0 @item reserve_sp=
ace_for_n_items</div><div>+ =C2=A0 =C2=A0 =C2=A0@tab Limit the minimum size=
 of the menu such that at least this</div><div>+ =C2=A0 =C2=A0 =C2=A0many i=
tems can be shown. The actual menu height may be taller if</div><div>+ =C2=
=A0 =C2=A0 =C2=A0the ``height`` property is set. Minimum value is zero. Def=
ault</div><div>+ =C2=A0 =C2=A0 =C2=A0is ``3``.</div><div>=C2=A0 =C2=A0 @ite=
m selected_item_pixmap_style</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0@tab The =
image file pattern for the selected item highlight styled box.</div><div>=
=C2=A0 =C2=A0 @item scrollbar</div><div>diff --git a/grub-core/gfxmenu/gui_=
list.c b/grub-core/gfxmenu/gui_list.c</div><div>index 01477cd..6e32d7e 1006=
44</div><div>--- a/grub-core/gfxmenu/gui_list.c</div><div>+++ b/grub-core/g=
fxmenu/gui_list.c</div><div>@@ -53,6 +53,8 @@ struct grub_gui_list_impl</di=
v><div>=C2=A0 =C2=A0int selected_item_color_inherit;</div><div>=C2=A0 =C2=
=A0grub_video_rgba_color_t selected_item_color;</div><div>=C2=A0</div><div>=
+ =C2=A0int reserve_space_for_n_items;</div><div>+</div><div>=C2=A0 =C2=A0i=
nt draw_scrollbar;</div><div>=C2=A0 =C2=A0int need_to_recreate_scrollbar;</=
div><div>=C2=A0 =C2=A0char *scrollbar_frame_pattern;</div><div>@@ -592,7 +5=
94,7 @@ list_get_minimal_size (void *vself, unsigned *width, unsigned *heig=
ht)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0int boxpad =3D self-&gt;item_paddi=
ng;</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0int item_vspace =3D self-&gt;item_=
spacing;</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0int item_height =3D self-&gt;=
item_height;</div><div>- =C2=A0 =C2=A0 =C2=A0int num_items =3D 3;</div><div=
>+ =C2=A0 =C2=A0 =C2=A0int num_items =3D self-&gt;reserve_space_for_n_items=
;</div><div>=C2=A0</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_gfxmenu_box_t =
box =3D self-&gt;menu_box;</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0int box_lef=
t_pad =3D box-&gt;get_left_pad (box);</div><div>@@ -737,6 +739,14 @@ list_s=
et_property (void *vself, const char *name, const char *value)</div><div>=
=C2=A0 =C2=A0 =C2=A0{</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0self-&gt;item_sp=
acing =3D grub_strtol (value, 0, 10);</div><div>=C2=A0 =C2=A0 =C2=A0}</div>=
<div>+ =C2=A0else if (grub_strcmp (name, &quot;reserve_space_for_n_items&qu=
ot;) =3D=3D 0)</div><div>+ =C2=A0 =C2=A0{</div><div>+ =C2=A0 =C2=A0 =C2=A0s=
elf-&gt;reserve_space_for_n_items =3D grub_strtol (value, 0, 10);</div><div=
>+ =C2=A0 =C2=A0 =C2=A0if (self-&gt;reserve_space_for_n_items &lt; 0)</div>=
<div>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0{</div><div>+ =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0self-&gt;reserve_space_for_n_items =3D 0;</div><div>+ =C2=A0 =C2=A0 =
=C2=A0 =C2=A0}</div><div>+ =C2=A0 =C2=A0}</div><div>=C2=A0 =C2=A0else if (g=
rub_strcmp (name, &quot;visible&quot;) =3D=3D 0)</div><div>=C2=A0 =C2=A0 =
=C2=A0{</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0self-&gt;visible =3D grub_strc=
mp (value, &quot;false&quot;) !=3D 0;</div><div>@@ -914,6 +924,8 @@ grub_gu=
i_list_new (void)</div><div>=C2=A0 =C2=A0self-&gt;selected_item_color_inher=
it =3D 1; =C2=A0/* Default to using the item_color. =C2=A0*/</div><div>=C2=
=A0 =C2=A0self-&gt;selected_item_color =3D default_fg_color;</div><div>=C2=
=A0</div><div>+ =C2=A0self-&gt;reserve_space_for_n_items =3D 3;</div><div>+=
</div><div>=C2=A0 =C2=A0self-&gt;draw_scrollbar =3D 1;</div><div>=C2=A0 =C2=
=A0self-&gt;need_to_recreate_scrollbar =3D 1;</div><div>=C2=A0 =C2=A0self-&=
gt;scrollbar_frame =3D 0;</div><div>--=C2=A0</div><div>2.5.5</div><div><br>=
</div></div>

--94eb2c092ab067457e0531f63a93--

