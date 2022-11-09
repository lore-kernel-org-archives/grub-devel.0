Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osgGb-0001q5-1g
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 03:17:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1osgGU-0001my-BM
 for grub-devel@gnu.org; Wed, 09 Nov 2022 03:16:58 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1osgGO-000320-4o
 for grub-devel@gnu.org; Wed, 09 Nov 2022 03:16:50 -0500
Received: by mail-lj1-x22b.google.com with SMTP id k19so24611204lji.2
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 00:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=Hdzbs5Mv4NQs7sYNwNv+gluhQRr1y3RDeboSb/SVlRU=;
 b=KtTfW2AqEypndI4Ox64pNN+THK//5yeJxjUR0arzYRlfnunZYYfI5XUPrOciqWgJhe
 KJGsRiUa1EOp1JSPo0VZeC+ujCoYNf3YjnKgpgngV2VzA/HAMgnYdgr9Bf9Qe/WWFQy4
 pJqCZ0mgX4Zh4E7tl6pnCXzC9Vam6bSew/KbT/LLK55IYnDE+ucQUir14TO6XOV1uXDF
 stTyFfYpu89N6opsy7CW7ybaYTNwrMvZSkm/ikyK692vynFylkvXhiqfXmWDW13jjcrI
 edypyUZXq00Oz1/I386M8pZwlPJMykDnDdIBwGq2+RFvSzzfYl145rsCqktY7vBq4mHv
 9LOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=Hdzbs5Mv4NQs7sYNwNv+gluhQRr1y3RDeboSb/SVlRU=;
 b=7fOMbxHbE3qMsBPADCKtWVpAuossb6yMLao0BOMWDbUtlcsKCsxZJ4aJfJmIMs7oz9
 4x6i3s6vCm34nFPi6vJcxsASCqQsjn7+oUCcM6LWYP37gzynFGnklf8HEC1s11X1hi6B
 by1INwJj58PsuNeJGtoYgobAIly2covbOwQXjxE7/hT9Wudf72EAsTiFM9Jq6IGR8/I6
 rMGj0FDbNnJvIqkOlaTUXdpffChkzUltR1cWUC4MgGrYkjSSKoiBWryBqsfeMGHEG0kD
 VpMnHY2HQ6Hyvea2Xr5Xb+4/DpDabtylTDKRoZXgUsbqJWpSvOYntszB8V2IUvYROEe4
 Bulw==
X-Gm-Message-State: ACrzQf39lF+2Hh6jrqjAQ8V88FXnp+JFfksIXxHrUSAD9Hf2wnC5gz5B
 KrFyOpnmfhAZf9pTqw2D1gT+013S1cyuFUPXtjTZcA==
X-Google-Smtp-Source: AMsMyM5Uhbr3svvp0LsNlQio6pwLdWTjJwzJAIRiMscpyhG1wlltvpBB6FPI4CfR7b6u6QQTFXx6LYQTPQBvML18nig=
X-Received: by 2002:a2e:5301:0:b0:277:7678:6b67 with SMTP id
 h1-20020a2e5301000000b0027776786b67mr13080862ljb.272.1667981806070; Wed, 09
 Nov 2022 00:16:46 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
 <CAHBxVyH9uswUq8=c0f0U59tSccPnhaON0UtsNjE_5Ve56-D5NA@mail.gmail.com>
 <CAMj1kXErE3XQLjehc7AorLCyJinwri0ZvRh9PS1Eoz9JrBxRKg@mail.gmail.com>
In-Reply-To: <CAMj1kXErE3XQLjehc7AorLCyJinwri0ZvRh9PS1Eoz9JrBxRKg@mail.gmail.com>
From: Atish Kumar Patra <atishp@rivosinc.com>
Date: Wed, 9 Nov 2022 00:16:35 -0800
Message-ID: <CAHBxVyFHOfXtbfU3jJ7PrnKgEJyttLHGGaCS8VAmW2_68bwr8w@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Fu Wei <tekkamanninja@gmail.com>, 
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atishp@atishpatra.org>,
 Julian Andres Klode <julian.klode@canonical.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: multipart/alternative; boundary="0000000000000b07d005ed0547f2"
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=atishp@rivosinc.com; helo=mail-lj1-x22b.google.com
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
X-List-Received-Date: Wed, 09 Nov 2022 08:16:59 -0000

--0000000000000b07d005ed0547f2
Content-Type: text/plain; charset="UTF-8"

On Wed, Nov 9, 2022 at 12:14 AM Ard Biesheuvel <ardb@kernel.org> wrote:

> On Wed, 9 Nov 2022 at 09:13, Atish Kumar Patra <atishp@rivosinc.com>
> wrote:
> >
> >
> >
> > On Tue, Nov 8, 2022 at 8:37 AM Ard Biesheuvel <ardb@kernel.org> wrote:
> >>
> >> On Tue, 8 Nov 2022 at 16:59, Daniel Kiper <dkiper@net-space.pl> wrote:
> >> >
> >> > On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
> >> > > Update the RISC-V Linux kernel image headers as per the current
> header.
> >> > >
> >> > > Reference:
> >> > > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
> >> > >
> >> > > 474efecb65dc: ("riscv: modify the Image header to improve
> compatibility with the ARM64 header")
> >> >
> >> > The latest commit which updates
> Documentation/riscv/boot-image-header.rst is
> >> > 1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).
> >> >
> >> > > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> >> > > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> >> >
> >> > The order of these lines should be reversed...
> >> >
> >> > > ---
> >> > >  include/grub/riscv32/linux.h | 19 ++++++++++---------
> >> > >  include/grub/riscv64/linux.h | 19 +++++++++++--------
> >> > >  2 files changed, 21 insertions(+), 17 deletions(-)
> >> > >
> >> > > diff --git a/include/grub/riscv32/linux.h
> b/include/grub/riscv32/linux.h
> >> > > index 512b777c8a41..a884d4f4760c 100644
> >> > > --- a/include/grub/riscv32/linux.h
> >> > > +++ b/include/grub/riscv32/linux.h
> >> > > @@ -19,21 +19,22 @@
> >> > >  #ifndef GRUB_RISCV32_LINUX_HEADER
> >> > >  #define GRUB_RISCV32_LINUX_HEADER 1
> >> > >
> >> > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> >> > > -
> >> > > -/* From linux/Documentation/riscv/booting.txt */
> >> > > +/* From linux/Documentation/riscv/boot-image-header.rst */
> >> > >  struct linux_riscv_kernel_header
> >> > >  {
> >> > >    grub_uint32_t code0;               /* Executable code */
> >> > >    grub_uint32_t code1;               /* Executable code */
> >> > > -  grub_uint64_t text_offset; /* Image load offset */
> >> > > -  grub_uint64_t res0;                /* reserved */
> >> > > -  grub_uint64_t res1;                /* reserved */
> >> > > +  grub_uint64_t text_offset; /* Image load offset, little endian */
> >> > > +  grub_uint64_t image_size;  /* Effective Image size, little
> endian */
> >> > > +  grub_uint64_t flags;               /* kernel flags, little
> endian */
> >> > > +  grub_uint32_t version;     /* Version of this header */
> >> > > +  grub_uint32_t res1;                /* reserved */
> >> > >    grub_uint64_t res2;                /* reserved */
> >> > > -  grub_uint64_t res3;                /* reserved */
> >> > > -  grub_uint64_t res4;                /* reserved */
> >> > > -  grub_uint32_t magic;               /* Magic number, little
> endian, "RSCV" */
> >> > > +  grub_uint64_t magic;               /* magic (RISC-V specifc,
> deprecated)*/
> >> > > +  grub_uint32_t magic2;              /* Magic number 2 (to match
> the ARM64 'magic' field pos) */
> >> > >    grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
> >> >
> >> > I can agree that hdr_offset makes more sense but
> >> > Documentation/riscv/boot-image-header.rst names this member as res3.
> >> > So, I would rename hdr_offset to res3 too. Or fix
> >> > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> >> > preferred, explain in the commit message why you do not rename this
> >> > member and add to the comment that this member is named res3 in the
> >> > documentation.
> >> >
> >>
> >> Can we get rid of these header definitions entirely?
> >>
> >> The only GRUB code that seems to care about the fields that are not
> >> defined in the PE/COFF spec is grub_cmd_file(), which currently parses
> >> the magic field, but given that we only support EFI boot anyway, that
> >> code should just parse the PE machine type instead.
> >
> >
> > If I understand you correctly, you are suggesting to remove the
> linux_arm64_kernel_header/linux_riscv_kernel_header
> > and just define a generic linux_arch_kernel_header which has
> pe_image_header at the correct offset.
> > grub_cmd_file() can just compare the machine type instead of the magic
> number for the IS_ARM64_LINUX case.
> > The other places using linux_arm64_kernel_header will just use the
> generic structure to compute the section_alignment field from the PE header.
> >
>
> Exactly.
>

Thanks for the prompt response. I will take a stab at it and revise the
series.

--0000000000000b07d005ed0547f2
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Wed, Nov 9, 2022 at 12:14 AM Ard B=
iesheuvel &lt;<a href=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; wr=
ote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px=
 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Wed, 9 N=
ov 2022 at 09:13, Atish Kumar Patra &lt;<a href=3D"mailto:atishp@rivosinc.c=
om" target=3D"_blank">atishp@rivosinc.com</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Tue, Nov 8, 2022 at 8:37 AM Ard Biesheuvel &lt;<a href=3D"mailto:ar=
db@kernel.org" target=3D"_blank">ardb@kernel.org</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; On Tue, 8 Nov 2022 at 16:59, Daniel Kiper &lt;<a href=3D"mailto:dk=
iper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:<=
br>
&gt;&gt; &gt; &gt; Update the RISC-V Linux kernel image headers as per the =
current header.<br>
&gt;&gt; &gt; &gt;<br>
&gt;&gt; &gt; &gt; Reference:<br>
&gt;&gt; &gt; &gt; &lt;Linux kernel source&gt;/Documentation/riscv/boot-ima=
ge-header.rst<br>
&gt;&gt; &gt; &gt;<br>
&gt;&gt; &gt; &gt; 474efecb65dc: (&quot;riscv: modify the Image header to i=
mprove compatibility with the ARM64 header&quot;)<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; The latest commit which updates Documentation/riscv/boot-imag=
e-header.rst is<br>
&gt;&gt; &gt; 1d5c17e47028 (RISC-V: Typo fixes in image header and document=
ation).<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; &gt; Acked-by: Heinrich Schuchardt &lt;<a href=3D"mailto:hein=
rich.schuchardt@canonical.com" target=3D"_blank">heinrich.schuchardt@canoni=
cal.com</a>&gt;<br>
&gt;&gt; &gt; &gt; Signed-off-by: Atish Patra &lt;<a href=3D"mailto:atishp@=
rivosinc.com" target=3D"_blank">atishp@rivosinc.com</a>&gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; The order of these lines should be reversed...<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; &gt; ---<br>
&gt;&gt; &gt; &gt;=C2=A0 include/grub/riscv32/linux.h | 19 ++++++++++------=
---<br>
&gt;&gt; &gt; &gt;=C2=A0 include/grub/riscv64/linux.h | 19 +++++++++++-----=
---<br>
&gt;&gt; &gt; &gt;=C2=A0 2 files changed, 21 insertions(+), 17 deletions(-)=
<br>
&gt;&gt; &gt; &gt;<br>
&gt;&gt; &gt; &gt; diff --git a/include/grub/riscv32/linux.h b/include/grub=
/riscv32/linux.h<br>
&gt;&gt; &gt; &gt; index 512b777c8a41..a884d4f4760c 100644<br>
&gt;&gt; &gt; &gt; --- a/include/grub/riscv32/linux.h<br>
&gt;&gt; &gt; &gt; +++ b/include/grub/riscv32/linux.h<br>
&gt;&gt; &gt; &gt; @@ -19,21 +19,22 @@<br>
&gt;&gt; &gt; &gt;=C2=A0 #ifndef GRUB_RISCV32_LINUX_HEADER<br>
&gt;&gt; &gt; &gt;=C2=A0 #define GRUB_RISCV32_LINUX_HEADER 1<br>
&gt;&gt; &gt; &gt;<br>
&gt;&gt; &gt; &gt; -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* =
&#39;RSCV&#39; */<br>
&gt;&gt; &gt; &gt; -<br>
&gt;&gt; &gt; &gt; -/* From linux/Documentation/riscv/booting.txt */<br>
&gt;&gt; &gt; &gt; +/* From linux/Documentation/riscv/boot-image-header.rst=
 */<br>
&gt;&gt; &gt; &gt;=C2=A0 struct linux_riscv_kernel_header<br>
&gt;&gt; &gt; &gt;=C2=A0 {<br>
&gt;&gt; &gt; &gt;=C2=A0 =C2=A0 grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt;&gt; &gt; &gt;=C2=A0 =C2=A0 grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt;&gt; &gt; &gt; -=C2=A0 grub_uint64_t text_offset; /* Image load offset =
*/<br>
&gt;&gt; &gt; &gt; -=C2=A0 grub_uint64_t res0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt;&gt; &gt; &gt; -=C2=A0 grub_uint64_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint64_t text_offset; /* Image load offset,=
 little endian */<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint64_t image_size;=C2=A0 /* Effective Ima=
ge size, little endian */<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint64_t flags;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* kernel flags, little endian */<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint32_t version;=C2=A0 =C2=A0 =C2=A0/* Ver=
sion of this header */<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint32_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt;&gt; &gt; &gt;=C2=A0 =C2=A0 grub_uint64_t res2;=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt;&gt; &gt; &gt; -=C2=A0 grub_uint64_t res3;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt;&gt; &gt; &gt; -=C2=A0 grub_uint64_t res4;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt;&gt; &gt; &gt; -=C2=A0 grub_uint32_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Magic number, little endian, &quot;RSCV&quot;=
 */<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint64_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0/* magic (RISC-V specifc, deprecated)*/<br>
&gt;&gt; &gt; &gt; +=C2=A0 grub_uint32_t magic2;=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 /* Magic number 2 (to match the ARM64 &#39;magic&#39;=
 field pos) */<br>
&gt;&gt; &gt; &gt;=C2=A0 =C2=A0 grub_uint32_t hdr_offset;=C2=A0 /* Offset o=
f PE/COFF header */<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; I can agree that hdr_offset makes more sense but<br>
&gt;&gt; &gt; Documentation/riscv/boot-image-header.rst names this member a=
s res3.<br>
&gt;&gt; &gt; So, I would rename hdr_offset to res3 too. Or fix<br>
&gt;&gt; &gt; Documentation/riscv/boot-image-header.rst in the kernel. Or, =
least<br>
&gt;&gt; &gt; preferred, explain in the commit message why you do not renam=
e this<br>
&gt;&gt; &gt; member and add to the comment that this member is named res3 =
in the<br>
&gt;&gt; &gt; documentation.<br>
&gt;&gt; &gt;<br>
&gt;&gt;<br>
&gt;&gt; Can we get rid of these header definitions entirely?<br>
&gt;&gt;<br>
&gt;&gt; The only GRUB code that seems to care about the fields that are no=
t<br>
&gt;&gt; defined in the PE/COFF spec is grub_cmd_file(), which currently pa=
rses<br>
&gt;&gt; the magic field, but given that we only support EFI boot anyway, t=
hat<br>
&gt;&gt; code should just parse the PE machine type instead.<br>
&gt;<br>
&gt;<br>
&gt; If I understand you correctly, you are suggesting to remove the linux_=
arm64_kernel_header/linux_riscv_kernel_header<br>
&gt; and just define a generic linux_arch_kernel_header which has pe_image_=
header at the correct offset.<br>
&gt; grub_cmd_file() can just compare the machine type instead of the magic=
 number for the IS_ARM64_LINUX case.<br>
&gt; The other places using linux_arm64_kernel_header will just use the gen=
eric structure to compute the section_alignment field from the PE header.<b=
r>
&gt;<br>
<br>
Exactly.<br></blockquote><div><br></div><div>Thanks for the prompt response=
. I will take a stab at it and revise the series.</div><div>=C2=A0</div></d=
iv></div>

--0000000000000b07d005ed0547f2--

