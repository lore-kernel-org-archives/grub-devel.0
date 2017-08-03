Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddJ5j-0006gZ-GA
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 12:35:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49114)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddJ5f-0006e9-9N
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:35:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ddJ5d-0005Cb-QC
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:35:15 -0400
Received: from mail-yw0-x244.google.com ([2607:f8b0:4002:c05::244]:34447)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ddJ5d-0005Bl-Kd
	for grub-devel@gnu.org; Thu, 03 Aug 2017 12:35:13 -0400
Received: by mail-yw0-x244.google.com with SMTP id t139so1143615ywg.1
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 09:35:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=5744va95TzeQOEl+ck1AJW751ZP6Jv2kzhgDF9ju9bA=;
	b=G/PfSDvihDiCwTTMI2bE5uAm3l1rThd1hVTkgegJrO06O9aJdj7h2+UBdMaAIwvZsz
	k20G3vIe0CODzvm4Z//ypx6CLAR+EaB9P2DbGhRnvrFhnTCabH7s9Yg08XkrZ6nFu0Io
	m80fYVpCVEJEPQiGxcxm8+uVl/jWXj8Hz/nkllaqTixCWb/xhOQ1zXdgyVsUjvTIeWlC
	rMt2i+0NzRenpOoWDXv2JW3PTOTnHKf8YrSQvYiO4unX3F8jzXKryXpq7RO+ZAmUgay7
	Jc+Tt+pLuYE6DxWgIhwXn74TIw6dW2TjHWNDX+6zhBTWx6IB54cH+VDPeP7LSovvqsH0
	Vl/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=5744va95TzeQOEl+ck1AJW751ZP6Jv2kzhgDF9ju9bA=;
	b=NPR2fsw+EXz88TE+wtfApFWEUUxPrC7Pt0lK/s6tgyE9Koryuri8LgfBPe/VB224lJ
	M5Q/LG7P2gcx4ub1ANTR98GpK4aSTPod8pcf94WWoK+UCS47UPtWlEEve2ZXhcZ6czul
	RDoUvEdDbY2MjPuw9MWvA2bL0hewkJJbq1ex8xLCMpJDvZj5SHnMizYWtSyVR3CkUyh4
	7m23WcJxQhXN+kvyzpLY2Y1YcNo2jNvuR+S+Ncutc2wtdDlYOuijamwPvhIzItVmbUAb
	LaZVkY5fqeEw2YKPnfTEnrhPD+j9mHToATZIfcgegujuNlkt5oiEGXIumP+tNoOVK/zx
	Z1EA==
X-Gm-Message-State: AIVw110jBJLQVvD/llH5fJ4M47GQUO4ekdyvL+vNs5TUaLpcdRuwKwYB
	pqjZYlR/S2bw9T5xdmJM2bZ3WZKIoLyd
X-Received: by 10.37.175.195 with SMTP id d3mr1670622ybj.196.1501778112563;
	Thu, 03 Aug 2017 09:35:12 -0700 (PDT)
MIME-Version: 1.0
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-8-leif.lindholm@linaro.org>
In-Reply-To: <20170803100432.29913-8-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 03 Aug 2017 16:35:02 +0000
Message-ID: <CAEaD8JMts3kGKgTx1EMtmg1RoOm_xUf5qzbWAS0NzK1HmhLReg@mail.gmail.com>
Subject: Re: [PATCH v2 07/14] efi: Add GRUB_PE32_MAGIC definition
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Content-Type: multipart/alternative; boundary="089e0823d888ee636d0555dbf6d4"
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
X-List-Received-Date: Thu, 03 Aug 2017 16:35:17 -0000

--089e0823d888ee636d0555dbf6d4
Content-Type: text/plain; charset="UTF-8"

LGTM

On Thu, Aug 3, 2017, 12:09 Leif Lindholm <leif.lindholm@linaro.org> wrote:

> Add a generic GRUB_PE32_MAGIC definition for the PE 'MZ' tag and delete
> the existing one in arm64/linux.h.
>
> Update arm64 Linux loader to use this new definition.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> ---
>  grub-core/loader/arm64/linux.c | 2 +-
>  include/grub/arm64/linux.h     | 2 --
>  include/grub/efi/pe32.h        | 2 ++
>  3 files changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/loader/arm64/linux.c
> b/grub-core/loader/arm64/linux.c
> index cac94d53d..57ee43fac 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -53,7 +53,7 @@ grub_arm64_uefi_check_image (struct
> grub_arm64_linux_kernel_header * lh)
>    if (lh->magic != GRUB_ARM64_LINUX_MAGIC)
>      return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
>
> -  if ((lh->code0 & 0xffff) != GRUB_EFI_PE_MAGIC)
> +  if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
>      return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>                        N_("plain image kernel not supported - rebuild with
> CONFIG_(U)EFI_STUB enabled"));
>
> diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
> index 1ea23696e..a981df5d1 100644
> --- a/include/grub/arm64/linux.h
> +++ b/include/grub/arm64/linux.h
> @@ -23,8 +23,6 @@
>
>  #define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* 'ARM\x64' */
>
> -#define GRUB_EFI_PE_MAGIC      0x5A4D
> -
>  /* From linux/Documentation/arm64/booting.txt */
>  struct grub_arm64_linux_kernel_header
>  {
> diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
> index f79c36c02..7d44732d2 100644
> --- a/include/grub/efi/pe32.h
> +++ b/include/grub/efi/pe32.h
> @@ -45,6 +45,8 @@
>
>  #define GRUB_PE32_MSDOS_STUB_SIZE      0x80
>
> +#define GRUB_PE32_MAGIC                        0x5a4d
> +
>  /* According to the spec, the minimal alignment is 512 bytes...
>     But some examples (such as EFI drivers in the Intel
>     Sample Implementation) use 32 bytes (0x20) instead, and it seems
> --
> 2.11.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e0823d888ee636d0555dbf6d4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Aug 3, 2017=
, 12:09 Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">leif.=
lindholm@linaro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
Add a generic GRUB_PE32_MAGIC definition for the PE &#39;MZ&#39; tag and de=
lete<br>
the existing one in arm64/linux.h.<br>
<br>
Update arm64 Linux loader to use this new definition.<br>
<br>
Signed-off-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org=
" target=3D"_blank">leif.lindholm@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/arm64/linux.c | 2 +-<br>
=C2=A0include/grub/arm64/linux.h=C2=A0 =C2=A0 =C2=A0| 2 --<br>
=C2=A0include/grub/efi/pe32.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 | 2 ++<br>
=C2=A03 files changed, 3 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.=
c<br>
index cac94d53d..57ee43fac 100644<br>
--- a/grub-core/loader/arm64/linux.c<br>
+++ b/grub-core/loader/arm64/linux.c<br>
@@ -53,7 +53,7 @@ grub_arm64_uefi_check_image (struct grub_arm64_linux_kern=
el_header * lh)<br>
=C2=A0 =C2=A0if (lh-&gt;magic !=3D GRUB_ARM64_LINUX_MAGIC)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error(GRUB_ERR_BAD_OS, &quot;invalid magic =
number&quot;);<br>
<br>
-=C2=A0 if ((lh-&gt;code0 &amp; 0xffff) !=3D GRUB_EFI_PE_MAGIC)<br>
+=C2=A0 if ((lh-&gt;code0 &amp; 0xffff) !=3D GRUB_PE32_MAGIC)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0N_(&quot;plain image kernel not supported - rebuild with CONFIG_(=
U)EFI_STUB enabled&quot;));<br>
<br>
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h<br>
index 1ea23696e..a981df5d1 100644<br>
--- a/include/grub/arm64/linux.h<br>
+++ b/include/grub/arm64/linux.h<br>
@@ -23,8 +23,6 @@<br>
<br>
=C2=A0#define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* &#39;ARM\x64&#39; */<br>
<br>
-#define GRUB_EFI_PE_MAGIC=C2=A0 =C2=A0 =C2=A0 0x5A4D<br>
-<br>
=C2=A0/* From linux/Documentation/arm64/booting.txt */<br>
=C2=A0struct grub_arm64_linux_kernel_header<br>
=C2=A0{<br>
diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h<br>
index f79c36c02..7d44732d2 100644<br>
--- a/include/grub/efi/pe32.h<br>
+++ b/include/grub/efi/pe32.h<br>
@@ -45,6 +45,8 @@<br>
<br>
=C2=A0#define GRUB_PE32_MSDOS_STUB_SIZE=C2=A0 =C2=A0 =C2=A0 0x80<br>
<br>
+#define GRUB_PE32_MAGIC=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0x5a4d<br>
+<br>
=C2=A0/* According to the spec, the minimal alignment is 512 bytes...<br>
=C2=A0 =C2=A0 But some examples (such as EFI drivers in the Intel<br>
=C2=A0 =C2=A0 Sample Implementation) use 32 bytes (0x20) instead, and it se=
ems<br>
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

--089e0823d888ee636d0555dbf6d4--

