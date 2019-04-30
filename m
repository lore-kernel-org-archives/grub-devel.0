Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hLONd-0006Lt-8Q
	for mharc-grub-devel@gnu.org; Tue, 30 Apr 2019 04:44:49 -0400
Received: from eggs.gnu.org ([209.51.188.92]:46747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hLONY-0006Km-Kf
	for grub-devel@gnu.org; Tue, 30 Apr 2019 04:44:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hLONS-0002rd-Q2
	for grub-devel@gnu.org; Tue, 30 Apr 2019 04:44:41 -0400
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535]:43549)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hLONO-0002pK-Jr
	for grub-devel@gnu.org; Tue, 30 Apr 2019 04:44:35 -0400
Received: by mail-ed1-x535.google.com with SMTP id j20so11535545edq.10
	for <grub-devel@gnu.org>; Tue, 30 Apr 2019 01:44:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=TMWDOMv/iZ1+7hZoBUoh3WSl2aQhdSmy8uObDL/v6CI=;
	b=YrSiDDepq6dM8t061lnJIcb4zbbyRpGbgMy3k5DByOTTUuc543FH8DuJUaJ3RtUuu3
	BcqT57nxvPRtppP/R0epobVDT7qo+x0NOF3uYp56zmoK4qIt0cqiiIuoVAD3sDLzMqmN
	Rt+kFqxbh0nysgcIEhoeaMnXh6loZpPt11mz55doTObLMsOhu2Ik9yhaSfkZZLdTpUIE
	4Mfd+SXy3juPkxxg/OPHq1pJz8hpMOXOT3xccu1XbKbWkpSZnslmEtyMlZE0r0zqWVFo
	fsbErcjDhUTv/9FcjZhFCdl9GZWU2psaWv3R7ee9FP7abK+rvWeDYwWQeyGCIPrEnH6n
	6yYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=TMWDOMv/iZ1+7hZoBUoh3WSl2aQhdSmy8uObDL/v6CI=;
	b=N149k40N8++CA6y6FUxzNh8mjuKzlHXwO1Lc722Pam3gHCcMWJANqqwf0LbWx6GuPT
	/XDZroJH2nNUX+yJJB4O/fmjXnTneTupWPQ94b2tyBbtNPRaHbsCTjvNkbIu3rRCBmvA
	1j2rmU3IhupIfe3dGHowUGTyowxWHNm0wUUL9s0WWHqA84hpI0oUWOBcBDFf9QJsN1/D
	MrzIBaVgFdFIMTc8zt5l9h8oJd77Z0OctAtOl/3zvkafBvbsl7u/qhDbqT3fajg/9IX5
	vlbvwm6U2jttojTMkmMXBIj2b/KhoD2gB1Z/nThXBSGJSKSMklL0du/Nxzgp4eWfs0aG
	/x1Q==
X-Gm-Message-State: APjAAAW5Bglr+Z4TEqpQ9tdvll60o5NtNeM2jbNQI5xJINzDBaMl5WuF
	vcP9Pykh6NZ5GG4YtuO+MDkuq3chZ4iU4f3+IC/lTdG8
X-Google-Smtp-Source: APXvYqxN5+kMjqOfqmyGVbO/z4Zm07eaVlcpdWS/9Fqm8i8w5SSlA24NTQmJtGT9Px2sgJcrUFd+hMdX6yFW+z6TSQU=
X-Received: by 2002:a50:bd85:: with SMTP id y5mr42240876edh.112.1556613870791; 
	Tue, 30 Apr 2019 01:44:30 -0700 (PDT)
MIME-Version: 1.0
References: <20190430001217.19304-1-agraf@csgraf.de>
In-Reply-To: <20190430001217.19304-1-agraf@csgraf.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 30 Apr 2019 18:44:18 +1000
Message-ID: <CAEaD8JNoq0ah2RxoQ1Mkod7vQaLhSqpxPbNmmfkjd+a_iQjDBA@mail.gmail.com>
Subject: Re: [PATCH] arm: Move trampolines into code section
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000d230b40587bb688f"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::535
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
X-List-Received-Date: Tue, 30 Apr 2019 08:44:46 -0000

--000000000000d230b40587bb688f
Content-Type: text/plain; charset="UTF-8"

LGTM

On Tue, 30 Apr 2019, 10:12 Alexander Graf, <agraf@csgraf.de> wrote:

> When creating T32->A32 transition jumps, the relocation code in grub
> will generate trampolines. These trampolines live in the .data section
> of our PE binary which means they are not marked as executable.
>
> This misbehavior was unmasked by commit a51f953f4ee87 ("mkimage: Align
> efi sections on 4k boundary") which made the X/NX boundary more obvious
> because everything became page aligned.
>
> To put things into proper order, let's move the arm trampolines into the
> .text section instead. That way everyone knows they are executable.
>
> Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> Reported-by: Julien ROBIN <julien.robin28@free.fr>
> Reported-by: Leif Lindholm <leif.lindholm@linaro.org>
>
> Signed-off-by: Alexander Graf <agraf@csgraf.de>
> ---
>  util/grub-mkimagexx.c | 29 +++++++++++++----------------
>  1 file changed, 13 insertions(+), 16 deletions(-)
>
> diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c
> index 2059890c3..af23fae52 100644
> --- a/util/grub-mkimagexx.c
> +++ b/util/grub-mkimagexx.c
> @@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char
> *kernel_path,
>           }
>        }
>
> -  layout->kernel_size = ALIGN_UP (layout->kernel_size +
> image_target->vaddr_offset,
> -                             image_target->section_align)
> -    - image_target->vaddr_offset;
> -  layout->exec_size = layout->kernel_size;
> -
> -  /* .data */
> -  for (i = 0, s = smd->sections;
> -       i < smd->num_sections;
> -       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> -    if (SUFFIX (is_data_section) (s, image_target))
> -      layout->kernel_size = SUFFIX (put_section) (s, i,
> layout->kernel_size, smd,
> -                                                 image_target);
> -
>  #ifdef MKIMAGE_ELF32
>    if (image_target->elf_target == EM_ARM)
>      {
>        grub_size_t tramp;
> -      layout->kernel_size = ALIGN_UP (layout->kernel_size +
> image_target->vaddr_offset,
> -                                     image_target->section_align) -
> image_target->vaddr_offset;
>
>        layout->kernel_size = ALIGN_UP (layout->kernel_size, 16);
>
> @@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char
> *kernel_path,
>                                        smd->num_sections, image_target);
>
>        layout->tramp_off = layout->kernel_size;
> -      layout->kernel_size += ALIGN_UP (tramp, 16);
>      }
>  #endif
>
> +  layout->kernel_size = ALIGN_UP (layout->kernel_size +
> image_target->vaddr_offset,
> +                             image_target->section_align)
> +    - image_target->vaddr_offset;
> +  layout->exec_size = layout->kernel_size;
> +
> +  /* .data */
> +  for (i = 0, s = smd->sections;
> +       i < smd->num_sections;
> +       i++, s = (Elf_Shdr *) ((char *) s + smd->section_entsize))
> +    if (SUFFIX (is_data_section) (s, image_target))
> +      layout->kernel_size = SUFFIX (put_section) (s, i,
> layout->kernel_size, smd,
> +                                                 image_target);
> +
>    layout->bss_start = layout->kernel_size;
>    layout->end = layout->kernel_size;
>
> --
> 2.16.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d230b40587bb688f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">LGTM</div><br><div class=3D"gmail_quote"><div dir=3D"ltr"=
 class=3D"gmail_attr">On Tue, 30 Apr 2019, 10:12 Alexander Graf, &lt;<a hre=
f=3D"mailto:agraf@csgraf.de">agraf@csgraf.de</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">When creating T32-&gt;A32 transition jumps, the re=
location code in grub<br>
will generate trampolines. These trampolines live in the .data section<br>
of our PE binary which means they are not marked as executable.<br>
<br>
This misbehavior was unmasked by commit a51f953f4ee87 (&quot;mkimage: Align=
<br>
efi sections on 4k boundary&quot;) which made the X/NX boundary more obviou=
s<br>
because everything became page aligned.<br>
<br>
To put things into proper order, let&#39;s move the arm trampolines into th=
e<br>
.text section instead. That way everyone knows they are executable.<br>
<br>
Fixes: a51f953f4ee87 (&quot;mkimage: Align efi sections on 4k boundary&quot=
;)<br>
Reported-by: Julien ROBIN &lt;<a href=3D"mailto:julien.robin28@free.fr" tar=
get=3D"_blank" rel=3D"noreferrer">julien.robin28@free.fr</a>&gt;<br>
Reported-by: Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org" =
target=3D"_blank" rel=3D"noreferrer">leif.lindholm@linaro.org</a>&gt;<br>
<br>
Signed-off-by: Alexander Graf &lt;<a href=3D"mailto:agraf@csgraf.de" target=
=3D"_blank" rel=3D"noreferrer">agraf@csgraf.de</a>&gt;<br>
---<br>
=C2=A0util/grub-mkimagexx.c | 29 +++++++++++++----------------<br>
=C2=A01 file changed, 13 insertions(+), 16 deletions(-)<br>
<br>
diff --git a/util/grub-mkimagexx.c b/util/grub-mkimagexx.c<br>
index 2059890c3..af23fae52 100644<br>
--- a/util/grub-mkimagexx.c<br>
+++ b/util/grub-mkimagexx.c<br>
@@ -2197,25 +2197,10 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *=
kernel_path,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;kernel_size + image=
_target-&gt;vaddr_offset,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_target-&gt;section_align)<br>
-=C2=A0 =C2=A0 - image_target-&gt;vaddr_offset;<br>
-=C2=A0 layout-&gt;exec_size =3D layout-&gt;kernel_size;<br>
-<br>
-=C2=A0 /* .data */<br>
-=C2=A0 for (i =3D 0, s =3D smd-&gt;sections;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0i &lt; smd-&gt;num_sections;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0i++, s =3D (Elf_Shdr *) ((char *) s + smd-&gt;s=
ection_entsize))<br>
-=C2=A0 =C2=A0 if (SUFFIX (is_data_section) (s, image_target))<br>
-=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D SUFFIX (put_section) (s, i=
, layout-&gt;kernel_size, smd,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0image_target);<br>
-<br>
=C2=A0#ifdef MKIMAGE_ELF32<br>
=C2=A0 =C2=A0if (image_target-&gt;elf_target =3D=3D EM_ARM)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_size_t tramp;<br>
-=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;kerne=
l_size + image_target-&gt;vaddr_offset,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_target-&gt=
;section_align) - image_target-&gt;vaddr_offset;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;=
kernel_size, 16);<br>
<br>
@@ -2223,10 +2208,22 @@ SUFFIX (locate_sections) (Elf_Ehdr *e, const char *=
kernel_path,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0smd-&gt;n=
um_sections, image_target);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0layout-&gt;tramp_off =3D layout-&gt;kernel_size;=
<br>
-=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size +=3D ALIGN_UP (tramp, 16);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0#endif<br>
<br>
+=C2=A0 layout-&gt;kernel_size =3D ALIGN_UP (layout-&gt;kernel_size + image=
_target-&gt;vaddr_offset,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0image_target-&gt;section_align)<br>
+=C2=A0 =C2=A0 - image_target-&gt;vaddr_offset;<br>
+=C2=A0 layout-&gt;exec_size =3D layout-&gt;kernel_size;<br>
+<br>
+=C2=A0 /* .data */<br>
+=C2=A0 for (i =3D 0, s =3D smd-&gt;sections;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0i &lt; smd-&gt;num_sections;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0i++, s =3D (Elf_Shdr *) ((char *) s + smd-&gt;s=
ection_entsize))<br>
+=C2=A0 =C2=A0 if (SUFFIX (is_data_section) (s, image_target))<br>
+=C2=A0 =C2=A0 =C2=A0 layout-&gt;kernel_size =3D SUFFIX (put_section) (s, i=
, layout-&gt;kernel_size, smd,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0image_target);<br>
+<br>
=C2=A0 =C2=A0layout-&gt;bss_start =3D layout-&gt;kernel_size;<br>
=C2=A0 =C2=A0layout-&gt;end =3D layout-&gt;kernel_size;<br>
<br>
-- <br>
2.16.4<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000d230b40587bb688f--

