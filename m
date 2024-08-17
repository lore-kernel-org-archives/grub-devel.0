Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id BCD20C52D7F
	for <grub-devel@archiver.kernel.org>; Sat, 17 Aug 2024 15:56:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sfLmb-0002dQ-9F; Sat, 17 Aug 2024 11:56:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sfLmZ-0002cy-IL
 for grub-devel@gnu.org; Sat, 17 Aug 2024 11:55:59 -0400
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1sfLmX-0006iJ-MG
 for grub-devel@gnu.org; Sat, 17 Aug 2024 11:55:59 -0400
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2f3b8eb3df5so30096181fa.1
 for <grub-devel@gnu.org>; Sat, 17 Aug 2024 08:55:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1723910155; x=1724514955; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=lWIAkD9c27di60kBSTea/CxYVpPrLO7YMTEeimDiD2I=;
 b=KmViTtHUmqdRQrndOI0yBlzvBAZchuM6IWDUyYLjo2UDrIr5/mRNmCUDFlr5XF/6iQ
 nTKd2qb0HOdNWMjDy8d1ezf6wCTACPNOEmU7T0+9jOJV2tHOdVeVuc8Kz0j8k0ihwvbm
 Ann/vB8miSIYvorwIcaiJOcGWwHQOOupSNV1FAMffRiPn9iUSoJQSzLr+1u1ZFvZ2ADW
 Jzjlx3m60vsUP0V7qrO2SV8MDXriDfTFTAjCkYsohz0ZmW2cEfESJXBusNPB/RmjTkF/
 W3PypVgTN2k/i5GAaRJYZ4ldLZShxN7lZLODMEnzTr9024P+b9Ar6IsJlsvT0L+KjmzI
 b2zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1723910155; x=1724514955;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=lWIAkD9c27di60kBSTea/CxYVpPrLO7YMTEeimDiD2I=;
 b=LdQMl1d6Fwz2Wvc3k3jUYkKsaEhGCqBqPAlAmlekBDq/yvclYlxOt1hCcCCX8oSUJT
 E0OHuhnSS7WAEu0As0RE9RIX/BMyNWw4Bd60vCiiUhZPdvZWHDlFDcjuPGEn3luo46MJ
 vnYpcETBbXjJz3D+7EAgUhm8swIExOR4FVEpRBCb8+qb04wvlidlLLDWoWWVoPoQxuXq
 vy9F3d9FrBnmRQEMkwN7OwAkVPdZ+1kLFQrdeZCJ40fnpW1scWNizilnF+sblQubumS0
 rtK5v7J1ZMAKvy6OwBdK5ks3YyO3VeMC+8kr7AgRnDtSVq30wVlhKKr75UV6wtV2+MsE
 49ew==
X-Gm-Message-State: AOJu0YzG/QodDpGAE3cbeoFTPxNXPCEEtEeSO4vPIZLgFGckXIgckvWi
 B5QznJryZihXeDos4IkqYJwiBD7rxZ4qd8JOY9u0WYtIumWQcWeq3J5HBD+EtnagvpUQa6DN0aL
 P4XozcNM6I+FGSTI7pT49fBti5coQDQc8KC0=
X-Google-Smtp-Source: AGHT+IFHv9yFCL0ZWAaF/v/bNdugmU/15lSfi8YbiGsIy6tvrXiTzLr+kmZnPtu6JNHvzC6uiaFPKndpttffXoADRr8=
X-Received: by 2002:a2e:9c86:0:b0:2ef:216c:c97 with SMTP id
 38308e7fff4ca-2f3be59b7eemr40194941fa.19.1723910154992; Sat, 17 Aug 2024
 08:55:54 -0700 (PDT)
MIME-Version: 1.0
References: <CA+04=Db6cMxz-Rt01=pgSSD6XN+FUWdnOqT18qhFOi+R9NLpWw@mail.gmail.com>
 <CAEaD8JPQ-=VD5qE0rATO6c0uPXqoJ=c1kV6SG5drZa6LNfb7KQ@mail.gmail.com>
 <CA+04=Da8YbAsMhh01bPMJ7=nPB0zJp7iWZ6X2-_OHmvQcwpC7Q@mail.gmail.com>
In-Reply-To: <CA+04=Da8YbAsMhh01bPMJ7=nPB0zJp7iWZ6X2-_OHmvQcwpC7Q@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 17 Aug 2024 18:55:45 +0300
Message-ID: <CAEaD8JMazRKjMPNobm=2vK+1c7oSFdq1RWrdadLocAzTxsMpFw@mail.gmail.com>
Subject: Re: Feedback Request: Bug #63894 (2038 issue) Proposed Change
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::22a;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x22a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============0897520575095831658=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0897520575095831658==
Content-Type: multipart/alternative; boundary="00000000000069c566061fe31cd8"

--00000000000069c566061fe31cd8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I have adjusted grub functions to extend the range, I'll send then later
today

Le sam. 17 ao=C3=BBt 2024, 17:20, Andrew Hamilton <adhamilt@gmail.com> a =
=C3=A9crit :

> Thank you, I see now there are some functions I may be able to use
> already in the GRUB gnulib, I will investigate that.
>
> Thank you for the quick feedback!
>
> - Andrew
>
> On Sat, Aug 17, 2024 at 9:03=E2=80=AFAM Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> > No, it's license-incompatible. Please don't use that code.
> >
> > Le sam. 17 ao=C3=BBt 2024, 16:44, Andrew Hamilton <adhamilt@gmail.com> =
a
> =C3=A9crit :
> >>
> >> Hello,
> >>
> >> I'm thinking to try to address bug 63894 (grub_datetime2unixtime()
> >> still has the year 2038 problem):
> >> https://savannah.gnu.org/bugs/?63894
> >>
> >> I confirmed the issue is still partially present in
> >> include/grub/datetime.h... the following checks are still present and
> >> the issue mentioned local variable limitations are also still an
> >> issue:
> >>
> >> grub_datetime2unixtime (const struct grub_datetime *datetime,
> grub_int64_t *nix)
> >> {
> >>   grub_int32_t ret;
> >> ...
> >>   if (datetime->year > 2038 || datetime->year < 1901)
> >>     return 0;
> >> ...
> >>
> >> Simply changing the locals to 64-bit and removing the 2038 limit does
> >> not completely solve the issue, at some point past 2038 the result of
> >> this algorithm produces incorrect results.
> >>
> >> To completely solve the issue, I wanted to use the algorithm
> >> implemented by the Linux kernel in mktime64 (time.c around line 449):
> >>
> https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/k=
ernel/time/time.c?h=3Dv6.11-rc3
> >>
> >> Would it be acceptable to base the GRUB implementation on the Linux
> >> Kernel algorithm above?
> >>
> >> Thanks,
> >> Andrew
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000069c566061fe31cd8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I have adjusted grub functions to extend the range, I&#39=
;ll send then later today</div><br><div class=3D"gmail_quote"><div dir=3D"l=
tr" class=3D"gmail_attr">Le sam. 17 ao=C3=BBt 2024, 17:20, Andrew Hamilton =
&lt;<a href=3D"mailto:adhamilt@gmail.com">adhamilt@gmail.com</a>&gt; a =C3=
=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Thank you, I see now=
 there are some functions I may be able to use<br>
already in the GRUB gnulib, I will investigate that.<br>
<br>
Thank you for the quick feedback!<br>
<br>
- Andrew<br>
<br>
On Sat, Aug 17, 2024 at 9:03=E2=80=AFAM Vladimir &#39;phcoder&#39; Serbinen=
ko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" rel=3D"noreferre=
r">phcoder@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; No, it&#39;s license-incompatible. Please don&#39;t use that code.<br>
&gt;<br>
&gt; Le sam. 17 ao=C3=BBt 2024, 16:44, Andrew Hamilton &lt;<a href=3D"mailt=
o:adhamilt@gmail.com" target=3D"_blank" rel=3D"noreferrer">adhamilt@gmail.c=
om</a>&gt; a =C3=A9crit :<br>
&gt;&gt;<br>
&gt;&gt; Hello,<br>
&gt;&gt;<br>
&gt;&gt; I&#39;m thinking to try to address bug 63894 (grub_datetime2unixti=
me()<br>
&gt;&gt; still has the year 2038 problem):<br>
&gt;&gt; <a href=3D"https://savannah.gnu.org/bugs/?63894" rel=3D"noreferrer=
 noreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/?63894</a><br>
&gt;&gt;<br>
&gt;&gt; I confirmed the issue is still partially present in<br>
&gt;&gt; include/grub/datetime.h... the following checks are still present =
and<br>
&gt;&gt; the issue mentioned local variable limitations are also still an<b=
r>
&gt;&gt; issue:<br>
&gt;&gt;<br>
&gt;&gt; grub_datetime2unixtime (const struct grub_datetime *datetime, grub=
_int64_t *nix)<br>
&gt;&gt; {<br>
&gt;&gt;=C2=A0 =C2=A0grub_int32_t ret;<br>
&gt;&gt; ...<br>
&gt;&gt;=C2=A0 =C2=A0if (datetime-&gt;year &gt; 2038 || datetime-&gt;year &=
lt; 1901)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0return 0;<br>
&gt;&gt; ...<br>
&gt;&gt;<br>
&gt;&gt; Simply changing the locals to 64-bit and removing the 2038 limit d=
oes<br>
&gt;&gt; not completely solve the issue, at some point past 2038 the result=
 of<br>
&gt;&gt; this algorithm produces incorrect results.<br>
&gt;&gt;<br>
&gt;&gt; To completely solve the issue, I wanted to use the algorithm<br>
&gt;&gt; implemented by the Linux kernel in mktime64 (time.c around line 44=
9):<br>
&gt;&gt; <a href=3D"https://git.kernel.org/pub/scm/linux/kernel/git/torvald=
s/linux.git/tree/kernel/time/time.c?h=3Dv6.11-rc3" rel=3D"noreferrer norefe=
rrer" target=3D"_blank">https://git.kernel.org/pub/scm/linux/kernel/git/tor=
valds/linux.git/tree/kernel/time/time.c?h=3Dv6.11-rc3</a><br>
&gt;&gt;<br>
&gt;&gt; Would it be acceptable to base the GRUB implementation on the Linu=
x<br>
&gt;&gt; Kernel algorithm above?<br>
&gt;&gt;<br>
&gt;&gt; Thanks,<br>
&gt;&gt; Andrew<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"nor=
eferrer">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--00000000000069c566061fe31cd8--


--===============0897520575095831658==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0897520575095831658==--

