Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrlog-0000Uz-Aq
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:24:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38566)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrlod-0000UX-SO
	for grub-devel@gnu.org; Mon, 11 May 2015 07:24:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrloZ-0006dB-85
	for grub-devel@gnu.org; Mon, 11 May 2015 07:24:07 -0400
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:33894)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrloY-0006cN-UO
	for grub-devel@gnu.org; Mon, 11 May 2015 07:24:03 -0400
Received: by wgic8 with SMTP id c8so98365473wgi.1
	for <grub-devel@gnu.org>; Mon, 11 May 2015 04:24:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=2CkZYKqUu1oqx6iKxlFYG5uhz+LTKS73fPpgv46tgwQ=;
	b=MO0O7mSyD5YBIhAPxf2l3Xwc5ketNzDRGkiFSMkCEY2oDDlNro/jAPch7AHy78Y77k
	cr81aKdNXSqlzW45iUX7odbYPoDCs6KG70l96aUq5Hux3SA7q3hR3xRo/ObxEDXexwCC
	gZqWBA/ena3AW7T9K0y82mcKW7KYBnBrGuQwB05BtGTXnHN1TKG6OK/xJfCi+cLgrX9B
	gf7BqKdRwINJ0wKJwmMZxarfqcv6e8qS6v3HQQBeHHOywCagENOjVpVrgbguSH2RXqPJ
	1CB4RdQh6khQVLyLb58MyslCtoGMWlQRQvtiu3B/7uQ0PNPlhUB8dFGiRSU+0Ec5Wu5I
	LtKg==
MIME-Version: 1.0
X-Received: by 10.180.77.170 with SMTP id t10mr18428337wiw.5.1431343442358;
	Mon, 11 May 2015 04:24:02 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:24:02 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:24:02 -0700 (PDT)
In-Reply-To: <1431342798-12811-1-git-send-email-olaf@aepfle.de>
References: <1431342798-12811-1-git-send-email-olaf@aepfle.de>
Date: Mon, 11 May 2015 13:24:02 +0200
Message-ID: <CAEaD8JOnsPNNXnoifP-+yxePASOLYn7NNXF5dapcU9_C5Dc2Zw@mail.gmail.com>
Subject: Re: [PATCH] Remove CPPFLAGS_XEN
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043d67656ef62c0515cc9db9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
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
X-List-Received-Date: Mon, 11 May 2015 11:24:09 -0000

--f46d043d67656ef62c0515cc9db9
Content-Type: text/plain; charset=UTF-8

What is the problem you're trying to solve? We shouldn't require user to
pass additional parameters for common cases of we can avoid it
On May 11, 2015 1:13 PM, "Olaf Hering" <olaf@aepfle.de> wrote:

> A grub for xen can be built with CPPFLAGS="-I/path" ./configure, which
> has the benefit that CPPFLAGS gets automatically included in the
> Makefiles.  There is no need for a private makefile variable, the xen
> headers are equal to headers for other optional components.
>
> For some commands the cppflags have to point to POSIX, otherwise
> stdint.h will not be found. Previously it was loaded unconditionally
> from /usr/include.
>
> Signed-off-by: Olaf Hering <olaf@aepfle.de>
> ---
>  conf/Makefile.common        |  3 ---
>  grub-core/Makefile.core.def | 15 ++++++---------
>  2 files changed, 6 insertions(+), 12 deletions(-)
>
> diff --git a/conf/Makefile.common b/conf/Makefile.common
> index 96e58c9..1990005 100644
> --- a/conf/Makefile.common
> +++ b/conf/Makefile.common
> @@ -18,9 +18,6 @@ if COND_arm64
>    CFLAGS_PLATFORM += -mcmodel=large
>  endif
>
> -#FIXME: discover and check XEN headers
> -CPPFLAGS_XEN = -I/usr/include
> -
>  # Other options
>
>  CPPFLAGS_DEFAULT = -DGRUB_FILE=\"$(subst $(srcdir)/,,$<)\"
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index a6101de..10754e7 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -59,9 +59,6 @@ kernel = {
>    ia64_efi_ldflags = '-Wl,-r,-d';
>    ia64_efi_stripflags = '--strip-unneeded -K start -R .note -R .comment
> -R .note.gnu.gold-version';
>
> -  x86_64_xen_cppflags     = '$(CPPFLAGS_XEN)';
> -  i386_xen_cppflags       = '$(CPPFLAGS_XEN)';
> -
>    arm_efi_ldflags          = '-Wl,-r,-d';
>    arm_efi_stripflags       = '--strip-unneeded -K start -R .note -R
> .comment -R .note.gnu.gold-version';
>
> @@ -604,7 +601,7 @@ module = {
>  module = {
>    name = lsxen;
>    common = commands/xen/lsxen.c;
> -  cppflags = '$(CPPFLAGS_XEN)';
> +  cppflags = '$(CPPFLAGS_POSIX)';
>
>    enable = xen;
>  };
> @@ -825,7 +822,7 @@ module = {
>    i386_coreboot = lib/i386/halt.c;
>    i386_qemu = lib/i386/halt.c;
>    xen = lib/xen/halt.c;
> -  xen_cppflags = '$(CPPFLAGS_XEN)';
> +  xen_cppflags = '$(CPPFLAGS_POSIX)';
>    efi = lib/efi/halt.c;
>    ieee1275 = lib/ieee1275/halt.c;
>    emu = lib/emu/halt.c;
> @@ -846,7 +843,7 @@ module = {
>    mips_loongson = lib/mips/loongson/reboot.c;
>    mips_qemu_mips = lib/mips/qemu_mips/reboot.c;
>    xen = lib/xen/reboot.c;
> -  xen_cppflags = '$(CPPFLAGS_XEN)';
> +  xen_cppflags = '$(CPPFLAGS_POSIX)';
>    uboot = lib/uboot/reboot.c;
>    common = commands/reboot.c;
>  };
> @@ -1527,7 +1524,7 @@ module = {
>    i386_xen = lib/i386/xen/relocator.S;
>    x86_64_xen = lib/x86_64/xen/relocator.S;
>    xen = lib/i386/relocator_common_c.c;
> -  xen_cppflags = '$(CPPFLAGS_XEN)';
> +  xen_cppflags = '$(CPPFLAGS_POSIX)';
>
>    extra_dist = lib/i386/relocator_common.S;
>    extra_dist = kern/powerpc/cache_flush.S;
> @@ -1548,7 +1545,7 @@ module = {
>    sparc64_ieee1275 = lib/ieee1275/cmos.c;
>    powerpc_ieee1275 = lib/ieee1275/cmos.c;
>    xen = lib/xen/datetime.c;
> -  xen_cppflags = '$(CPPFLAGS_XEN)';
> +  xen_cppflags = '$(CPPFLAGS_POSIX)';
>
>    mips_arc = lib/arc/datetime.c;
>    enable = noemu;
> @@ -1651,7 +1648,7 @@ module = {
>    name = linux;
>    x86 = loader/i386/linux.c;
>    xen = loader/i386/xen.c;
> -  xen_cppflags    = '$(CPPFLAGS_XEN)';
> +  xen_cppflags = '$(CPPFLAGS_POSIX)';
>    i386_pc = lib/i386/pc/vesa_modes_table.c;
>    mips = loader/mips/linux.c;
>    powerpc_ieee1275 = loader/powerpc/ieee1275/linux.c;
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d043d67656ef62c0515cc9db9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">What is the problem you&#39;re trying to solve? We shouldn&#=
39;t require user to pass additional parameters for common cases of we can =
avoid it</p>
<div class=3D"gmail_quote">On May 11, 2015 1:13 PM, &quot;Olaf Hering&quot;=
 &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br typ=
e=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">A grub for xen can be buil=
t with CPPFLAGS=3D&quot;-I/path&quot; ./configure, which<br>
has the benefit that CPPFLAGS gets automatically included in the<br>
Makefiles.=C2=A0 There is no need for a private makefile variable, the xen<=
br>
headers are equal to headers for other optional components.<br>
<br>
For some commands the cppflags have to point to POSIX, otherwise<br>
stdint.h will not be found. Previously it was loaded unconditionally<br>
from /usr/include.<br>
<br>
Signed-off-by: Olaf Hering &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfl=
e.de</a>&gt;<br>
---<br>
=C2=A0conf/Makefile.common=C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 ---<br>
=C2=A0grub-core/Makefile.core.def | 15 ++++++---------<br>
=C2=A02 files changed, 6 insertions(+), 12 deletions(-)<br>
<br>
diff --git a/conf/Makefile.common b/conf/Makefile.common<br>
index 96e58c9..1990005 100644<br>
--- a/conf/Makefile.common<br>
+++ b/conf/Makefile.common<br>
@@ -18,9 +18,6 @@ if COND_arm64<br>
=C2=A0 =C2=A0CFLAGS_PLATFORM +=3D -mcmodel=3Dlarge<br>
=C2=A0endif<br>
<br>
-#FIXME: discover and check XEN headers<br>
-CPPFLAGS_XEN =3D -I/usr/include<br>
-<br>
=C2=A0# Other options<br>
<br>
=C2=A0CPPFLAGS_DEFAULT =3D -DGRUB_FILE=3D\&quot;$(subst $(srcdir)/,,$&lt;)\=
&quot;<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index a6101de..10754e7 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -59,9 +59,6 @@ kernel =3D {<br>
=C2=A0 =C2=A0ia64_efi_ldflags =3D &#39;-Wl,-r,-d&#39;;<br>
=C2=A0 =C2=A0ia64_efi_stripflags =3D &#39;--strip-unneeded -K start -R .not=
e -R .comment -R .note.gnu.gold-version&#39;;<br>
<br>
-=C2=A0 x86_64_xen_cppflags=C2=A0 =C2=A0 =C2=A0=3D &#39;$(CPPFLAGS_XEN)&#39=
;;<br>
-=C2=A0 i386_xen_cppflags=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &#39;$(CPPFLAGS_XEN=
)&#39;;<br>
-<br>
=C2=A0 =C2=A0arm_efi_ldflags=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =3D &#39;-Wl=
,-r,-d&#39;;<br>
=C2=A0 =C2=A0arm_efi_stripflags=C2=A0 =C2=A0 =C2=A0 =C2=A0=3D &#39;--strip-=
unneeded -K start -R .note -R .comment -R .note.gnu.gold-version&#39;;<br>
<br>
@@ -604,7 +601,7 @@ module =3D {<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D lsxen;<br>
=C2=A0 =C2=A0common =3D commands/xen/lsxen.c;<br>
-=C2=A0 cppflags =3D &#39;$(CPPFLAGS_XEN)&#39;;<br>
+=C2=A0 cppflags =3D &#39;$(CPPFLAGS_POSIX)&#39;;<br>
<br>
=C2=A0 =C2=A0enable =3D xen;<br>
=C2=A0};<br>
@@ -825,7 +822,7 @@ module =3D {<br>
=C2=A0 =C2=A0i386_coreboot =3D lib/i386/halt.c;<br>
=C2=A0 =C2=A0i386_qemu =3D lib/i386/halt.c;<br>
=C2=A0 =C2=A0xen =3D lib/xen/halt.c;<br>
-=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_XEN)&#39;;<br>
+=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_POSIX)&#39;;<br>
=C2=A0 =C2=A0efi =3D lib/efi/halt.c;<br>
=C2=A0 =C2=A0ieee1275 =3D lib/ieee1275/halt.c;<br>
=C2=A0 =C2=A0emu =3D lib/emu/halt.c;<br>
@@ -846,7 +843,7 @@ module =3D {<br>
=C2=A0 =C2=A0mips_loongson =3D lib/mips/loongson/reboot.c;<br>
=C2=A0 =C2=A0mips_qemu_mips =3D lib/mips/qemu_mips/reboot.c;<br>
=C2=A0 =C2=A0xen =3D lib/xen/reboot.c;<br>
-=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_XEN)&#39;;<br>
+=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_POSIX)&#39;;<br>
=C2=A0 =C2=A0uboot =3D lib/uboot/reboot.c;<br>
=C2=A0 =C2=A0common =3D commands/reboot.c;<br>
=C2=A0};<br>
@@ -1527,7 +1524,7 @@ module =3D {<br>
=C2=A0 =C2=A0i386_xen =3D lib/i386/xen/relocator.S;<br>
=C2=A0 =C2=A0x86_64_xen =3D lib/x86_64/xen/relocator.S;<br>
=C2=A0 =C2=A0xen =3D lib/i386/relocator_common_c.c;<br>
-=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_XEN)&#39;;<br>
+=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_POSIX)&#39;;<br>
<br>
=C2=A0 =C2=A0extra_dist =3D lib/i386/relocator_common.S;<br>
=C2=A0 =C2=A0extra_dist =3D kern/powerpc/cache_flush.S;<br>
@@ -1548,7 +1545,7 @@ module =3D {<br>
=C2=A0 =C2=A0sparc64_ieee1275 =3D lib/ieee1275/cmos.c;<br>
=C2=A0 =C2=A0powerpc_ieee1275 =3D lib/ieee1275/cmos.c;<br>
=C2=A0 =C2=A0xen =3D lib/xen/datetime.c;<br>
-=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_XEN)&#39;;<br>
+=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_POSIX)&#39;;<br>
<br>
=C2=A0 =C2=A0mips_arc =3D lib/arc/datetime.c;<br>
=C2=A0 =C2=A0enable =3D noemu;<br>
@@ -1651,7 +1648,7 @@ module =3D {<br>
=C2=A0 =C2=A0name =3D linux;<br>
=C2=A0 =C2=A0x86 =3D loader/i386/linux.c;<br>
=C2=A0 =C2=A0xen =3D loader/i386/xen.c;<br>
-=C2=A0 xen_cppflags=C2=A0 =C2=A0 =3D &#39;$(CPPFLAGS_XEN)&#39;;<br>
+=C2=A0 xen_cppflags =3D &#39;$(CPPFLAGS_POSIX)&#39;;<br>
=C2=A0 =C2=A0i386_pc =3D lib/i386/pc/vesa_modes_table.c;<br>
=C2=A0 =C2=A0mips =3D loader/mips/linux.c;<br>
=C2=A0 =C2=A0powerpc_ieee1275 =3D loader/powerpc/ieee1275/linux.c;<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--f46d043d67656ef62c0515cc9db9--

