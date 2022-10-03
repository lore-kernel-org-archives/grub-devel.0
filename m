Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ofPqZ-0008EF-Pv
	for mharc-grub-devel@gnu.org; Mon, 03 Oct 2022 14:07:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46728)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tphan@ventanamicro.com>)
 id 1ofPqT-0008CG-4B
 for grub-devel@gnu.org; Mon, 03 Oct 2022 14:07:14 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635]:40675)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tphan@ventanamicro.com>)
 id 1ofPqQ-00081D-GA
 for grub-devel@gnu.org; Mon, 03 Oct 2022 14:07:12 -0400
Received: by mail-ej1-x635.google.com with SMTP id f1so6403103ejw.7
 for <grub-devel@gnu.org>; Mon, 03 Oct 2022 11:07:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ventanamicro.com; s=google;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date;
 bh=TzPeqdD0dljIgv38FIMVp1Yz2mXFbrbCUHPX/bLyJWc=;
 b=KhNDwp2vetaEUg92q0Z4cLB62uCHhv094kYPm4+HnqtLJBYHk6lcVwKvKqg/lQYLgv
 +RCut8tm/e2W2+cEUrzNSMBIyaumiMalbmnjdJ2xFwUgu4bpG3d7KYGy2l06SAdChO+z
 T8+e2x4UvPmDVr/5cF5N9zaauJ047uohl5F+cvccZqFdszRLwMyLXZ3CxWTUeehI8R9j
 3uep193AGsa7z5IUMcXVDISpBOHtlD+98kPdDcvoovVMblAaUfphxtMsvuu3v2/E4Bwk
 0MOIk14IW8jJZcbJWP4cZnGEeudSNnaTkRFAelblUGMl4J8e1lbNsH863YFX2xRzNDUG
 H5cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date;
 bh=TzPeqdD0dljIgv38FIMVp1Yz2mXFbrbCUHPX/bLyJWc=;
 b=oHBw8PrTFyQMCbZpXN2X/6l236O+BfIY3778ulkF/0mRLazH59PD31XlNm3bqzNWbd
 hYxLLUPpzMxgfNAr2vJQ1yIc31fTAyr9SKcNiy1BZ9CYsIBwn15BsIxIis+lyUX6PEfC
 KJTbpGiPPR0GAM2qb20COQrqAr/2LSlqEjXYHrvMI1Q4dmztHBF3OQUB58hv9P+lGuWj
 zB2+ExSDxyGuj5jqp4GuzJJ/gQZCba94PDwJkL7Zf+8kyRLD1n0H8jfP1+D3NTOPPwmm
 ozt7b5Memq32h3pSbjOwgQCiTqGNFucJdjcv8gK3POH8LLQAl6dd2x3nw9shwRoELUNd
 +wyQ==
X-Gm-Message-State: ACrzQf1AGUTedHC4uyUPfCqZkNWS3B7eN9yfKL/ukNnp3W+v3VYue7vo
 JC1wbz5jE1x87LWPq1kdahxcFV0tyNIUygSm17xOeg==
X-Google-Smtp-Source: AMsMyM75bg/pMCCIb3IqajMfePSlMYkadXF/RNsuWLi/RSHGvVM9NKFi1PqhUBE8r2135Kz1OZEm+GwhIwu6X5jO+m0=
X-Received: by 2002:a17:907:5c5:b0:77d:ea1:44c with SMTP id
 wg5-20020a17090705c500b0077d0ea1044cmr16407322ejb.305.1664820428150; Mon, 03
 Oct 2022 11:07:08 -0700 (PDT)
MIME-Version: 1.0
References: <20220929220026.29621-1-tphan@ventanamicro.com>
 <20221003152600.n5gyqa3yichfapal@tomti.i.net-space.pl>
In-Reply-To: <20221003152600.n5gyqa3yichfapal@tomti.i.net-space.pl>
From: Tuan Phan <tphan@ventanamicro.com>
Date: Mon, 3 Oct 2022 11:06:56 -0700
Message-ID: <CABYABGSiFEkr4tmY+sDL7Qnt-jCXzO=ScHO42ROOKmsWUCV73g@mail.gmail.com>
Subject: Re: [PATCH] Fix __clzsi2 logic
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="0000000000003c3ab205ea2536c7"
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=tphan@ventanamicro.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 03 Oct 2022 18:07:15 -0000

--0000000000003c3ab205ea2536c7
Content-Type: text/plain; charset="UTF-8"

On Mon, Oct 3, 2022 at 8:26 AM Daniel Kiper <dkiper@net-space.pl> wrote:

> On Thu, Sep 29, 2022 at 03:00:26PM -0700, Tuan Phan wrote:
> > Fix the incorrect return value of __clzsi2 function.
> >
> > Fixes: e795b90 ("RISC-V: Add libgcc helpers for clz")
> > Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but...
>
> > ---
> >  grub-core/kern/compiler-rt.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
> > index 2057c2e0c..55ae9f97e 100644
> > --- a/grub-core/kern/compiler-rt.c
> > +++ b/grub-core/kern/compiler-rt.c
> > @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)
> >
> >    for (; j; j >>= 1)
> >      {
> > -      if ((temp = val) >> j)
> > +      if ((temp = (val >> j)))
>
> ... I will drop redundant brackets from here to be in line with things
> in the libgcc...
>
> Daniel
>

Thanks for the review, I will drop the redundant brackets.

--0000000000003c3ab205ea2536c7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Mon, Oct 3, 2022 at 8:26 AM Daniel Kip=
er &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; w=
rote:<br></div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote"=
 style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);p=
adding-left:1ex">On Thu, Sep 29, 2022 at 03:00:26PM -0700, Tuan Phan wrote:=
<br>
&gt; Fix the incorrect return value of __clzsi2 function.<br>
&gt;<br>
&gt; Fixes: e795b90 (&quot;RISC-V: Add libgcc helpers for clz&quot;)<br>
&gt; Signed-off-by: Tuan Phan &lt;<a href=3D"mailto:tphan@ventanamicro.com"=
 target=3D"_blank">tphan@ventanamicro.com</a>&gt;<br>
<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank">daniel.kiper@oracle.com</a>&gt; but...<br>
<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/compiler-rt.c | 2 +-<br>
&gt;=C2=A0 1 file changed, 1 insertion(+), 1 deletion(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt=
.c<br>
&gt; index 2057c2e0c..55ae9f97e 100644<br>
&gt; --- a/grub-core/kern/compiler-rt.c<br>
&gt; +++ b/grub-core/kern/compiler-rt.c<br>
&gt; @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 for (; j; j &gt;&gt;=3D 1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if ((temp =3D val) &gt;&gt; j)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if ((temp =3D (val &gt;&gt; j)))<br>
<br>
... I will drop redundant brackets from here to be in line with things<br>
in the libgcc...<br>
<br>
Daniel<br></blockquote><div><br></div><div>Thanks for the review, I will dr=
op the redundant brackets.=C2=A0</div></div></div>

--0000000000003c3ab205ea2536c7--

