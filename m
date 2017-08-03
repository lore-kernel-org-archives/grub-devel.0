Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddIDR-0008TK-IP
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 11:39:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55009)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddIDO-0008RZ-9S
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:39:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddIDM-00089X-OY
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:39:10 -0400
Received: from mail-yw0-x241.google.com ([2607:f8b0:4002:c05::241]:36601)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddIDM-00089D-IU
	for grub-devel@gnu.org; Thu, 03 Aug 2017 11:39:08 -0400
Received: by mail-yw0-x241.google.com with SMTP id n83so1044719ywn.3
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 08:39:08 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=IqKCUImeU1zwbM7GKkZ2F0Q3NPV+35Ry2M48DU8tm8E=;
	b=AOaUxovBRn3EMijUycmJatOqYNavqdQYLWaw7AXTvZ5lJFSGijLm1rIWhZfqgPVg3N
	Vo0AoIYgxljPzU70XNMLWPd52qxzwkjxO5URdGapUxs7ul/vLfPUHpfmuT0wIzwtenxJ
	gUsXfXISu5ytTZqlM2JPU4BaccOXV+n6NH8LPMXKKB8YEqJ4bsipxzbMZvZw7Al/YWoQ
	I3f+mQuOUWYdyVfSz686Aoo2F93QfU40zufcFu7t48tNERsX3mFD20KsM3f6JiTM17qM
	9vj+Rq9zG/6pbcqJB6aQzeSj+CAUEhbRX+ehIhFZpFq8Lr9YapE0nCe14xP0aIgLPZ11
	6/zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=IqKCUImeU1zwbM7GKkZ2F0Q3NPV+35Ry2M48DU8tm8E=;
	b=BJTDlLMBa5kDOUyFCrpEv0SVgFewugEzCy0UGTyT1yELJFb7GcYuX8TV8uvyt6WHGe
	DCx8Tt1QEqJi6eYyVaaZjDU+qMi7tWyPO2EMoeEfGz0PO0t9t3kXXE4IElTtJxHO9pgu
	XDyWYoryEMQGF+Y2DuMD2e62De0RpeBgJOf9t5Cuz54U5LH3+OGCthDQrOr4/crYeb9E
	KX9vUBM2UN9dKn7L3jJgC7ePGBUefgQyj7zZiPtd1+wlKnRzQi3pMw2ewpVzyAt4LLR2
	rtUQE0dB3nDWQ8oC3xTh2Xhp7+ASXD0asKIwSy+vKevMn2bYuaPloWtp1oBRlxIp+YNP
	47gg==
X-Gm-Message-State: AIVw113ubntPIpKPym3D2TuzqE/fvAUCx8FvpKgRyDM3cKyKupPdVQlo
	V/QniKzWH6U9sZ6OqwaZmPvqCE+BdC/g
X-Received: by 10.129.201.2 with SMTP id o2mr1480371ywi.98.1501774747468; Thu,
	03 Aug 2017 08:39:07 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-7-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-7-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 15:38:57 +0000
Message-ID: <CAEaD8JMmYbMJPi_jqvme_EWBZgGnbZH8jaWsir+xX-a4N+pJ-Q@mail.gmail.com>
Subject: Re: [PATCH v2 06/14] efi: move fdt helper library
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="089e0821ead85b24f00555db2e5e"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::241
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
X-List-Received-Date: Thu, 03 Aug 2017 15:39:12 -0000

--089e0821ead85b24f00555db2e5e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

Le Thu, Aug 3, 2017 =C3=A0 12:10 PM, Leif Lindholm <leif.lindholm@linaro.or=
g> a
=C3=A9crit :

> There is nothing ARM64 (or even ARM) specific about the efi fdt helper
> library, which is used for locating or overriding a firmware-provided
> devicetree in a UEFI system - so move it to loader/efi for reuse.
>
> Move the fdtload.h include file to grub/efi and update path to
> efi/fdtload.h in source code referring to it.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/Makefile.core.def           | 2 +-
>  grub-core/loader/arm64/linux.c        | 2 +-
>  grub-core/loader/arm64/xen_boot.c     | 2 +-
>  grub-core/loader/{arm64 =3D> efi}/fdt.c | 2 +-
>  include/grub/{arm64 =3D> efi}/fdtload.h | 0
>  5 files changed, 4 insertions(+), 4 deletions(-)
>  rename grub-core/loader/{arm64 =3D> efi}/fdt.c (99%)
>  rename include/grub/{arm64 =3D> efi}/fdtload.h (100%)
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 1d86bd22e..a65c27f7f 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -1707,7 +1707,7 @@ module =3D {
>
>  module =3D {
>    name =3D fdt;
> -  arm64 =3D loader/arm64/fdt.c;
> +  arm64 =3D loader/efi/fdt.c;
>    common =3D lib/fdt.c;
>    enable =3D fdt;
>  };
> diff --git a/grub-core/loader/arm64/linux.c
> b/grub-core/loader/arm64/linux.c
> index 1960d18b5..cac94d53d 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -26,8 +26,8 @@
>  #include <grub/mm.h>
>  #include <grub/types.h>
>  #include <grub/cpu/linux.h>
> -#include <grub/cpu/fdtload.h>
>  #include <grub/efi/efi.h>
> +#include <grub/efi/fdtload.h>
>  #include <grub/efi/memory.h>
>  #include <grub/efi/pe32.h>
>  #include <grub/i18n.h>
> diff --git a/grub-core/loader/arm64/xen_boot.c
> b/grub-core/loader/arm64/xen_boot.c
> index b7a5b17c9..d092a53ed 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -27,9 +27,9 @@
>  #include <grub/misc.h>
>  #include <grub/mm.h>
>  #include <grub/types.h>
> -#include <grub/cpu/fdtload.h>
>  #include <grub/cpu/linux.h>
>  #include <grub/efi/efi.h>
> +#include <grub/efi/fdtload.h>
>  #include <grub/efi/memory.h>
>  #include <grub/efi/pe32.h>     /* required by struct
> xen_hypervisor_header */
>  #include <grub/i18n.h>
> diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/efi/fdt.c
> similarity index 99%
> rename from grub-core/loader/arm64/fdt.c
> rename to grub-core/loader/efi/fdt.c
> index bdc3a0c1f..9715afee0 100644
> --- a/grub-core/loader/arm64/fdt.c
> +++ b/grub-core/loader/efi/fdt.c
> @@ -18,12 +18,12 @@
>
>  #include <grub/fdt.h>
>  #include <grub/mm.h>
> -#include <grub/cpu/fdtload.h>
>  #include <grub/err.h>
>  #include <grub/dl.h>
>  #include <grub/command.h>
>  #include <grub/file.h>
>  #include <grub/efi/efi.h>
> +#include <grub/efi/fdtload.h>
>  #include <grub/efi/memory.h>
>
>  static void *loaded_fdt;
> diff --git a/include/grub/arm64/fdtload.h b/include/grub/efi/fdtload.h
> similarity index 100%
> rename from include/grub/arm64/fdtload.h
> rename to include/grub/efi/fdtload.h
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0821ead85b24f00555db2e5e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr">=
Le=C2=A0Thu, Aug 3, 2017 =C3=A0=C2=A012:10 PM, Leif Lindholm &lt;<a href=3D=
"mailto:leif.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; a =C3=A9=
crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">There is nothing ARM64 =
(or even ARM) specific about the efi fdt helper<br>
library, which is used for locating or overriding a firmware-provided<br>
devicetree in a UEFI system - so move it to loader/efi for reuse.<br>
<br>
Move the fdtload.h include file to grub/efi and update path to<br>
efi/fdtload.h in source code referring to it.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=
 2 +-<br>
=C2=A0grub-core/loader/arm64/linux.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 +-<br>
=C2=A0grub-core/loader/arm64/xen_boot.c=C2=A0 =C2=A0 =C2=A0| 2 +-<br>
=C2=A0grub-core/loader/{arm64 =3D&gt; efi}/fdt.c | 2 +-<br>
=C2=A0include/grub/{arm64 =3D&gt; efi}/fdtload.h | 0<br>
=C2=A05 files changed, 4 insertions(+), 4 deletions(-)<br>
=C2=A0rename grub-core/loader/{arm64 =3D&gt; efi}/fdt.c (99%)<br>
=C2=A0rename include/grub/{arm64 =3D&gt; efi}/fdtload.h (100%)<br>
<br>
diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def<br>
index 1d86bd22e..a65c27f7f 100644<br>
--- a/grub-core/Makefile.core.def<br>
+++ b/grub-core/Makefile.core.def<br>
@@ -1707,7 +1707,7 @@ module =3D {<br>
<br>
=C2=A0module =3D {<br>
=C2=A0 =C2=A0name =3D fdt;<br>
-=C2=A0 arm64 =3D loader/arm64/fdt.c;<br>
+=C2=A0 arm64 =3D loader/efi/fdt.c;<br>
=C2=A0 =C2=A0common =3D lib/fdt.c;<br>
=C2=A0 =C2=A0enable =3D fdt;<br>
=C2=A0};<br>
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.=
c<br>
index 1960d18b5..cac94d53d 100644<br>
--- a/grub-core/loader/arm64/linux.c<br>
+++ b/grub-core/loader/arm64/linux.c<br>
@@ -26,8 +26,8 @@<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
=C2=A0#include &lt;grub/cpu/linux.h&gt;<br>
-#include &lt;grub/cpu/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/efi/memory.h&gt;<br>
=C2=A0#include &lt;grub/efi/pe32.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen=
_boot.c<br>
index b7a5b17c9..d092a53ed 100644<br>
--- a/grub-core/loader/arm64/xen_boot.c<br>
+++ b/grub-core/loader/arm64/xen_boot.c<br>
@@ -27,9 +27,9 @@<br>
=C2=A0#include &lt;grub/misc.h&gt;<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
=C2=A0#include &lt;grub/types.h&gt;<br>
-#include &lt;grub/cpu/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/cpu/linux.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/efi/memory.h&gt;<br>
=C2=A0#include &lt;grub/efi/pe32.h&gt;=C2=A0 =C2=A0 =C2=A0/* required by st=
ruct xen_hypervisor_header */<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
diff --git a/grub-core/loader/arm64/fdt.c b/grub-core/loader/efi/fdt.c<br>
similarity index 99%<br>
rename from grub-core/loader/arm64/fdt.c<br>
rename to grub-core/loader/efi/fdt.c<br>
index bdc3a0c1f..9715afee0 100644<br>
--- a/grub-core/loader/arm64/fdt.c<br>
+++ b/grub-core/loader/efi/fdt.c<br>
@@ -18,12 +18,12 @@<br>
<br>
=C2=A0#include &lt;grub/fdt.h&gt;<br>
=C2=A0#include &lt;grub/mm.h&gt;<br>
-#include &lt;grub/cpu/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/file.h&gt;<br>
=C2=A0#include &lt;grub/efi/efi.h&gt;<br>
+#include &lt;grub/efi/fdtload.h&gt;<br>
=C2=A0#include &lt;grub/efi/memory.h&gt;<br>
<br>
=C2=A0static void *loaded_fdt;<br>
diff --git a/include/grub/arm64/fdtload.h b/include/grub/efi/fdtload.h<br>
similarity index 100%<br>
rename from include/grub/arm64/fdtload.h<br>
rename to include/grub/efi/fdtload.h<br>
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

--089e0821ead85b24f00555db2e5e--

