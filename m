Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4C592C369A2
	for <grub-devel@archiver.kernel.org>; Thu, 10 Apr 2025 15:35:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u2tvQ-0008C8-68; Thu, 10 Apr 2025 11:34:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2tvM-0008BP-Fg
 for grub-devel@gnu.org; Thu, 10 Apr 2025 11:34:42 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u2tvJ-0007H0-RM
 for grub-devel@gnu.org; Thu, 10 Apr 2025 11:34:40 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-54d3ee30af1so634184e87.0
 for <grub-devel@gnu.org>; Thu, 10 Apr 2025 08:34:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744299275; x=1744904075; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hQUNU32d/5dEgMz0Bz2oj3ZJqMWzWE2LSYM6X+DHItc=;
 b=nAiZAoV+UEfyIKbOqdXBTROhsPrY07ujor3jVu/EOc7Qs0NB04BjWxC1Fzd5CmTKvS
 CnRz2TnZA0RFyc3UBi29kI5Xnc2U4R/2ee29/1SjX48q51xQFt7gWIBU7Ja9j7VFMffR
 LfldkNEngGbVRDy3T1CMk6LUPoPuPsd3kVidv+YeLjfa+ORAZRHNc6aWHX5GRfLe7xBB
 DFOq8OROX90dgHDVhfnE8YxiOJ7CXu1qu51kGNka7d+rI1ewIAHlkyEngAGncISfctfA
 g9m7sARtLudv814/QSxldvA3rTRX6hTwl+4T5lqjt6sQRMOwWce9tnyaE08y8Zn6mcle
 9DHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744299275; x=1744904075;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hQUNU32d/5dEgMz0Bz2oj3ZJqMWzWE2LSYM6X+DHItc=;
 b=qWUOFOoChZ3/VEurGiQSSYGzMF6yFQdGt/IlyDDtemgR7yI2OUICFTzNjXGZ8il8Mj
 rWT/xxEduqjiLqT3DlrNPK8Sm+pcY1hLB4mTo5+mlrHd4T7Sr9mvFzCZp0T66usK+5C/
 hAh3wBxwAWnn+c/xYueqyJJO4uOMvq6qMF5jYx53emCHPRAFjD+/tO3nVkqrvNod8oDr
 pvnsQB17cHmTSrw0aK6FNr+4cNzbvdWR7bi4Sdcxz2bjemQjQZMI9KXFbu8e19L04rZk
 z/qmUyE5wDtWedB408mGulUgdDFSpkuWwpwSFvRgYiO39DrG4BU+9r4Fena9GzbcZAVA
 b4xA==
X-Gm-Message-State: AOJu0Yy16P07vS+LADwrJGA8bP4yluTnuLUWKBiSLEj7+34WBejZx5pu
 83IMzLT4nR2DbXVBb27W/2g8qwfd29QODK/UfIFspUZlzFRaBfQKVdsnAJEcyzTHymBh3Rlnq7D
 3/JDFl4lqaoAE06vK+a61EcUkrCEVlPwO
X-Gm-Gg: ASbGncuCW06ihJQ0DyJ/vo4zzsK3FdbrzCXRFQrPXSnIqOnGYOni8v8wxNReutmp+UZ
 d5bYESZyHSUO09OjIUmxwrH3MxZ0KmqiD5rZxuFauaE4q0dBkjTbVeFdv0SiYO4gqoX+bFyOJ+G
 vh4dpN7aChnCbZk5WWIAg=
X-Google-Smtp-Source: AGHT+IGHEKaxoA//gY7F/87oX7ou5qQ8hWNd/qhqK+QKpwrlVQGyvS9uuUlMVlemyz8yKnNcYB34oTSe0ghjq5w8SL0=
X-Received: by 2002:a05:6512:2250:b0:549:7145:5d34 with SMTP id
 2adb3069b0e04-54cb688ab96mr1090666e87.47.1744299274867; Thu, 10 Apr 2025
 08:34:34 -0700 (PDT)
MIME-Version: 1.0
References: <20250410104545.3758686-1-phcoder@gmail.com>
 <20250410153239.nvdjv2dmz6yjh2zf@tomti.i.net-space.pl>
In-Reply-To: <20250410153239.nvdjv2dmz6yjh2zf@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 10 Apr 2025 18:34:26 +0300
X-Gm-Features: ATxdqUFsJVsUo5b3MGH4M6bnuLHiBPAhNsVqAfst281oZNhL2ENzAlScdkcj1lk
Message-ID: <CAEaD8JPagk1MNvC=ZZ8toPhBY5UZzf2wTkQdRCBAhpzi5XQJ4g@mail.gmail.com>
Subject: Re: [PATCH] ia64: Disable optimizations using floating-point
 arithmetics
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============1371154373680908973=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1371154373680908973==
Content-Type: multipart/alternative; boundary="000000000000a9240406326e5275"

--000000000000a9240406326e5275
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Regards
Vladimir 'phcoder' Serbinenko

Le jeu. 10 avr. 2025, 18:32, Daniel Kiper <dkiper@net-space.pl> a =C3=A9cri=
t :

> On Thu, Apr 10, 2025 at 01:45:37PM +0300, Vladimir Serbinenko wrote:
> > They don't work in ski emulator and we don't really need them
> >
> > Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>
> > ---
> >  configure.ac                | 4 ++--
> >  grub-core/Makefile.core.def | 2 +-
> >  2 files changed, 3 insertions(+), 3 deletions(-)
> >
> > diff --git a/configure.ac b/configure.ac
> > index 25f3ff932..ecb8bc666 100644
> > --- a/configure.ac
> > +++ b/configure.ac
> > @@ -933,9 +933,9 @@ if test x"$platform" !=3D xemu ; then
> >
> [grub_cv_target_cc_soft_float=3D"-march=3Drv64imac_zicsr_zifencei -mabi=
=3Dlp64"],
> [])
> >      fi
> >      if test "x$target_cpu" =3D xia64; then
> > -       CFLAGS=3D"$TARGET_CFLAGS -mno-inline-float-divide -mno-inline-s=
qrt
> -Werror"
> > +       CFLAGS=3D"$TARGET_CFLAGS -mno-inline-int-divide
> -mno-inline-float-divide -mno-inline-sqrt -Werror"
> >         AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
> > -
> [grub_cv_target_cc_soft_float=3D"-mno-inline-float-divide -mno-inline-sqr=
t"],
> [])
> > +
> [grub_cv_target_cc_soft_float=3D"-mno-inline-int-divide
> -mno-inline-float-divide -mno-inline-sqrt"], [])
>
> I think you are dealing with int instead of float. I suppose the subject
> has to be fixed.
>
-minline-int-divide replaced integer divisions with floating point
operations. So it does use for arithmetic despite its name


> Daniel
>

--000000000000a9240406326e5275
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><div><br></div><div><br></div><div data-smartmail=3D=
"gmail_signature">Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br></div=
><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" clas=
s=3D"gmail_attr">Le jeu. 10 avr. 2025, 18:32, Daniel Kiper &lt;<a href=3D"m=
ailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; a =C3=A9crit=C2=A0:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">On Thu, Apr 10, 2025 at 01:45:37PM =
+0300, Vladimir Serbinenko wrote:<br>
&gt; They don&#39;t work in ski emulator and we don&#39;t really need them<=
br>
&gt;<br>
&gt; Signed-off-by: Vladimir Serbinenko &lt;<a href=3D"mailto:phcoder@gmail=
.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 <a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 | 4 ++--<br>
&gt;=C2=A0 grub-core/Makefile.core.def | 2 +-<br>
&gt;=C2=A0 2 files changed, 3 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/<a href=3D"http://configure.ac" rel=3D"noreferrer norefer=
rer" target=3D"_blank">configure.ac</a> b/<a href=3D"http://configure.ac" r=
el=3D"noreferrer noreferrer" target=3D"_blank">configure.ac</a><br>
&gt; index 25f3ff932..ecb8bc666 100644<br>
&gt; --- a/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a><br>
&gt; +++ b/<a href=3D"http://configure.ac" rel=3D"noreferrer noreferrer" ta=
rget=3D"_blank">configure.ac</a><br>
&gt; @@ -933,9 +933,9 @@ if test x&quot;$platform&quot; !=3D xemu ; then<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 [grub_cv_target_cc_soft_float=3D&quot;-march=3Drv64imac_zicsr=
_zifencei -mabi=3Dlp64&quot;], [])<br>
&gt;=C2=A0 =C2=A0 =C2=A0 fi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if test &quot;x$target_cpu&quot; =3D xia64; then<b=
r>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;$TARGET_CFLAGS -mno-inline-=
float-divide -mno-inline-sqrt -Werror&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0CFLAGS=3D&quot;$TARGET_CFLAGS -mno-inline-=
int-divide -mno-inline-float-divide -mno-inline-sqrt -Werror&quot;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[=
]], [[]])],<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 [grub_cv_target_cc_soft_float=3D&quot;-mno-inline-float-divide -mno=
-inline-sqrt&quot;], [])<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 [grub_cv_target_cc_soft_float=3D&quot;-mno-inline-int-divide -mno-i=
nline-float-divide -mno-inline-sqrt&quot;], [])<br>
<br>
I think you are dealing with int instead of float. I suppose the subject<br=
>
has to be fixed.<br></blockquote></div></div><div dir=3D"auto">-minline-int=
-divide replaced integer divisions with floating point operations. So it do=
es use for arithmetic despite its name</div><div dir=3D"auto"><br></div><di=
v dir=3D"auto"><div class=3D"gmail_quote gmail_quote_container"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">
<br>
Daniel<br>
</blockquote></div></div></div>

--000000000000a9240406326e5275--


--===============1371154373680908973==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1371154373680908973==--

