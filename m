Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osg04-0003w6-7N
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 02:59:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1osg02-0003vn-0q
 for grub-devel@gnu.org; Wed, 09 Nov 2022 02:59:54 -0500
Received: from mail-lf1-x130.google.com ([2a00:1450:4864:20::130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1osfzz-0006P3-AR
 for grub-devel@gnu.org; Wed, 09 Nov 2022 02:59:53 -0500
Received: by mail-lf1-x130.google.com with SMTP id r12so24525154lfp.1
 for <grub-devel@gnu.org>; Tue, 08 Nov 2022 23:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Io8OZ2NRa24q9u8bYpKshTmoTkPKgjvmtB8xVLnqYlg=;
 b=Z1ndoLnBoXQrSznOY5gwE2AkAbMm5UrBbutxjbIubtIGquL09bwJB90hogZIk5MZVK
 VLENE0UX3ba43fOrDwJAmg7dgzHchXdcGqVWsLFPXU81F8CCEvmyPPcCIOySTOT1uOS7
 IE+BZA3pgdUcynVibn68Ap3QbkRDWlN9+j+4KGp8sNQjCIe/puKBGp4dgXFQtlfyR4RR
 exfgJRYkR0IOUPlB64OMjNaGr1zXsS1Q5n0i32LvpQabG8PTUJ1tbT7pY8V92OQW+lY2
 pC8u98CWOhobTGQCn/BfaMeA24XOjpC7sVIsX6TjAV0ggdMFKm1wmqb0/8OTIO/DoqCn
 16/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Io8OZ2NRa24q9u8bYpKshTmoTkPKgjvmtB8xVLnqYlg=;
 b=gps1gs63aGMZXisHXu8Z0LUr5FvFJGFMUydPXQ8/HK0FzVH7HHqc0UrZvVGlW/uUZ0
 wSE8EMcjwbje+btU+heic3o4uIzGRT9vb5KL9Jh7JZH0G7y1Nxbui3T4vh0CWFEshG3J
 VuB04Y3dmSJn8AyBU58dI5XMNDdGQ/tyg+Y5vfRmVW4E5QbSR0Sez97oWbbcCcy9W3tk
 g+CCJO8foUqFe/zs09k6thW9t8Pmumwhi9A87bS9b9SC40mNRyy4P1OKYcuKYrv6u7rA
 2D+fO6sSOkacjp3mYO0/FTkFngDLn72gJtl6DWQugVgiMfuQC7bidNKOWJXjyiXRtzlV
 BNng==
X-Gm-Message-State: ACrzQf2qO+WUqKgACnF/SiRPBmyJbPlTNjj/0hZSsmsc/IVAJGBaMvxr
 CIGgN3bMBZXbDjgFzg1I3QKSuXV6nPnxiSXLwi5/Zg==
X-Google-Smtp-Source: AMsMyM4hHt23XP+/mcmX03YkAUcLmhQtSYhomLvHuEPeOrcBz7BratDDmICmIaulQ2ywjnvxeJFDhSsSp2pMIpkzfFc=
X-Received: by 2002:a05:6512:3056:b0:4a2:5304:570c with SMTP id
 b22-20020a056512305600b004a25304570cmr19106318lfb.267.1667980789139; Tue, 08
 Nov 2022 23:59:49 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
In-Reply-To: <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
From: Atish Kumar Patra <atishp@rivosinc.com>
Date: Tue, 8 Nov 2022 23:59:38 -0800
Message-ID: <CAHBxVyHP67U0MyyvLgb+EbxtPmUu5XNqygD4+1LoVVMLuS00-w@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ardb@kernel.org>, 
 Fu Wei <tekkamanninja@gmail.com>, Leif Lindholm <quic_llindhol@quicinc.com>, 
 Nikita Ermakov <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: multipart/alternative; boundary="0000000000006de75105ed050a6b"
Received-SPF: pass client-ip=2a00:1450:4864:20::130;
 envelope-from=atishp@rivosinc.com; helo=mail-lf1-x130.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 09 Nov 2022 07:59:54 -0000

--0000000000006de75105ed050a6b
Content-Type: text/plain; charset="UTF-8"

On Tue, Nov 8, 2022 at 7:56 AM Daniel Kiper <dkiper@net-space.pl> wrote:

> On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
> > Update the RISC-V Linux kernel image headers as per the current header.
> >
> > Reference:
> > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
> >
> > 474efecb65dc: ("riscv: modify the Image header to improve compatibility
> with the ARM64 header")
>
> The latest commit which updates Documentation/riscv/boot-image-header.rst
> is
> 1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).
>
>
Yes. I was pointing out the commit the image header was actually modified.
I will modify the commit text to reflect the latest commit for the
documentation as you suggested.


> > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > Signed-off-by: Atish Patra <atishp@rivosinc.com>
>
> The order of these lines should be reversed...
>
>
Sure. Will do.


> > ---
> >  include/grub/riscv32/linux.h | 19 ++++++++++---------
> >  include/grub/riscv64/linux.h | 19 +++++++++++--------
> >  2 files changed, 21 insertions(+), 17 deletions(-)
> >
> > diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux.h
> > index 512b777c8a41..a884d4f4760c 100644
> > --- a/include/grub/riscv32/linux.h
> > +++ b/include/grub/riscv32/linux.h
> > @@ -19,21 +19,22 @@
> >  #ifndef GRUB_RISCV32_LINUX_HEADER
> >  #define GRUB_RISCV32_LINUX_HEADER 1
> >
> > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > -
> > -/* From linux/Documentation/riscv/booting.txt */
> > +/* From linux/Documentation/riscv/boot-image-header.rst */
> >  struct linux_riscv_kernel_header
> >  {
> >    grub_uint32_t code0;               /* Executable code */
> >    grub_uint32_t code1;               /* Executable code */
> > -  grub_uint64_t text_offset; /* Image load offset */
> > -  grub_uint64_t res0;                /* reserved */
> > -  grub_uint64_t res1;                /* reserved */
> > +  grub_uint64_t text_offset; /* Image load offset, little endian */
> > +  grub_uint64_t image_size;  /* Effective Image size, little endian */
> > +  grub_uint64_t flags;               /* kernel flags, little endian */
> > +  grub_uint32_t version;     /* Version of this header */
> > +  grub_uint32_t res1;                /* reserved */
> >    grub_uint64_t res2;                /* reserved */
> > -  grub_uint64_t res3;                /* reserved */
> > -  grub_uint64_t res4;                /* reserved */
> > -  grub_uint32_t magic;               /* Magic number, little endian,
> "RSCV" */
> > +  grub_uint64_t magic;               /* magic (RISC-V specifc,
> deprecated)*/
> > +  grub_uint32_t magic2;              /* Magic number 2 (to match the
> ARM64 'magic' field pos) */
> >    grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
>
> I can agree that hdr_offset makes more sense but
> Documentation/riscv/boot-image-header.rst names this member as res3.
> So, I would rename hdr_offset to res3 too. Or fix
> Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> preferred, explain in the commit message why you do not rename this
> member and add to the comment that this member is named res3 in the
> documentation.
>
> > +
> > +  struct grub_pe_image_header pe_image_header;
>
> This struct should not be part of linux_riscv_kernel_header struct.
> Please take a look at the commit 6d7bb89ef (efi: Move MS-DOS stub out of
> generic PE header definition). And right now I can see this comes from
> ARM headers. I am not sure why we did not spotted and fixed this issue
> when we worked on LoadFile2 series. Atish, could you fix this too? Of
> course in separate patch before this one. And if you could align ARM
> headers structs with current Linux documentation that would be perfect...
>


> Same comments apply below...
>
> >  };
> >
> >  #define linux_arch_kernel_header linux_riscv_kernel_header
> > diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux.h
> > index 3630c30fbf1a..a69046de34ef 100644
> > --- a/include/grub/riscv64/linux.h
> > +++ b/include/grub/riscv64/linux.h
> > @@ -19,23 +19,26 @@
> >  #ifndef GRUB_RISCV64_LINUX_HEADER
> >  #define GRUB_RISCV64_LINUX_HEADER 1
> >
> > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > +#include <grub/efi/pe32.h>
> >
> >  #define GRUB_EFI_PE_MAGIC    0x5A4D
> >
> > -/* From linux/Documentation/riscv/booting.txt */
> > +/* From linux/Documentation/riscv/boot-image-header.rst */
> >  struct linux_riscv_kernel_header
> >  {
> >    grub_uint32_t code0;               /* Executable code */
> >    grub_uint32_t code1;               /* Executable code */
> > -  grub_uint64_t text_offset; /* Image load offset */
> > -  grub_uint64_t res0;                /* reserved */
> > -  grub_uint64_t res1;                /* reserved */
> > +  grub_uint64_t text_offset; /* Image load offset, little endian */
> > +  grub_uint64_t image_size;  /* Effective Image size, little endian */
> > +  grub_uint64_t flags;               /* kernel flags, little endian */
> > +  grub_uint32_t version;     /* Version of this header */
> > +  grub_uint32_t res1;                /* reserved */
> >    grub_uint64_t res2;                /* reserved */
> > -  grub_uint64_t res3;                /* reserved */
> > -  grub_uint64_t res4;                /* reserved */
> > -  grub_uint32_t magic;               /* Magic number, little endian,
> "RSCV" */
> > +  grub_uint64_t magic;               /* magic (RISC-V specifc,
> deprecated)*/
> > +  grub_uint32_t magic2;              /* Magic number 2 (to match the
> ARM64 'magic' field pos) */
> >    grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
> > +
> > +  struct grub_pe_image_header pe_image_header;
> >  };
>
> Daniel
>

--0000000000006de75105ed050a6b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Tue, Nov 8, 2022 at 7:56 AM Daniel=
 Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&g=
t; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0p=
x 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri=
, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:<br>
&gt; Update the RISC-V Linux kernel image headers as per the current header=
.<br>
&gt;<br>
&gt; Reference:<br>
&gt; &lt;Linux kernel source&gt;/Documentation/riscv/boot-image-header.rst<=
br>
&gt;<br>
&gt; 474efecb65dc: (&quot;riscv: modify the Image header to improve compati=
bility with the ARM64 header&quot;)<br>
<br>
The latest commit which updates Documentation/riscv/boot-image-header.rst i=
s<br>
1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).<br>
<br></blockquote><div><br></div><div>Yes. I was pointing out the commit the=
 image header was actually modified.</div><div>I will modify the commit tex=
t to reflect the latest commit for the documentation as you suggested.</div=
><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
&gt; Acked-by: Heinrich Schuchardt &lt;<a href=3D"mailto:heinrich.schuchard=
t@canonical.com" target=3D"_blank">heinrich.schuchardt@canonical.com</a>&gt=
;<br>
&gt; Signed-off-by: Atish Patra &lt;<a href=3D"mailto:atishp@rivosinc.com" =
target=3D"_blank">atishp@rivosinc.com</a>&gt;<br>
<br>
The order of these lines should be reversed...<br>
<br></blockquote><div><br></div><div>Sure. Will do.</div><div>=C2=A0</div><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">
&gt; ---<br>
&gt;=C2=A0 include/grub/riscv32/linux.h | 19 ++++++++++---------<br>
&gt;=C2=A0 include/grub/riscv64/linux.h | 19 +++++++++++--------<br>
&gt;=C2=A0 2 files changed, 21 insertions(+), 17 deletions(-)<br>
&gt;<br>
&gt; diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/linux=
.h<br>
&gt; index 512b777c8a41..a884d4f4760c 100644<br>
&gt; --- a/include/grub/riscv32/linux.h<br>
&gt; +++ b/include/grub/riscv32/linux.h<br>
&gt; @@ -19,21 +19,22 @@<br>
&gt;=C2=A0 #ifndef GRUB_RISCV32_LINUX_HEADER<br>
&gt;=C2=A0 #define GRUB_RISCV32_LINUX_HEADER 1<br>
&gt;<br>
&gt; -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* &#39;RSCV&#39;=
 */<br>
&gt; -<br>
&gt; -/* From linux/Documentation/riscv/booting.txt */<br>
&gt; +/* From linux/Documentation/riscv/boot-image-header.rst */<br>
&gt;=C2=A0 struct linux_riscv_kernel_header<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt; -=C2=A0 grub_uint64_t text_offset; /* Image load offset */<br>
&gt; -=C2=A0 grub_uint64_t res0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint64_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; +=C2=A0 grub_uint64_t text_offset; /* Image load offset, little endian=
 */<br>
&gt; +=C2=A0 grub_uint64_t image_size;=C2=A0 /* Effective Image size, littl=
e endian */<br>
&gt; +=C2=A0 grub_uint64_t flags;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* kernel flags, little endian */<br>
&gt; +=C2=A0 grub_uint32_t version;=C2=A0 =C2=A0 =C2=A0/* Version of this h=
eader */<br>
&gt; +=C2=A0 grub_uint32_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt;=C2=A0 =C2=A0 grub_uint64_t res2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint64_t res3;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint64_t res4;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint32_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* Magic number, little endian, &quot;RSCV&quot; */<br>
&gt; +=C2=A0 grub_uint64_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* magic (RISC-V specifc, deprecated)*/<br>
&gt; +=C2=A0 grub_uint32_t magic2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 /* Magic number 2 (to match the ARM64 &#39;magic&#39; field pos) */=
<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t hdr_offset;=C2=A0 /* Offset of PE/COFF head=
er */<br>
<br>
I can agree that hdr_offset makes more sense but<br>
Documentation/riscv/boot-image-header.rst names this member as res3.<br>
So, I would rename hdr_offset to res3 too. Or fix<br>
Documentation/riscv/boot-image-header.rst in the kernel. Or, least<br>
preferred, explain in the commit message why you do not rename this<br>
member and add to the comment that this member is named res3 in the<br>
documentation.<br>
<br>
&gt; +<br>
&gt; +=C2=A0 struct grub_pe_image_header pe_image_header;<br>
<br>
This struct should not be part of linux_riscv_kernel_header struct.<br>
Please take a look at the commit 6d7bb89ef (efi: Move MS-DOS stub out of<br=
>
generic PE header definition). And right now I can see this comes from<br>
ARM headers. I am not sure why we did not spotted and fixed this issue<br>
when we worked on LoadFile2 series. Atish, could you fix this too? Of<br>
course in separate patch before this one. And if you could align ARM<br>
headers structs with current Linux documentation that would be perfect...<b=
r></blockquote><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">
Same comments apply below...<br>
<br>
&gt;=C2=A0 };<br>
&gt;<br>
&gt;=C2=A0 #define linux_arch_kernel_header linux_riscv_kernel_header<br>
&gt; diff --git a/include/grub/riscv64/linux.h b/include/grub/riscv64/linux=
.h<br>
&gt; index 3630c30fbf1a..a69046de34ef 100644<br>
&gt; --- a/include/grub/riscv64/linux.h<br>
&gt; +++ b/include/grub/riscv64/linux.h<br>
&gt; @@ -19,23 +19,26 @@<br>
&gt;=C2=A0 #ifndef GRUB_RISCV64_LINUX_HEADER<br>
&gt;=C2=A0 #define GRUB_RISCV64_LINUX_HEADER 1<br>
&gt;<br>
&gt; -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* &#39;RSCV&#39;=
 */<br>
&gt; +#include &lt;grub/efi/pe32.h&gt;<br>
&gt;<br>
&gt;=C2=A0 #define GRUB_EFI_PE_MAGIC=C2=A0 =C2=A0 0x5A4D<br>
&gt;<br>
&gt; -/* From linux/Documentation/riscv/booting.txt */<br>
&gt; +/* From linux/Documentation/riscv/boot-image-header.rst */<br>
&gt;=C2=A0 struct linux_riscv_kernel_header<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt; -=C2=A0 grub_uint64_t text_offset; /* Image load offset */<br>
&gt; -=C2=A0 grub_uint64_t res0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint64_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; +=C2=A0 grub_uint64_t text_offset; /* Image load offset, little endian=
 */<br>
&gt; +=C2=A0 grub_uint64_t image_size;=C2=A0 /* Effective Image size, littl=
e endian */<br>
&gt; +=C2=A0 grub_uint64_t flags;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* kernel flags, little endian */<br>
&gt; +=C2=A0 grub_uint32_t version;=C2=A0 =C2=A0 =C2=A0/* Version of this h=
eader */<br>
&gt; +=C2=A0 grub_uint32_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt;=C2=A0 =C2=A0 grub_uint64_t res2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint64_t res3;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint64_t res4;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* reserved */<br>
&gt; -=C2=A0 grub_uint32_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* Magic number, little endian, &quot;RSCV&quot; */<br>
&gt; +=C2=A0 grub_uint64_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* magic (RISC-V specifc, deprecated)*/<br>
&gt; +=C2=A0 grub_uint32_t magic2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 /* Magic number 2 (to match the ARM64 &#39;magic&#39; field pos) */=
<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t hdr_offset;=C2=A0 /* Offset of PE/COFF head=
er */<br>
&gt; +<br>
&gt; +=C2=A0 struct grub_pe_image_header pe_image_header;<br>
&gt;=C2=A0 };<br>
<br>
Daniel<br>
</blockquote></div></div>

--0000000000006de75105ed050a6b--

