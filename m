Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddHtG-0004uL-FF
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 11:18:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53622)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddHtB-0004rB-SU
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:18:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddHt8-0000hZ-4q
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:18:17 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:37055)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddHt7-0000es-Qt
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:18:13 -0400
Received: by mail-yw0-x244.google.com with SMTP id s143so1000855ywg.4
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 08:18:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=eVYxNPwMSk8vOPzxPsmUxE7vp98aR3XG6TrmH3w9MaM=;
	b=RuZvJ0/1TfeFXN0qparvjRQaQb1xAqlNcF2IpYyITg+ux/xOHlXCX1hZ0rfqQsoTW6
	0yswDTGGR5ZIzxVKpUURFZNQR8PX7dEXgQGdJRrIV9urzCtznzLh7XDHqbjlidW5iuZt
	/YBiQVTs/j1OQsbd6woGUwEvAWJpo8auD+12Xh5uo/sFmoRjOSiVJ8DKZLUWmisSF2qV
	2MXPDoBd2uXY+xSg7FC7XBRHApfADtznaNjmdE6pVm2f8BEgXv67E5JKi+0f9t5ilf9A
	yalWvhurKI+bWC0OuQlma6qIaVQL0aDG3UfFlxTywq2ZNtTmwNfYM6+Habb216oYM7x7
	oG2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=eVYxNPwMSk8vOPzxPsmUxE7vp98aR3XG6TrmH3w9MaM=;
	b=Lj/IZ57ckO9oqp0nXMwQnWXZM8haFBEhpYXi7x4C/FScU/hNzEtJ5yzQj/WIDgI3qh
	SItG+ZN7JV4RCTb2kTy4iWgqaqBwzHkm4i6/pzr4/jSgc807OEDWFRnYEYKSKvO1sdB2
	hvxTdyNayoUMqDH14zSuZKBJNqOo70DvJ7650wVZhMYUOjCMzOLKPKVw2lZ6AxNn3Tyt
	KQX5f2BTJHVUQm8mpmIK8H7/SRMT1N7hZHQ9+n/fZyapqi5dgrGJCg/Hjs4MzQzK7N//
	vSJkzyaQsBYrzsGwOciDKhe/PTpT38BDqxrYfqevMT5pNwAi9OEVpRlvWgCeyQMmk5L1
	RJ7g==
X-Gm-Message-State: AIVw112cG9vk3vlOzGCI2OrJbe29TPZI+zSUlSEXPmDIUFb4pgP5UeeU
	BUjcMEzU9V8WK/wHOkJEUBOpAXj3VZZN
X-Received: by 10.37.175.195 with SMTP id d3mr1468233ybj.196.1501773491223;
	Thu, 03 Aug 2017 08:18:11 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-2-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-2-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 15:18:00 +0000
Message-ID: <CAEaD8JMhN1VY7x5tUhUfzdCLE3wsRSSzU480PMsUuy_r9D=0xg@mail.gmail.com>
Subject: Re: [PATCH v2 01/14] arm64/efi: move EFI_PAGE definitions to
	efi/memory.h
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="089e0823d8887a65840555dae3e8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::244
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
X-List-Received-Date: Thu, 03 Aug 2017 15:18:21 -0000

--089e0823d8887a65840555dae3e8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

This assumes that all CPUs supporting EFI have 4K pages. What if some of
CPUs have other page sizes?

Le Thu, Aug 3, 2017 =C3=A0 12:07 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> The EFI page definitions and macros are generic and should not be confine=
d
> to atm64 headers - so move to efi/memory.h.
> Also add EFI_PAGE_SIZE macro.
>
> Update loader sources to reflect new header location.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/arm64/fdt.c      | 1 +
>  grub-core/loader/arm64/linux.c    | 1 +
>  grub-core/loader/arm64/xen_boot.c | 1 +
>  include/grub/arm64/fdtload.h      | 3 ---
>  include/grub/efi/memory.h         | 4 ++++
>  5 files changed, 7 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/arm64/fdt.c
> index db49cf649..bdc3a0c1f 100644
> --- a/grub-core/loader/arm64/fdt.c
> +++ b/grub-core/loader/arm64/fdt.c
> @@ -24,6 +24,7 @@
>  #include <grub/command.h>
>  #include <grub/file.h>
>  #include <grub/efi/efi.h>
> +#include <grub/efi/memory.h>
>
>  static void *loaded_fdt;
>  static void *fdt;
> diff --git a/grub-core/loader/arm64/linux.c
> b/grub-core/loader/arm64/linux.c
> index 9519d2e4d..1960d18b5 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -28,6 +28,7 @@
>  #include <grub/cpu/linux.h>
>  #include <grub/cpu/fdtload.h>
>  #include <grub/efi/efi.h>
> +#include <grub/efi/memory.h>
>  #include <grub/efi/pe32.h>
>  #include <grub/i18n.h>
>  #include <grub/lib/cmdline.h>
> diff --git a/grub-core/loader/arm64/xen_boot.c
> b/grub-core/loader/arm64/xen_boot.c
> index 27ede46ca..b7a5b17c9 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -30,6 +30,7 @@
>  #include <grub/cpu/fdtload.h>
>  #include <grub/cpu/linux.h>
>  #include <grub/efi/efi.h>
> +#include <grub/efi/memory.h>
>  #include <grub/efi/pe32.h>     /* required by struct
> xen_hypervisor_header */
>  #include <grub/i18n.h>
>  #include <grub/lib/cmdline.h>
> diff --git a/include/grub/arm64/fdtload.h b/include/grub/arm64/fdtload.h
> index 7b9ddba91..713c9424d 100644
> --- a/include/grub/arm64/fdtload.h
> +++ b/include/grub/arm64/fdtload.h
> @@ -29,7 +29,4 @@ grub_fdt_unload (void);
>  grub_err_t
>  grub_fdt_install (void);
>
> -#define GRUB_EFI_PAGE_SHIFT    12
> -#define GRUB_EFI_BYTES_TO_PAGES(bytes)   (((bytes) + 0xfff) >>
> GRUB_EFI_PAGE_SHIFT)
> -
>  #endif
> diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h
> index 20526b146..a113348ca 100644
> --- a/include/grub/efi/memory.h
> +++ b/include/grub/efi/memory.h
> @@ -22,6 +22,10 @@
>  #include <grub/err.h>
>  #include <grub/types.h>
>
> +#define GRUB_EFI_PAGE_SHIFT             12
> +#define GRUB_EFI_PAGE_SIZE              (1 << GRUB_EFI_PAGE_SHIFT)
> +#define GRUB_EFI_BYTES_TO_PAGES(bytes)  (((bytes) + 0xfff) >>
> GRUB_EFI_PAGE_SHIFT)
> +
>  #define GRUB_MMAP_REGISTER_BY_FIRMWARE  1
>
>  grub_err_t grub_machine_mmap_register (grub_uint64_t start, grub_uint64_=
t
> size,
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0823d8887a65840555dae3e8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">This assumes that all CPUs supporting EFI have 4K pages. W=
hat if some of CPUs have other page sizes?</div><br><div class=3D"gmail_quo=
te"><div dir=3D"ltr">Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:07 PM, Leif Li=
ndholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro=
.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote"=
 style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Th=
e EFI page definitions and macros are generic and should not be confined<br=
>
to atm64 headers - so move to efi/memory.h.<br>
Also add EFI_PAGE_SIZE macro.<br>
<br>
Update loader sources to reflect new header location.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/arm64/fdt.c=C2=A0 =C2=A0 =C2=A0 | 1 +<br>
=C2=A0grub-core/loader/arm64/linux.c=C2=A0 =C2=A0 | 1 +<br>
=C2=A0grub-core/loader/arm64/xen_boot.c | 1 +<br>
=C2=A0include/grub/arm64/fdtload.h=C2=A0 =C2=A0 =C2=A0 | 3 ---<br>
=C2=A0include/grub/efi/memory.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 4 ++++<b=
r>
=C2=A05 files changed, 7 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/arm64/fdt.c<br=
>
index db49cf649..bdc3a0c1f 100644<br>
--- a/grub-core/loader/arm64/fdt.c<br>
+++ b/grub-core/loader/arm64/fdt.c<br>
@@ -24,6 +24,7 @@<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/file.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/memory.h&gt;<br>
<br>
=C2=A0static void *loaded_fdt;<br>
=C2=A0static void *fdt;<br>
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.=
c<br>
index 9519d2e4d..1960d18b5 100644<br>
--- a/grub-core/loader/arm64/linux.c<br>
+++ b/grub-core/loader/arm64/linux.c<br>
@@ -28,6 +28,7 @@<br>
=C2=A0#include &lt;grub/cpu/linux.h&gt;<br>
=C2=A0#include &lt;grub/cpu/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/memory.h&gt;<br>
=C2=A0#include &lt;grub/efi/pe32.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/lib/cmdline.h&gt;<br>
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen=
_boot.c<br>
index 27ede46ca..b7a5b17c9 100644<br>
--- a/grub-core/loader/arm64/xen_boot.c<br>
+++ b/grub-core/loader/arm64/xen_boot.c<br>
@@ -30,6 +30,7 @@<br>
=C2=A0#include &lt;grub/cpu/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/cpu/linux.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/memory.h&gt;<br>
=C2=A0#include &lt;grub/efi/pe32.h&gt;=C2=A0 =C2=A0 =C2=A0/* required by st=
ruct xen_hypervisor_header */<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/lib/cmdline.h&gt;<br>
diff --git a/include/grub/arm64/fdtload.h b/include/grub/arm64/fdtload.h<br=
>
index 7b9ddba91..713c9424d 100644<br>
--- a/include/grub/arm64/fdtload.h<br>
+++ b/include/grub/arm64/fdtload.h<br>
@@ -29,7 +29,4 @@ grub_fdt_unload (void);<br>
=C2=A0grub_err_t<br>
=C2=A0grub_fdt_install (void);<br>
<br>
-#define GRUB_EFI_PAGE_SHIFT=C2=A0 =C2=A0 12<br>
-#define GRUB_EFI_BYTES_TO_PAGES(bytes)=C2=A0 =C2=A0(((bytes) + 0xfff) &gt;=
&gt; GRUB_EFI_PAGE_SHIFT)<br>
-<br>
=C2=A0#endif<br>
diff --git a/include/grub/efi/memory.h b/include/grub/efi/memory.h<br>
index 20526b146..a113348ca 100644<br>
--- a/include/grub/efi/memory.h<br>
+++ b/include/grub/efi/memory.h<br>
@@ -22,6 +22,10 @@<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
<br>
+#define GRUB_EFI_PAGE_SHIFT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A012<br>
+#define GRUB_EFI_PAGE_SIZE=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 (1 &lt;&lt; GRUB_EFI_PAGE_SHIFT)<br>
+#define GRUB_EFI_BYTES_TO_PAGES(bytes)=C2=A0 (((bytes) + 0xfff) &gt;&gt; G=
RUB_EFI_PAGE_SHIFT)<br>
+<br>
=C2=A0#define GRUB_MMAP_REGISTER_BY_FIRMWARE=C2=A0 1<br>
<br>
=C2=A0grub_err_t grub_machine_mmap_register (grub_uint64_t start, grub_uint=
64_t size,<br>
--<br>
2.11.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e0823d8887a65840555dae3e8--

