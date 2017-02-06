Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cat3u-0004vg-P9
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 18:51:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48611)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cat3q-0004uG-Aq
	for grub-devel@gnu.org; Mon, 06 Feb 2017 18:51:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cat3o-0004oo-RM
	for grub-devel@gnu.org; Mon, 06 Feb 2017 18:51:06 -0500
Received: from mail-vk0-x22c.google.com ([2607:f8b0:400c:c05::22c]:34120)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cat3o-0004oi-Mz
	for grub-devel@gnu.org; Mon, 06 Feb 2017 18:51:04 -0500
Received: by mail-vk0-x22c.google.com with SMTP id r136so67106358vke.1
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 15:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=4sQ6mDC9zXF3VAgALvehx498nV+BtGReIWekDz5cZ0U=;
	b=KlnKm1FiOCa1sn/UlaLJjqo6Nr8cxiNYdWpCGK9EJoSMvDfGYkfocpxajHGM2FZcca
	5lhKxXzUruVZIWtiQdIkaMtIvEjoIr5rWX4eqbqrE4yVnnAbB9CcJkaA4nGozHfKfP+2
	lrPTqOmR1IO7BOdgHNcIl0bZhs3nXWT9uZwhdxrVLzg6X/OClIEXVMrE8EcIA9oLKnod
	V2wx7k8iBj2UCMlcebF0Oe182tKyPQcdC6cepDgMEB1/1xe/DlrlaYXLj6ilNx8cTXg+
	V++0CauQFtwnqhww6IUPgd0optP70Wlr0/4t0zYqaWOfup8hRBiYGdA9pLzIuaIE0g+U
	ipQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=4sQ6mDC9zXF3VAgALvehx498nV+BtGReIWekDz5cZ0U=;
	b=jIB4po+xgvTCpJ5TjTo1H3bIPoXyjLApSYWKVBNQCbC1w7mMgyF63nW+oADaS7RpHW
	yKEj8gY5u2+6V1EIOccpCGqqFXkNKAjQaG0N9cIzze7P8LuTmJ/QUZPSEsJQF7cF4PT2
	tMbdXDu7A3F8WvuPPC6+8o49WysaX/HzMPz6Ca1SrUbj52/OqyXlYDUPxcPuEGM8/4fT
	/tLSFEW0DOQt4CAJytHZBUBJ+ZNC5OTlhCzgCox9Fb4ZACD7XYB3fxANAxDQWhUvLkIY
	G8gr5bwj7n2gSM6AJNS/FnK+ETOSe1wyxXO14XcbNT70zNc9bnZACTZwTZMH+YuGFl4a
	nNJg==
X-Gm-Message-State: AMke39nInD3jdmkPW2ER6SFCHNcq5f73XbBoHc5iiVy4DHdjoqnxCUUmMx+ZmjKFVYDDsLtY2Yr/LzYsZqjoVA==
X-Received: by 10.31.228.71 with SMTP id b68mr6108769vkh.141.1486425063889;
	Mon, 06 Feb 2017 15:51:03 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 06 Feb 2017 23:50:53 +0000
Message-ID: <CAEaD8JNzCMQuLAKKR+rUFiJTr7dB3vPkOcOTFcaa0y6Bgxj_fQ@mail.gmail.com>
Subject: xen: Fix handling of GRUB chainloading.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c0949deeb20b70547e54d2c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22c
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
X-List-Received-Date: Mon, 06 Feb 2017 23:51:09 -0000

--94eb2c0949deeb20b70547e54d2c
Content-Type: text/plain; charset=UTF-8

In case of GRUB we put remapper after domain pages and not at 0x0.
In this case we use max_addr to put remapper. Unfortunately we increment
max_addr as well in this case resulting in virt mapping mapping page
at old max_addr and trying to boot using new max_addr.

Daniel, Andrei, Alexander, do you agree that it should go into 2.02?

Closes 46014.
---
 grub-core/loader/i386/xen.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
index 51d1ddd..3073f64 100644
--- a/grub-core/loader/i386/xen.c
+++ b/grub-core/loader/i386/xen.c
@@ -419,8 +419,6 @@ grub_xen_pt_alloc (void)
       try_virt_end = ALIGN_UP (xen_state.xen_inf.virt_base +
        page2offset (nr_need_pages) +
        ADDITIONAL_SIZE + STACK_SIZE, ALIGN_SIZE);
-      if (!xen_state.xen_inf.virt_base)
- try_virt_end += PAGE_SIZE;

       err = get_pgtable_size (xen_state.xen_inf.virt_base, try_virt_end,
       nr_info_pages);
@@ -433,7 +431,7 @@ grub_xen_pt_alloc (void)
       if (xen_state.xen_inf.virt_base)
  err = get_pgtable_size (0, PAGE_SIZE, nr_need_pages);
       else
- err = get_pgtable_size (try_virt_end - PAGE_SIZE, try_virt_end,
+ err = get_pgtable_size (try_virt_end, try_virt_end + PAGE_SIZE,
  nr_need_pages);
       if (err)
  return err;
-- 
2.9.3

--94eb2c0949deeb20b70547e54d2c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>In case of GRUB we put remapper after domain pages an=
d not at 0x0.</div><div>In this case we use max_addr to put remapper. Unfor=
tunately we increment</div><div>max_addr as well in this case resulting in =
virt mapping mapping page</div><div>at old max_addr and trying to boot usin=
g new max_addr.</div><div><br></div><div>Daniel, Andrei, Alexander, do you =
agree that it should go into 2.02?</div><div><br></div><div>Closes 46014.</=
div><div>---</div><div>=C2=A0grub-core/loader/i386/xen.c | 4 +---</div><div=
>=C2=A01 file changed, 1 insertion(+), 3 deletions(-)</div><div><br></div><=
div>diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c<=
/div><div>index 51d1ddd..3073f64 100644</div><div>--- a/grub-core/loader/i3=
86/xen.c</div><div>+++ b/grub-core/loader/i386/xen.c</div><div>@@ -419,8 +4=
19,6 @@ grub_xen_pt_alloc (void)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0try_v=
irt_end =3D ALIGN_UP (xen_state.xen_inf.virt_base +</div><div>=C2=A0<span c=
lass=3D"Apple-tab-span" style=3D"white-space:pre">			</span> =C2=A0 =C2=A0 =
=C2=A0 page2offset (nr_need_pages) +</div><div>=C2=A0<span class=3D"Apple-t=
ab-span" style=3D"white-space:pre">			</span> =C2=A0 =C2=A0 =C2=A0 ADDITION=
AL_SIZE + STACK_SIZE, ALIGN_SIZE);</div><div>- =C2=A0 =C2=A0 =C2=A0if (!xen=
_state.xen_inf.virt_base)</div><div>-<span class=3D"Apple-tab-span" style=
=3D"white-space:pre">	</span>try_virt_end +=3D PAGE_SIZE;</div><div>=C2=A0<=
/div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D get_pgtable_size (xen_state.xe=
n_inf.virt_base, try_virt_end,</div><div>=C2=A0<span class=3D"Apple-tab-spa=
n" style=3D"white-space:pre">			</span> =C2=A0 =C2=A0 =C2=A0nr_info_pages);=
</div><div>@@ -433,7 +431,7 @@ grub_xen_pt_alloc (void)</div><div>=C2=A0 =
=C2=A0 =C2=A0 =C2=A0if (xen_state.xen_inf.virt_base)</div><div>=C2=A0<span =
class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>err =3D get_pgta=
ble_size (0, PAGE_SIZE, nr_need_pages);</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0else</div><div>-<span class=3D"Apple-tab-span" style=3D"white-space:pre"=
>	</span>err =3D get_pgtable_size (try_virt_end - PAGE_SIZE, try_virt_end,<=
/div><div>+<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span=
>err =3D get_pgtable_size (try_virt_end, try_virt_end + PAGE_SIZE,</div><di=
v>=C2=A0<span class=3D"Apple-tab-span" style=3D"white-space:pre">				</span=
>nr_need_pages);</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)</div><div>=
=C2=A0<span class=3D"Apple-tab-span" style=3D"white-space:pre">	</span>retu=
rn err;</div><div>--=C2=A0</div><div>2.9.3</div><div><br></div></div>

--94eb2c0949deeb20b70547e54d2c--

