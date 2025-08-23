Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CF1D0CA0EFA
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 22:38:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upws6-00033e-71; Sat, 23 Aug 2025 18:38:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upws4-00033P-SP
 for grub-devel@gnu.org; Sat, 23 Aug 2025 18:38:00 -0400
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upws3-0004WY-4q
 for grub-devel@gnu.org; Sat, 23 Aug 2025 18:38:00 -0400
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-afcb72d51dcso433306566b.0
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 15:37:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755988677; x=1756593477; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hrt2pqbJOUhTgYAWkNwtEVZMGqJHT7YpcMCz5IzYIx4=;
 b=J2GfNPqjc/Ej/srYqDmaKS2h3Izkeco2zfVsg+CJ32zbN/R68iyX7QUtFyjQ1/yG1E
 HOvcIoxIoC8EYqHJZ3hmcRUAHhMxMmeo0zpJB5mHtnUCNs8rVNrUnnUPSAPkYaqJyHoW
 YmPmA0UwocTGk2veDAKcIyQYfWeReve361vhSM0c5wEhmbRjKOQGI3RNP4m9BeH5aUfR
 ACoMcdglIZ3fgmHwJuDpPRjLMU1BaD88XHL+uYFwpaGszy87U/zhPgIlK1lqtBl5jfwe
 jHszmthXPb5otRzsd2OYUZCTbxlW56i7js/rUP+7YKzM12zxaN+stmZtdpijTkUffxDN
 e+6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755988677; x=1756593477;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hrt2pqbJOUhTgYAWkNwtEVZMGqJHT7YpcMCz5IzYIx4=;
 b=FquOPJqpP3lRtYkWvVQAYRnQ8Hkw8K6VWJVWE5TYsOHiSJSnV3QDRcwQpCcgM+zUUh
 Z3G8RRp7T9yfeCC8g3hdu5SH3Xz9ZVqWyCv3t1BwhLsutvmL8IDqhF4XEo9ai9RPSiGw
 zXMPqRln+eZ1H6Vuz9yedGzOeD0sm3+xS2UYzEjBIWU84Fy2HkgidjglDWQfuTYcs0mG
 oC3Mrg31C0D7dd2h+IWMkyVgt+ty0zfp1wbBmwYpaiM4LNtd1KFOw7vRZFRV4zwBWUec
 OKn9msnP3dtsW/Tj+204SdjcOA0HBBRnIAULeXSw5zqBGIkRwi/u35YFNospMwzp2+UU
 gucQ==
X-Gm-Message-State: AOJu0YxE5Bs8zlX+Mx+/gGzz8d0NpAYysBPf7LsVDvfgoH+iJS5Jd94Z
 Pv41m+8Hz5Hu5YZ9N/Zi0awDA4M5bgb9KQbfrbrAPC85eraiPZcX4XEdcXHF98DY77Rp+I/jBdz
 sq3GbGrUBfb1I3NCIosv8zEMJU3TNc6DEyiWW
X-Gm-Gg: ASbGnctyfi9/f0pu0Ccsvj+13VUIUjeYDxVawiKeZpRkK5tLtNfmk4p1w3FxfjQWye5
 7VLRxH18FnOESlhbLzlTQY4Hqnvs+2xDtcjYtY9X9IbK1kmkGj4nEbWO9JnU24fUVkszhrpb9sD
 DMrHFfYi9ckeN40oUXfkPFAyIliKFzNWGs83B/QDn5XnqnvWKyz3FFmyOWqHAZQcXb/FSMjENEv
 gqstpc=
X-Google-Smtp-Source: AGHT+IFOv/lWLdyclodMjSXuZVILX14uXuIXS3Lf6J74xJJIVPeCctgue7hp2w16zv94XZZkLHNUqN6+ZGood3gN4/0=
X-Received: by 2002:a17:907:972a:b0:afd:d62f:939 with SMTP id
 a640c23a62f3a-afe29047b3emr665046466b.36.1755988677323; Sat, 23 Aug 2025
 15:37:57 -0700 (PDT)
MIME-Version: 1.0
References: <20250823212221.61966-1-adhamilt@gmail.com>
 <20250823212221.61966-2-adhamilt@gmail.com>
 <87o6s5k90q.fsf@gmail.com>
 <CA+04=DaFCpYNHn0RGLOSHhUTXa2AfBqAhNSJ=TkvctcSRwrZPw@mail.gmail.com>
 <875xedk6pw.fsf@gmail.com>
In-Reply-To: <875xedk6pw.fsf@gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 23 Aug 2025 17:37:45 -0500
X-Gm-Features: Ac12FXya4XSPoMfNw1YL7U7k6lnvfwKc72koekt3VaU0hACFY2PzSiysZVJElLE
Message-ID: <CA+04=Da3HNu_bz+pDa_1P1J3GDuTX-qBvKW5DT+MmzcLXWX1ag@mail.gmail.com>
Subject: Re: [PATCH 1/1] bootstrap: Ensure shallow GNULIB clone Works on Newer
 GIT
To: Collin Funk <collin.funk1@gmail.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, ghetman@gmail.com
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62f.google.com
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
Content-Type: multipart/mixed; boundary="===============4402032796977561878=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4402032796977561878==
Content-Type: multipart/alternative; boundary="000000000000576f93063d0ff9ff"

--000000000000576f93063d0ff9ff
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Ah, thank you for clarifying and the great suggestion.

I'll pull in the latest bootstrap from gnulib and send it out for review
hopefully this evening for the Grub maintainer's consideration.

Thank you!
Andrew

On Sat, Aug 23, 2025 at 5:34=E2=80=AFPM Collin Funk <collin.funk1@gmail.com=
> wrote:

> Andrew Hamilton <adhamilt@gmail.com> writes:
>
> > Thank you for the input, I considered updating the bootstrap script fro=
m
> > GNULIB to latest but decided it may be considered a higher risk change
> for
> > the upcoming 2.14 release.  Maybe I should investigate this further.
> >
> > Do you happen to know if there is any dependency between the newer
> > bootstrap script and the latest GNULIB version? If not, I can give it a
> > shot to pull in the latest bootstrap script if Daniel thinks that is
> still
> > within scope for 2.14.
>
> I am not active in Grub development, so I will defer anything related to
> the release process/safe changes to them.
>
> But I am a Gnulib committer, so the questions regarding bootstrap are in
> my wheelhouse (somewhat :P). The bootstrap script imports files based on
> a gnulib submodule (see GNU Grep, Coreutils, etc.) or, in Grub's case,
> GNULIB_REVISION in bootstrap.conf. It doesn't depend on anything else in
> Gnulib. It simply clones Gnulib, checks-out the correct commit, then
> runs autoreconf, libtoolize, autopoint, or whatever else the package
> uses.
>
> Generally GNU packages do not distribute the bootstrap script in
> tarballs as they should contain all Gnulib source files and the
> generated configure script. This allows someone to build the package
> without having autoconf, automake, etc. installed.
>
> That is the long way of explaining that updating bootstrap should not be
> problematic. :)
>
> Collin
>

--000000000000576f93063d0ff9ff
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Ah, thank you for clarifying and the great suggestion.<div=
><br></div><div>I&#39;ll pull in the latest bootstrap from gnulib and send =
it out for review hopefully this evening for the Grub maintainer&#39;s cons=
ideration.</div><div><br></div><div>Thank you!</div><div>Andrew</div></div>=
<br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=
=3D"gmail_attr">On Sat, Aug 23, 2025 at 5:34=E2=80=AFPM Collin Funk &lt;<a =
href=3D"mailto:collin.funk1@gmail.com">collin.funk1@gmail.com</a>&gt; wrote=
:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.=
8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Andrew Hamilto=
n &lt;<a href=3D"mailto:adhamilt@gmail.com" target=3D"_blank">adhamilt@gmai=
l.com</a>&gt; writes:<br>
<br>
&gt; Thank you for the input, I considered updating the bootstrap script fr=
om<br>
&gt; GNULIB to latest but decided it may be considered a higher risk change=
 for<br>
&gt; the upcoming 2.14 release.=C2=A0 Maybe I should investigate this furth=
er.<br>
&gt;<br>
&gt; Do you happen to know if there is any dependency between the newer<br>
&gt; bootstrap script and the latest GNULIB version? If not, I can give it =
a<br>
&gt; shot to pull in the latest bootstrap script if Daniel thinks that is s=
till<br>
&gt; within scope for 2.14.<br>
<br>
I am not active in Grub development, so I will defer anything related to<br=
>
the release process/safe changes to them.<br>
<br>
But I am a Gnulib committer, so the questions regarding bootstrap are in<br=
>
my wheelhouse (somewhat :P). The bootstrap script imports files based on<br=
>
a gnulib submodule (see GNU Grep, Coreutils, etc.) or, in Grub&#39;s case,<=
br>
GNULIB_REVISION in bootstrap.conf. It doesn&#39;t depend on anything else i=
n<br>
Gnulib. It simply clones Gnulib, checks-out the correct commit, then<br>
runs autoreconf, libtoolize, autopoint, or whatever else the package<br>
uses.<br>
<br>
Generally GNU packages do not distribute the bootstrap script in<br>
tarballs as they should contain all Gnulib source files and the<br>
generated configure script. This allows someone to build the package<br>
without having autoconf, automake, etc. installed.<br>
<br>
That is the long way of explaining that updating bootstrap should not be<br=
>
problematic. :)<br>
<br>
Collin<br>
</blockquote></div>

--000000000000576f93063d0ff9ff--


--===============4402032796977561878==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4402032796977561878==--

