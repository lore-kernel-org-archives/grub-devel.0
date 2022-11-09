Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osgDP-0000kS-1Q
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2022 03:13:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1osgDM-0000kH-R8
 for grub-devel@gnu.org; Wed, 09 Nov 2022 03:13:40 -0500
Received: from mail-lf1-x132.google.com ([2a00:1450:4864:20::132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <atishp@rivosinc.com>)
 id 1osgDJ-0008KC-EL
 for grub-devel@gnu.org; Wed, 09 Nov 2022 03:13:40 -0500
Received: by mail-lf1-x132.google.com with SMTP id g7so24571719lfv.5
 for <grub-devel@gnu.org>; Wed, 09 Nov 2022 00:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=rivosinc-com.20210112.gappssmtp.com; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=mI1U5z+yOYTn757swn9FPmmzjOm42ZDFnmzxF5UtA1I=;
 b=idTrzuNoyBtuzQs5C8KLU1jyxbBN+G+CdXjJvV8QeOZ7LUpp7YaEMfGuxqOJlgFP7P
 SyxDdMjslOkfnfZamIFXtK84Hl1vpaEw8Q6zCz2p27O3nJRCLiWy7K/03C2DPc4N+TtD
 VoSE48q48Q4pbvn+yQLjMQiPmY1Pt6EoKHYFl+f2BrqIQ9+4gfcwWjwRVCth6RuIclMr
 4Qv7zdYy2PaUGZVQbOrXh4Braz+HDRaASehs8LfvED4i1MZ0Og+unedPphknPw6+1Jnu
 HpyUuLqCrHR7+VEIsWRAGqd2f4FKRWjivCrD/k35uTYFs+RIDJsjHcXdc7St25cfwPzl
 J+Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=mI1U5z+yOYTn757swn9FPmmzjOm42ZDFnmzxF5UtA1I=;
 b=iltCiDfLIpiIaRtH9ajNZBZDBiTt3mrCAw/VQEGSg8b/pJM7sNeRQYJtX3XKO8Qy0k
 p82puojVBlFZN6qNR7ETrbSU70YLihhQ8p45fDpbmHfvXoFe5hj0aDtPrTHP8FQyqE2e
 0msE/zO4BF0cJyVQszxhty4qtspoAY8kl5ONWop6Pz25l2/FEjYH7nLUAZubovwSBpwG
 7zsLlIcZA5QiE0hD7sesRXS49mjkPS43vm2+mFm4LRnY/DQZa/CTs3FY/lgK0QgOSFT1
 c/0/tjMM1xpGpztVine60WiL7Q8tsvGoR9AlpCfwzBWKR//hec3/sm3hD9TV07TEUvCr
 AguA==
X-Gm-Message-State: ACrzQf2dP5Pmumq/yo7f0VSmQkmcb6eU/zSqWrra0TGcoiVY+ExU2qnu
 QsywcF9ukJlCfzVic83J8JXXdz4ZpQfWz58cI3OLVA==
X-Google-Smtp-Source: AMsMyM7JDsSJ2PtsY5t0y2TZUE8XVn4zRvdbGZWO1O6HmumndmtMtYgxaY4rl3xV+MXvpFshNe+DSdi7jxDtxtkXzZg=
X-Received: by 2002:a19:381d:0:b0:4a7:8b6b:2320 with SMTP id
 f29-20020a19381d000000b004a78b6b2320mr502060lfa.267.1667981614459; Wed, 09
 Nov 2022 00:13:34 -0800 (PST)
MIME-Version: 1.0
References: <20221104232607.1938285-1-atishp@rivosinc.com>
 <20221104232607.1938285-3-atishp@rivosinc.com>
 <20221108155621.m4c3ir5x3wvxfktc@tomti.i.net-space.pl>
 <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
In-Reply-To: <CAMj1kXF8BBGycNg1H4UaSyX201Un+TaLjAFYTynHOKKP8VqVZQ@mail.gmail.com>
From: Atish Kumar Patra <atishp@rivosinc.com>
Date: Wed, 9 Nov 2022 00:13:23 -0800
Message-ID: <CAHBxVyH9uswUq8=c0f0U59tSccPnhaON0UtsNjE_5Ve56-D5NA@mail.gmail.com>
Subject: Re: [v6 PATCH 2/3] RISC-V: Update image header
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Fu Wei <tekkamanninja@gmail.com>, 
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atishp@atishpatra.org>,
 Julian Andres Klode <julian.klode@canonical.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: multipart/alternative; boundary="0000000000009f4cae05ed053bcd"
Received-SPF: pass client-ip=2a00:1450:4864:20::132;
 envelope-from=atishp@rivosinc.com; helo=mail-lf1-x132.google.com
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
X-List-Received-Date: Wed, 09 Nov 2022 08:13:41 -0000

--0000000000009f4cae05ed053bcd
Content-Type: text/plain; charset="UTF-8"

On Tue, Nov 8, 2022 at 8:37 AM Ard Biesheuvel <ardb@kernel.org> wrote:

> On Tue, 8 Nov 2022 at 16:59, Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:
> > > Update the RISC-V Linux kernel image headers as per the current header.
> > >
> > > Reference:
> > > <Linux kernel source>/Documentation/riscv/boot-image-header.rst
> > >
> > > 474efecb65dc: ("riscv: modify the Image header to improve
> compatibility with the ARM64 header")
> >
> > The latest commit which updates
> Documentation/riscv/boot-image-header.rst is
> > 1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).
> >
> > > Acked-by: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
> > > Signed-off-by: Atish Patra <atishp@rivosinc.com>
> >
> > The order of these lines should be reversed...
> >
> > > ---
> > >  include/grub/riscv32/linux.h | 19 ++++++++++---------
> > >  include/grub/riscv64/linux.h | 19 +++++++++++--------
> > >  2 files changed, 21 insertions(+), 17 deletions(-)
> > >
> > > diff --git a/include/grub/riscv32/linux.h
> b/include/grub/riscv32/linux.h
> > > index 512b777c8a41..a884d4f4760c 100644
> > > --- a/include/grub/riscv32/linux.h
> > > +++ b/include/grub/riscv32/linux.h
> > > @@ -19,21 +19,22 @@
> > >  #ifndef GRUB_RISCV32_LINUX_HEADER
> > >  #define GRUB_RISCV32_LINUX_HEADER 1
> > >
> > > -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* 'RSCV' */
> > > -
> > > -/* From linux/Documentation/riscv/booting.txt */
> > > +/* From linux/Documentation/riscv/boot-image-header.rst */
> > >  struct linux_riscv_kernel_header
> > >  {
> > >    grub_uint32_t code0;               /* Executable code */
> > >    grub_uint32_t code1;               /* Executable code */
> > > -  grub_uint64_t text_offset; /* Image load offset */
> > > -  grub_uint64_t res0;                /* reserved */
> > > -  grub_uint64_t res1;                /* reserved */
> > > +  grub_uint64_t text_offset; /* Image load offset, little endian */
> > > +  grub_uint64_t image_size;  /* Effective Image size, little endian */
> > > +  grub_uint64_t flags;               /* kernel flags, little endian */
> > > +  grub_uint32_t version;     /* Version of this header */
> > > +  grub_uint32_t res1;                /* reserved */
> > >    grub_uint64_t res2;                /* reserved */
> > > -  grub_uint64_t res3;                /* reserved */
> > > -  grub_uint64_t res4;                /* reserved */
> > > -  grub_uint32_t magic;               /* Magic number, little endian,
> "RSCV" */
> > > +  grub_uint64_t magic;               /* magic (RISC-V specifc,
> deprecated)*/
> > > +  grub_uint32_t magic2;              /* Magic number 2 (to match the
> ARM64 'magic' field pos) */
> > >    grub_uint32_t hdr_offset;  /* Offset of PE/COFF header */
> >
> > I can agree that hdr_offset makes more sense but
> > Documentation/riscv/boot-image-header.rst names this member as res3.
> > So, I would rename hdr_offset to res3 too. Or fix
> > Documentation/riscv/boot-image-header.rst in the kernel. Or, least
> > preferred, explain in the commit message why you do not rename this
> > member and add to the comment that this member is named res3 in the
> > documentation.
> >
>
> Can we get rid of these header definitions entirely?
>
> The only GRUB code that seems to care about the fields that are not
> defined in the PE/COFF spec is grub_cmd_file(), which currently parses
> the magic field, but given that we only support EFI boot anyway, that
> code should just parse the PE machine type instead.
>

If I understand you correctly, you are suggesting to remove
the linux_arm64_kernel_header/linux_riscv_kernel_header
and just define a generic linux_arch_kernel_header which
has pe_image_header at the correct offset.
grub_cmd_file() can just compare the machine type instead of the magic
number for the IS_ARM64_LINUX case.
The other places using linux_arm64_kernel_header will just use the generic
structure to compute the section_alignment field from the PE header.

--0000000000009f4cae05ed053bcd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Tue, Nov 8, 2022 at 8:37 AM Ard Bi=
esheuvel &lt;<a href=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Tue, 8 No=
v 2022 at 16:59, Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.pl" ta=
rget=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br>
&gt;<br>
&gt; On Fri, Nov 04, 2022 at 04:26:06PM -0700, Atish Patra wrote:<br>
&gt; &gt; Update the RISC-V Linux kernel image headers as per the current h=
eader.<br>
&gt; &gt;<br>
&gt; &gt; Reference:<br>
&gt; &gt; &lt;Linux kernel source&gt;/Documentation/riscv/boot-image-header=
.rst<br>
&gt; &gt;<br>
&gt; &gt; 474efecb65dc: (&quot;riscv: modify the Image header to improve co=
mpatibility with the ARM64 header&quot;)<br>
&gt;<br>
&gt; The latest commit which updates Documentation/riscv/boot-image-header.=
rst is<br>
&gt; 1d5c17e47028 (RISC-V: Typo fixes in image header and documentation).<b=
r>
&gt;<br>
&gt; &gt; Acked-by: Heinrich Schuchardt &lt;<a href=3D"mailto:heinrich.schu=
chardt@canonical.com" target=3D"_blank">heinrich.schuchardt@canonical.com</=
a>&gt;<br>
&gt; &gt; Signed-off-by: Atish Patra &lt;<a href=3D"mailto:atishp@rivosinc.=
com" target=3D"_blank">atishp@rivosinc.com</a>&gt;<br>
&gt;<br>
&gt; The order of these lines should be reversed...<br>
&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 include/grub/riscv32/linux.h | 19 ++++++++++---------<br>
&gt; &gt;=C2=A0 include/grub/riscv64/linux.h | 19 +++++++++++--------<br>
&gt; &gt;=C2=A0 2 files changed, 21 insertions(+), 17 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/include/grub/riscv32/linux.h b/include/grub/riscv32/=
linux.h<br>
&gt; &gt; index 512b777c8a41..a884d4f4760c 100644<br>
&gt; &gt; --- a/include/grub/riscv32/linux.h<br>
&gt; &gt; +++ b/include/grub/riscv32/linux.h<br>
&gt; &gt; @@ -19,21 +19,22 @@<br>
&gt; &gt;=C2=A0 #ifndef GRUB_RISCV32_LINUX_HEADER<br>
&gt; &gt;=C2=A0 #define GRUB_RISCV32_LINUX_HEADER 1<br>
&gt; &gt;<br>
&gt; &gt; -#define GRUB_LINUX_RISCV_MAGIC_SIGNATURE 0x52534356 /* &#39;RSCV=
&#39; */<br>
&gt; &gt; -<br>
&gt; &gt; -/* From linux/Documentation/riscv/booting.txt */<br>
&gt; &gt; +/* From linux/Documentation/riscv/boot-image-header.rst */<br>
&gt; &gt;=C2=A0 struct linux_riscv_kernel_header<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint32_t code0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint32_t code1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0/* Executable code */<br>
&gt; &gt; -=C2=A0 grub_uint64_t text_offset; /* Image load offset */<br>
&gt; &gt; -=C2=A0 grub_uint64_t res0;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; &gt; -=C2=A0 grub_uint64_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; &gt; +=C2=A0 grub_uint64_t text_offset; /* Image load offset, little e=
ndian */<br>
&gt; &gt; +=C2=A0 grub_uint64_t image_size;=C2=A0 /* Effective Image size, =
little endian */<br>
&gt; &gt; +=C2=A0 grub_uint64_t flags;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* kernel flags, little endian */<br>
&gt; &gt; +=C2=A0 grub_uint32_t version;=C2=A0 =C2=A0 =C2=A0/* Version of t=
his header */<br>
&gt; &gt; +=C2=A0 grub_uint32_t res1;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint64_t res2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; &gt; -=C2=A0 grub_uint64_t res3;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; &gt; -=C2=A0 grub_uint64_t res4;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 /* reserved */<br>
&gt; &gt; -=C2=A0 grub_uint32_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* Magic number, little endian, &quot;RSCV&quot; */<br>
&gt; &gt; +=C2=A0 grub_uint64_t magic;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0/* magic (RISC-V specifc, deprecated)*/<br>
&gt; &gt; +=C2=A0 grub_uint32_t magic2;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 /* Magic number 2 (to match the ARM64 &#39;magic&#39; field p=
os) */<br>
&gt; &gt;=C2=A0 =C2=A0 grub_uint32_t hdr_offset;=C2=A0 /* Offset of PE/COFF=
 header */<br>
&gt;<br>
&gt; I can agree that hdr_offset makes more sense but<br>
&gt; Documentation/riscv/boot-image-header.rst names this member as res3.<b=
r>
&gt; So, I would rename hdr_offset to res3 too. Or fix<br>
&gt; Documentation/riscv/boot-image-header.rst in the kernel. Or, least<br>
&gt; preferred, explain in the commit message why you do not rename this<br=
>
&gt; member and add to the comment that this member is named res3 in the<br=
>
&gt; documentation.<br>
&gt;<br>
<br>
Can we get rid of these header definitions entirely?<br>
<br>
The only GRUB code that seems to care about the fields that are not<br>
defined in the PE/COFF spec is grub_cmd_file(), which currently parses<br>
the magic field, but given that we only support EFI boot anyway, that<br>
code should just parse the PE machine type instead.<br></blockquote><div><b=
r></div><div>If I understand you correctly, you are suggesting to remove th=
e=C2=A0linux_arm64_kernel_header/linux_riscv_kernel_header</div><div>and ju=
st define a generic linux_arch_kernel_header which has=C2=A0pe_image_header=
 at the correct offset.</div><div>grub_cmd_file() can just compare the mach=
ine type instead of the magic number for the IS_ARM64_LINUX case.</div><div=
>The other places using=C2=A0linux_arm64_kernel_header will just use the ge=
neric structure to compute the section_alignment field from the PE header.<=
/div><div><br></div></div></div>

--0000000000009f4cae05ed053bcd--

