Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 2D9141099B30
	for <grub-devel@archiver.kernel.org>; Fri, 20 Mar 2026 21:55:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1w3hoF-00041B-5z; Fri, 20 Mar 2026 17:55:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1w3hoD-00040k-Rl
 for grub-devel@gnu.org; Fri, 20 Mar 2026 17:55:09 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1w3hoB-0002CH-Fg
 for grub-devel@gnu.org; Fri, 20 Mar 2026 17:55:09 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-38bda6da51cso18315621fa.3
 for <grub-devel@gnu.org>; Fri, 20 Mar 2026 14:55:06 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1774043705; cv=none;
 d=google.com; s=arc-20240605;
 b=SZctN+TEi9gKpoABbm1TWYScuImQ9S9082SGVPo3sb4CF5m0OrjbrBG8PmUXg6AmCl
 oa08RcOWtnPPSZ1icd95XEfwH4b1SxIzWKO6ZTHumCnNvxDMVf7FhLBps7ErnBYHq5aw
 L3fym20D2WJg12eMg8j5R0k+E7v3fUjuzB03t/7z0WLEWdUtqJUTV+N+2qvVJqOfd77J
 cTOhjVFcSDiF7CUsTGgvKwA3NlQavkrbtVUydzFezhLYd9XO75DncESt3UP1K9h0eMW5
 SPHDa99YhEOwft2yj2HXsD5h9tGZdKjf/1Ycd3JzsH4SD+9mmezpVkeqhTOZ3r4gS/oo
 EaUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20240605; 
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :dkim-signature;
 bh=ADPuJYMMqOmk0RiPBkV1klyILS7BzgQZc0qXeMcZWx0=;
 fh=pISVtopjlPdgx9oNLoJWnjmq3Pqm8YVUtkp9igxWJFA=;
 b=ZPcl2OtzHUxeTtfzrDZny7JXFY+f5LWxKtQ6JsfE+3rr36EHCQwweasReKOA0uDWBz
 Ll9kV4+OXuLPAJkvzWrc6qai5qa4Hte6WO3dInk160jlhJNzarIVzPUI9nHXL/kWtL5A
 pe4smb0+jA2aCDs6x4MS1r4cME2hVLyMzEX2dTKd1QZlC7q4vgPOtU+IrPU4kS704PyC
 wMGDqzrO46uz2hz5fguwb7nfe9NeLtq57bz0GGJxjGtqOzJbpOE2unSqV6w8H1zvjGMJ
 IsxT0hvNs/YzyALc1T0Ml5m6omq8DKz1iEgO0hgKrMsDOytdyqU/BlSXBmp0Y3VYnAov
 O/Mg==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1774043705; x=1774648505; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ADPuJYMMqOmk0RiPBkV1klyILS7BzgQZc0qXeMcZWx0=;
 b=fPyVwjhYNs0e/4ihrpk4zb9Q8jIKNnsB2BfNQU+3gmfME+T6TQte4dA4AxugGqca2S
 fjc7kPc+GsmGEs5/xYlHkMJAn1ca/+bFmTzmgtwfu5O3+hJel9Jj9O6IveVCk8ZSovhg
 omVrtDUGnscHA4tbI59QjtiDNT/4HvCMcOMj4jeXSw6KgzXUpaHRooxINZmTxjvlL58B
 NVyD1zZhz9PxwACDlzRD3WnQ/0biT12n865HWk+TO3Ip6g/0N5tBd3F1DFe3z3nY1O0G
 ftk0HcgIDf0iHtZcFdfG+rjjtSYVTr+G36UqCqFlq7nwFooGQROk9YI+hkv3Y3K9Szht
 D+9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1774043705; x=1774648505;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ADPuJYMMqOmk0RiPBkV1klyILS7BzgQZc0qXeMcZWx0=;
 b=P+AHLYMdSxJERSF1Yt9/kDpqgMpBOqHw5CWaCnTst2KXwSITVGD0LMcKHvtbKw5sCO
 0szlw38oygOVrXXrdnjV2JDbPxeGtEpMZFzO8CNOjD1V2GXnF1woxQM/3ZS3QdkPmXZ+
 GGZ0R0seRpbGqA3agjo8mFz1+mQvq63QOyQjYXogouvLrsxxD/K1j787rkJ5cDZZd+tA
 rThyL7wlLcl3ndR5u61MN7ZOdOM+GSF+lbqyd/tk41Z5sRYUnfaEH2wF7oUeKiqbTcuC
 jJ55DKu4Q4fP1t+mhmpUYyRt4IvRkcmLI2J7g2GYM2xYJEH/nn4Df1NdK0iLmB4iYfLD
 hD3Q==
X-Gm-Message-State: AOJu0Yy+yM8gMTAEj88eXjwc3LoTII9KrrMgMbVO78imBUbilJNCN2fu
 bbZdRMADZERle7c8Pqev8HjFEfH/G4W1Tfs/bQ3QS1XZVCzuqpE/Ilbj7hPwc7AeQ/oL1l2K4iw
 YJAHT8AV5OXW9B199XOSZuxPCTUGb1TlCzuQC
X-Gm-Gg: ATEYQzwjebCmt+az0SA5PMWLB5LTt3N+nrmo3mDIZe6XXHtAE7kJjzDVMyUBGhTspha
 NMs0H9DRBQ70AngIBdX6Vp7X/NkbCD1YC1xnKblkvDAbTfiOLprHF4vybCvn9jP105hXZuxAPJy
 JQjU4MAiRaBQOYA5ldA0Q3b7B5fgjgrN77EnV/yXeaVExWywWOMD025KIo7facMdPpAMFOhkWte
 o5+edQEyHfWRrMzfWPp85ofc8Bcs1c7+0dpVVd2CtZf+6JDFmtkTYaJWy7402dW0F41PNQNzfsF
 vU6zR5pSplIZ5XK/NOe5YEwpig==
X-Received: by 2002:a05:651c:551:b0:388:103f:8448 with SMTP id
 38308e7fff4ca-38bf972ba55mr16978281fa.28.1774043704304; Fri, 20 Mar 2026
 14:55:04 -0700 (PDT)
MIME-Version: 1.0
References: <20260320144415.411971-1-tgamblin@baylibre.com>
 <SNtk8fPUM0mP3xG30QRRs9JtVd_BTzM2wMo4ZVbO5BKfwhFx052SGrI5u4PzB67fFcsdBp3SyGks2k0_E71_3aGtD641cA60B4XmrEBHLmk=@montleon.com>
In-Reply-To: <SNtk8fPUM0mP3xG30QRRs9JtVd_BTzM2wMo4ZVbO5BKfwhFx052SGrI5u4PzB67fFcsdBp3SyGks2k0_E71_3aGtD641cA60B4XmrEBHLmk=@montleon.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 21 Mar 2026 00:54:54 +0300
X-Gm-Features: AaiRm50d_ieOfoZKneO2-c_M0GwPvT-nRPfko3jjMwqzrwfepvBuCj9NAY5DYw0
Message-ID: <CAEaD8JOp0bpRxG9ShrdzvKZ-YVfMx7N981mgXrTcwLqdG5aNoQ@mail.gmail.com>
Subject: Re: [PATCH] Use medany instead of large model for RISCV
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, WEIRD_PORT=0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============2624652107805599364=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2624652107805599364==
Content-Type: multipart/alternative; boundary="000000000000cfaa20064d7bbc0b"

--000000000000cfaa20064d7bbc0b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

We prefer to use large model. Did you try my patch with using ET_DYN?
https://lists.libreplanet.org/archive/html/grub-devel/2025-04/msg00093.html

Regards
Vladimir 'phcoder' Serbinenko

Le ven. 20 mars 2026, 21:48, Jason Montleon via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

>
>
>
>
> On Friday, March 20th, 2026 at 10:44 AM, Trevor Gamblin <
> tgamblin@baylibre.com> wrote:
>
> > From: Jason Montleon <jason@montleon.com>
> >
> > Upstream-Status: Submitted [https://savannah.gnu.org/bugs/?65909]
> >
> > Signed-off-by: Jason Montleon <jason@montleon.com>
> > Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
> > ---
> > We have recently added this to the openembedded-core layer to help with
> RISC-V
> > builds on certain platforms (e.g. the VisionFive 2). I have left the
> patch as it
> > is there, including the link to the original bug submission and the
> author's
> > attribution. Jason, if you would like to change the attribution or
> anything
> > about the patch, let me know and I can re-submit.
>
> Hi Trevor,
> Fedora is still using this patch and it is working for us.
>
> https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/0283-Use-medany-i=
nstead-of-large-model-for-RISCV.patch
>
> I did want to share that we revisited building with large model and
> managed to get it to build. This resulted in a smaller binary with far
> fewer relocations.
> That work is at
> http://fedora.riscv.rocks:3000/rpms/grub2/commits/branch/main-riscv64-lar=
ge-code
>
> I am not sure if one approach would be preferred over the other.
>
> >  configure.ac | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/configure.ac b/configure.ac
> > index d19fb625d..2a070c577 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -1675,7 +1675,7 @@ fi]
> >
> >  CFLAGS=3D"$TARGET_CFLAGS"
> >
> > -if test "$target_cpu" =3D x86_64 || test "$target_cpu" =3D sparc64 || =
test
> "$target_cpu" =3D riscv64 ; then
> > +if test "$target_cpu" =3D x86_64 || test "$target_cpu" =3D sparc64 ; t=
hen
> >    # Use large model to support 4G memory
> >    AC_CACHE_CHECK([whether option -mcmodel=3Dlarge works],
> grub_cv_cc_mcmodel, [
> >      CFLAGS=3D"$TARGET_CFLAGS -mcmodel=3Dlarge"
> > @@ -1685,9 +1685,11 @@ if test "$target_cpu" =3D x86_64 || test
> "$target_cpu" =3D sparc64 || test "$target_
> >    ])
> >    if test "x$grub_cv_cc_mcmodel" =3D xyes; then
> >      TARGET_CFLAGS=3D"$TARGET_CFLAGS -mcmodel=3Dlarge"
> > -  elif test "$target_cpu" =3D sparc64 || test "$target_cpu" =3D riscv6=
4;
> then
> > +  elif test "$target_cpu" =3D sparc64; then
> >      TARGET_CFLAGS=3D"$TARGET_CFLAGS -mcmodel=3Dmedany"
> >    fi
> > +elif test "$target_cpu" =3D riscv64 ; then
> > +    TARGET_CFLAGS=3D"$TARGET_CFLAGS -mcmodel=3Dmedany"
> >  fi
> >
> >  # Stack smashing protector.
> > --
> > 2.53.0
> >
> >
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000cfaa20064d7bbc0b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>We prefer to use large model. Did you try my patch w=
ith using ET_DYN? <a href=3D"https://lists.libreplanet.org/archive/html/gru=
b-devel/2025-04/msg00093.html">https://lists.libreplanet.org/archive/html/g=
rub-devel/2025-04/msg00093.html</a></div><div><br></div><div data-smartmail=
=3D"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></=
div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"=
ltr" class=3D"gmail_attr">Le ven. 20 mars 2026, 21:48, Jason Montleon via G=
rub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-devel@gnu.org</a>&=
gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
<br>
<br>
<br>
On Friday, March 20th, 2026 at 10:44 AM, Trevor Gamblin &lt;<a href=3D"mail=
to:tgamblin@baylibre.com" target=3D"_blank" rel=3D"noreferrer">tgamblin@bay=
libre.com</a>&gt; wrote:<br>
<br>
&gt; From: Jason Montleon &lt;<a href=3D"mailto:jason@montleon.com" target=
=3D"_blank" rel=3D"noreferrer">jason@montleon.com</a>&gt;<br>
&gt; <br>
&gt; Upstream-Status: Submitted [<a href=3D"https://savannah.gnu.org/bugs/?=
65909" rel=3D"noreferrer noreferrer" target=3D"_blank">https://savannah.gnu=
.org/bugs/?65909</a>]<br>
&gt; <br>
&gt; Signed-off-by: Jason Montleon &lt;<a href=3D"mailto:jason@montleon.com=
" target=3D"_blank" rel=3D"noreferrer">jason@montleon.com</a>&gt;<br>
&gt; Signed-off-by: Trevor Gamblin &lt;<a href=3D"mailto:tgamblin@baylibre.=
com" target=3D"_blank" rel=3D"noreferrer">tgamblin@baylibre.com</a>&gt;<br>
&gt; ---<br>
&gt; We have recently added this to the openembedded-core layer to help wit=
h RISC-V<br>
&gt; builds on certain platforms (e.g. the VisionFive 2). I have left the p=
atch as it<br>
&gt; is there, including the link to the original bug submission and the au=
thor&#39;s<br>
&gt; attribution. Jason, if you would like to change the attribution or any=
thing<br>
&gt; about the patch, let me know and I can re-submit.<br>
<br>
Hi Trevor,<br>
Fedora is still using this patch and it is working for us.<br>
<a href=3D"https://src.fedoraproject.org/rpms/grub2/blob/rawhide/f/0283-Use=
-medany-instead-of-large-model-for-RISCV.patch" rel=3D"noreferrer noreferre=
r" target=3D"_blank">https://src.fedoraproject.org/rpms/grub2/blob/rawhide/=
f/0283-Use-medany-instead-of-large-model-for-RISCV.patch</a><br>
<br>
I did want to share that we revisited building with large model and managed=
 to get it to build. This resulted in a smaller binary with far fewer reloc=
ations. <br>
That work is at <a href=3D"http://fedora.riscv.rocks:3000/rpms/grub2/commit=
s/branch/main-riscv64-large-code" rel=3D"noreferrer noreferrer" target=3D"_=
blank">http://fedora.riscv.rocks:3000/rpms/grub2/commits/branch/main-riscv6=
4-large-code</a><br>
<br>
I am not sure if one approach would be preferred over the other.<br>
<br>
&gt;=C2=A0 <a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a> | 6 ++++--<br>
&gt;=C2=A0 1 file changed, 4 insertions(+), 2 deletions(-)<br>
&gt; <br>
&gt; diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer norefer=
rer" target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" r=
el=3D"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
&gt; index d19fb625d..2a070c577 100644<br>
&gt; --- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a><br>
&gt; +++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a><br>
&gt; @@ -1675,7 +1675,7 @@ fi]<br>
&gt; <br>
&gt;=C2=A0 CFLAGS=3D&quot;$TARGET_CFLAGS&quot;<br>
&gt; <br>
&gt; -if test &quot;$target_cpu&quot; =3D x86_64 || test &quot;$target_cpu&=
quot; =3D sparc64 || test &quot;$target_cpu&quot; =3D riscv64 ; then<br>
&gt; +if test &quot;$target_cpu&quot; =3D x86_64 || test &quot;$target_cpu&=
quot; =3D sparc64 ; then<br>
&gt;=C2=A0 =C2=A0 # Use large model to support 4G memory<br>
&gt;=C2=A0 =C2=A0 AC_CACHE_CHECK([whether option -mcmodel=3Dlarge works], g=
rub_cv_cc_mcmodel, [<br>
&gt;=C2=A0 =C2=A0 =C2=A0 CFLAGS=3D&quot;$TARGET_CFLAGS -mcmodel=3Dlarge&quo=
t;<br>
&gt; @@ -1685,9 +1685,11 @@ if test &quot;$target_cpu&quot; =3D x86_64 || t=
est &quot;$target_cpu&quot; =3D sparc64 || test &quot;$target_<br>
&gt;=C2=A0 =C2=A0 ])<br>
&gt;=C2=A0 =C2=A0 if test &quot;x$grub_cv_cc_mcmodel&quot; =3D xyes; then<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -mcmodel=3Dla=
rge&quot;<br>
&gt; -=C2=A0 elif test &quot;$target_cpu&quot; =3D sparc64 || test &quot;$t=
arget_cpu&quot; =3D riscv64; then<br>
&gt; +=C2=A0 elif test &quot;$target_cpu&quot; =3D sparc64; then<br>
&gt;=C2=A0 =C2=A0 =C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -mcmodel=3Dme=
dany&quot;<br>
&gt;=C2=A0 =C2=A0 fi<br>
&gt; +elif test &quot;$target_cpu&quot; =3D riscv64 ; then<br>
&gt; +=C2=A0 =C2=A0 TARGET_CFLAGS=3D&quot;$TARGET_CFLAGS -mcmodel=3Dmedany&=
quot;<br>
&gt;=C2=A0 fi<br>
&gt; <br>
&gt;=C2=A0 # Stack smashing protector.<br>
&gt; --<br>
&gt; 2.53.0<br>
&gt; <br>
&gt; <br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000cfaa20064d7bbc0b--


--===============2624652107805599364==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2624652107805599364==--

