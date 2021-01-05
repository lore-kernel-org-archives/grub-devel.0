Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kwmZM-0002Hf-Kd
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2021 08:40:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39812)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kwmZK-0002H4-9j
 for grub-devel@gnu.org; Tue, 05 Jan 2021 08:40:14 -0500
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531]:46875)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1kwmZE-0000eZ-W7
 for grub-devel@gnu.org; Tue, 05 Jan 2021 08:40:14 -0500
Received: by mail-ed1-x531.google.com with SMTP id b73so31086415edf.13
 for <grub-devel@gnu.org>; Tue, 05 Jan 2021 05:40:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=G/jA4C5nbwglDrHYWzRh0uijNaxg/4MFdVPX5rfAuDM=;
 b=CFbmkIqvv2zuYxN2+0AdROyZ8E10/eeMZbKAOoGI7Ye/bjoHbYF+6TvujYy54Np9V4
 TDivcDj5tBBNrZVAAQvZNNW1QJZWQ7sCZWdth6Ic+g+n7Bl9cWeN6P8GOQzBGY+e9LNZ
 S58VL3rFigUtBgUcX82vh3RbN6J2r0dB/cCB50RiLpapz7ApumS9rYUylavMNw/cgXY6
 xiqfhEH13Qr1k02okFjjjeht2TSRsW2wcU2lh1kPZRfJ7xa8HveltVjwRfYTeKRrbRqZ
 j/XA9X3sHjybWc+1srGa8gp61m7BuXrOZb+YvWVJxjiNrHKa9efhNxkwrkrxb6wgWOka
 QVrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=G/jA4C5nbwglDrHYWzRh0uijNaxg/4MFdVPX5rfAuDM=;
 b=qey8o80i4s9G7mdD+vZFoo8iMllsRwx9oBkP6GJwauoF5eoxnTGvwf40NTxHLcyMtY
 ljv7LV9VRmzEnrRdZXXIPs3CJCgyvOZqC4C+nR7LfXDF3XEVlUM3d4ZB+gLCZRyacFY6
 1MR9E5iHnOrdNXWm9Xs0xhg1ZNZ7jyGMPyr3IAOknjj/wmE5ieeob0xaF/NF2UwQPhWW
 XTabRA0thLk1oGfbdgBMLl0AwM2D6w6JbjZE91d5OrlEnCgG8LHjl6sDXAGNtnEadtD3
 0LqA/GwQra7rJAzKSpWCybqPHWafI1ZNyC/TUyHHcptkBQxdeoBQYZSG8JiLvErWmoRU
 ceQQ==
X-Gm-Message-State: AOAM533GExjiCKEVsfzW3FcByHu3rZbTV/YrNuBIezNkNzUt75OfMBoQ
 kH70IQJs6L3bqL9+AMSdykIaGUzhvevIp3ajg1RvuhOrj2M=
X-Google-Smtp-Source: ABdhPJxyzcTFe7+xnv5/+5yfnuK0mHHY5Fydsu1QluXZIEKh1tVdAZ78dw56IgneEYRwKUfMtv7KdcQPsDgjM6RuQic=
X-Received: by 2002:a05:6402:1ad1:: with SMTP id
 ba17mr74188343edb.51.1609854006640; 
 Tue, 05 Jan 2021 05:40:06 -0800 (PST)
MIME-Version: 1.0
References: <9B5320C5-BCDE-4EEB-876B-8A0965A488FF@amazon.com>
In-Reply-To: <9B5320C5-BCDE-4EEB-876B-8A0965A488FF@amazon.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 5 Jan 2021 14:39:55 +0100
Message-ID: <CAEaD8JNUNx8vnP4nOC+zrxQ3y1-1-A-XXRMcb9V6nAUETjgWKQ@mail.gmail.com>
Subject: Re: [PATCH] Make EFI minimum heap size configurable via
 --enable-efi-min-heap-mb
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000034c41405b82758d7"
Received-SPF: pass client-ip=2a00:1450:4864:20::531;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x531.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 05 Jan 2021 13:40:14 -0000

--00000000000034c41405b82758d7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We try to avoid build time config as much as possible as it creates
slightly different binary versions and so far we've been successful.
There's only one config that changes resulting binary (besides platform
obviously). Please check why relocate is not able to process large ramdisk
instead

=D0=BF=D0=BD, 4 =D1=8F=D0=BD=D0=B2. 2021 =D0=B3., 20:35 Char, Hanson via Gr=
ub-devel <grub-devel@gnu.org>:

> When booted in UEFI mode, Grub would fail to load a ramdisk of size large=
r
> than "(total_pages >> 2)" with
>
>     "error: out of memory"
>
> (
> https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n=
616
> )
>
> This proposed patch adds a new option that can be used to specify the "EF=
I
> min heap size" in MB.  For example,
>
>     ./configure --with-platform=3Defi --target=3Dx86_64
> --enable-efi-min-heap-mb=3D600
>
> The patch has been successfully tested to load large ramdisk with size
> that would otherwise fail.
>
> Regards,
> Hanson
>
> From 9bd4220a6b0fe2d49c6aed347f5d2bbff5fb2d8d Mon Sep 17 00:00:00 2001
> From: Hanson Char <hchar@amazon.com>
> Date: Thu, 31 Dec 2020 12:49:33 -0800
> Subject: [PATCH] Make EFI minimum heap size configurable via
> --enable-efi-min-heap-mb
>
> ---
> config.h.in             |  2 ++
> configure.ac            | 18 ++++++++++++++++++
> grub-core/kern/efi/mm.c |  2 +-
> 3 files changed, 21 insertions(+), 1 deletion(-)
>
> diff --git a/config.h.in b/config.h.in
> index 9e8f9911b..413287410 100644
> --- a/config.h.in
> +++ b/config.h.in
> @@ -13,6 +13,8 @@
> #define DISK_CACHE_STATS @DISK_CACHE_STATS@
> #define BOOT_TIME_STATS @BOOT_TIME_STATS@
>
> +#define EFI_MIN_HEAP_MB @EFI_MIN_HEAP_MB@
> +
> /* We don't need those.  */
> #define MINILZO_CFG_SKIP_LZO_PTR 1
> #define MINILZO_CFG_SKIP_LZO_UTIL 1
> diff --git a/configure.ac b/configure.ac
> index 7c10a4db7..8c4bb820e 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1934,6 +1934,21 @@ AC_SUBST(HOST_CCASFLAGS)
>
> AC_SUBST(BUILD_LIBM)
>
> +#
> +# EFI minimum heap size in MB ranging from 1 to 1600.  Default is 1.
> +#
> +AC_ARG_ENABLE([efi-min-heap-mb],
> +              [AS_HELP_STRING([--enable-efi-min-heap-mb=3DSIZE_IN_MB],
> +                              [set the EFI minimum heap size in MB
> between 1 and 1600 inclusive])])
> +AS_IF([test x"$enable_efi_min_heap_mb" =3D x -o x"$enable_efi_min_heap_m=
b"
> =3D xno],
> +      [EFI_MIN_HEAP_MB=3D1],
> +      [AS_IF([test x"${enable_efi_min_heap_mb//@<:@0-9@:>@/}" !=3D x \
> +           || test "$enable_efi_min_heap_mb" -lt 1 -o
> "$enable_efi_min_heap_mb" -gt 1600],
> +             [AC_MSG_ERROR([EFI minimum heap size must be between 1 and
> 1600 inclusive])],
> +             [EFI_MIN_HEAP_MB=3D$enable_efi_min_heap_mb])])
> +
> +AC_SUBST([EFI_MIN_HEAP_MB])
> +
> #
> # Automake conditionals
> #
> @@ -2132,5 +2147,8 @@ echo "Without liblzma (no support for XZ-compressed
> mips images) ($liblzma_excus
> else
> echo "With liblzma from $LIBLZMA (support for XZ-compressed mips images)"
> fi
> +if [ x"$enable_efi_min_heap_mb" !=3D x ]; then
> +echo efi-min-heap-mb: $EFI_MIN_HEAP_MB
> +fi
> echo "*******************************************************"
> ]
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index 457772d57..ac5112b57 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -39,7 +39,7 @@
> #define MEMORY_MAP_SIZE 0x3000
>
> /* The minimum and maximum heap size for GRUB itself.  */
> -#define MIN_HEAP_SIZE  0x100000
> +#define MIN_HEAP_SIZE  (EFI_MIN_HEAP_MB * 0x100000)
> #define MAX_HEAP_SIZE   (1600 * 0x100000)
>
> static void *finish_mmap_buf =3D 0;
> --
> 2.29.2
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000034c41405b82758d7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>We try to avoid build time config as much as possibl=
e as it creates slightly different binary versions and so far we&#39;ve bee=
n successful. There&#39;s only one config that changes resulting binary (be=
sides platform obviously). Please check why relocate is not able to process=
 large ramdisk instead<br><br><div class=3D"gmail_quote"><div dir=3D"ltr" c=
lass=3D"gmail_attr">=D0=BF=D0=BD, 4 =D1=8F=D0=BD=D0=B2. 2021 =D0=B3., 20:35=
 Char, Hanson via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub=
-devel@gnu.org</a>&gt;:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">When booted=
 in UEFI mode, Grub would fail to load a ramdisk of size larger than &quot;=
(total_pages &gt;&gt; 2)&quot; with<br>
<br>
=C2=A0 =C2=A0 &quot;error: out of memory&quot;<br>
<br>
(<a href=3D"https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/=
efi/mm.c#n616" rel=3D"noreferrer noreferrer" target=3D"_blank">https://git.=
savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n616</a>)<br>
<br>
This proposed patch adds a new option that can be used to specify the &quot=
;EFI min heap size&quot; in MB.=C2=A0 For example,<br>
<br>
=C2=A0 =C2=A0 ./configure --with-platform=3Defi --target=3Dx86_64 --enable-=
efi-min-heap-mb=3D600<br>
<br>
The patch has been successfully tested to load large ramdisk with size that=
 would otherwise fail.<br>
<br>
Regards,<br>
Hanson<br>
<br>
From 9bd4220a6b0fe2d49c6aed347f5d2bbff5fb2d8d Mon Sep 17 00:00:00 2001<br>
From: Hanson Char &lt;<a href=3D"mailto:hchar@amazon.com" target=3D"_blank"=
 rel=3D"noreferrer">hchar@amazon.com</a>&gt;<br>
Date: Thu, 31 Dec 2020 12:49:33 -0800<br>
Subject: [PATCH] Make EFI minimum heap size configurable via<br>
--enable-efi-min-heap-mb<br>
<br>
---<br>
<a href=3D"http://config.h.in" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">config.h.in</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0 =
2 ++<br>
<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=3D"_bl=
ank">configure.ac</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 18 +++++++=
+++++++++++<br>
grub-core/kern/efi/mm.c |=C2=A0 2 +-<br>
3 files changed, 21 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/<a href=3D"http://config.h.in" rel=3D"noreferrer noreferrer" t=
arget=3D"_blank">config.h.in</a> b/<a href=3D"http://config.h.in" rel=3D"no=
referrer noreferrer" target=3D"_blank">config.h.in</a><br>
index 9e8f9911b..413287410 100644<br>
--- a/<a href=3D"http://config.h.in" rel=3D"noreferrer noreferrer" target=
=3D"_blank">config.h.in</a><br>
+++ b/<a href=3D"http://config.h.in" rel=3D"noreferrer noreferrer" target=
=3D"_blank">config.h.in</a><br>
@@ -13,6 +13,8 @@<br>
#define DISK_CACHE_STATS @DISK_CACHE_STATS@<br>
#define BOOT_TIME_STATS @BOOT_TIME_STATS@<br>
<br>
+#define EFI_MIN_HEAP_MB @EFI_MIN_HEAP_MB@<br>
+<br>
/* We don&#39;t need those.=C2=A0 */<br>
#define MINILZO_CFG_SKIP_LZO_PTR 1<br>
#define MINILZO_CFG_SKIP_LZO_UTIL 1<br>
diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" =
target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" rel=3D=
"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
index 7c10a4db7..8c4bb820e 100644<br>
--- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
+++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" target=
=3D"_blank">configure.ac</a><br>
@@ -1934,6 +1934,21 @@ AC_SUBST(HOST_CCASFLAGS)<br>
<br>
AC_SUBST(BUILD_LIBM)<br>
<br>
+#<br>
+# EFI minimum heap size in MB ranging from 1 to 1600.=C2=A0 Default is 1.<=
br>
+#<br>
+AC_ARG_ENABLE([efi-min-heap-mb],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [AS_HELP_STRING([--enable=
-efi-min-heap-mb=3DSIZE_IN_MB],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [set the EFI minimum heap size in MB betwee=
n 1 and 1600 inclusive])])<br>
+AS_IF([test x&quot;$enable_efi_min_heap_mb&quot; =3D x -o x&quot;$enable_e=
fi_min_heap_mb&quot; =3D xno],<br>
+=C2=A0 =C2=A0 =C2=A0 [EFI_MIN_HEAP_MB=3D1],<br>
+=C2=A0 =C2=A0 =C2=A0 [AS_IF([test x&quot;${enable_efi_min_heap_mb//@&lt;:@=
0-9@:&gt;@/}&quot; !=3D x \<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|| test &quot;$enable_efi_min_hea=
p_mb&quot; -lt 1 -o &quot;$enable_efi_min_heap_mb&quot; -gt 1600],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[AC_MSG_ERROR([EFI minimum=
 heap size must be between 1 and 1600 inclusive])],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0[EFI_MIN_HEAP_MB=3D$enable=
_efi_min_heap_mb])])<br>
+<br>
+AC_SUBST([EFI_MIN_HEAP_MB])<br>
+<br>
#<br>
# Automake conditionals<br>
#<br>
@@ -2132,5 +2147,8 @@ echo &quot;Without liblzma (no support for XZ-compres=
sed mips images) ($liblzma_excus<br>
else<br>
echo &quot;With liblzma from $LIBLZMA (support for XZ-compressed mips image=
s)&quot;<br>
fi<br>
+if [ x&quot;$enable_efi_min_heap_mb&quot; !=3D x ]; then<br>
+echo efi-min-heap-mb: $EFI_MIN_HEAP_MB<br>
+fi<br>
echo &quot;*******************************************************&quot;<br=
>
]<br>
diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c<br>
index 457772d57..ac5112b57 100644<br>
--- a/grub-core/kern/efi/mm.c<br>
+++ b/grub-core/kern/efi/mm.c<br>
@@ -39,7 +39,7 @@<br>
#define MEMORY_MAP_SIZE 0x3000<br>
<br>
/* The minimum and maximum heap size for GRUB itself.=C2=A0 */<br>
-#define MIN_HEAP_SIZE=C2=A0 0x100000<br>
+#define MIN_HEAP_SIZE=C2=A0 (EFI_MIN_HEAP_MB * 0x100000)<br>
#define MAX_HEAP_SIZE=C2=A0 =C2=A0(1600 * 0x100000)<br>
<br>
static void *finish_mmap_buf =3D 0;<br>
--<br>
2.29.2<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000034c41405b82758d7--

