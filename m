Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86B44CA101F
	for <grub-devel@archiver.kernel.org>; Wed, 10 Sep 2025 12:57:53 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uwKOE-0000ms-GE; Wed, 10 Sep 2025 08:57:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1uwKO9-0000i2-F3
 for grub-devel@gnu.org; Wed, 10 Sep 2025 08:57:29 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hector.cao@canonical.com>)
 id 1uwKO1-0000t2-07
 for grub-devel@gnu.org; Wed, 10 Sep 2025 08:57:28 -0400
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 78BD34196F
 for <grub-devel@gnu.org>; Wed, 10 Sep 2025 12:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1757509036;
 bh=CyIL2x52IVpMr4rTQ3v95hJAK3v4BDTxvCDqnEa+ZIY=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=N4/78514ASFY6wX8jeNevV0/ZTsA9vXjnIXh2h9l0lCYX1gR4ilNamF8wYqALC8Ui
 oCKX8y+UiLQ74qEI1YAHUYwpxCENYsbkxE7aNr3s92AShKsLMk1ds9PwLucv/OtiPW
 +Dt+qkHwE9h4OGzNuhdfGzoji0iV2wYct3nLeWscV5SYbqUoRgt9mnMvkhtr5b6C9a
 WW54xwHhx3qRoNqnQeq9hNvxS2wawORHVFDOWIW9QpegEOo3qh3YH8szwArSytyyKH
 x7ghBgvUbTNx0dIcayVod27ObZNCNBuabumRWmtnSRjw1gFZMW+mFLH2yIgR+Z8wCa
 qr7Z0LYfmOsxg==
Received: by mail-ed1-f71.google.com with SMTP id
 4fb4d7f45d1cf-62cb48e0f1eso1578467a12.0
 for <grub-devel@gnu.org>; Wed, 10 Sep 2025 05:57:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757509031; x=1758113831;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=CyIL2x52IVpMr4rTQ3v95hJAK3v4BDTxvCDqnEa+ZIY=;
 b=stQkNvRFwT1qkVoiw616ws+6muozn6JasMUg0OKzhitq9znJiQCdpODkfxMTBQAGJP
 uX4DGyX3uUW2cxs7H4XNupfHKIjPyXbwwsoypYkRDHLVhGwh4ClEo0zQwmXLgLVUUkdW
 2NG+06ERY97c0xLUrbcrllTnhD9TJHBet0J346VgW/CB+Y+rccBki/rOffLSYIsCtZFo
 xNaBVyhL3SH770EmbkpwdjS288A3Hbck9k5UAuCA7QQd7r7nH/QSg1At5dfU4UTCob1s
 A29hmM88suVnUt/IwOJlPDdB8LFgwsBK6/k/NeFjYBw5wNXSBGCnlXPlaBA0Sw+Zs4xH
 Wsaw==
X-Gm-Message-State: AOJu0Yx2QpD65hCkk/fwk7ELYd6e40jnnPh+ozZXQD/LvwDK/SiL2LoS
 LBeGi9M+4IuEt1ZKmAsuidfeUyYx91GKsHVuB7ABA58rFQkWSho38a0kmya4KSccKeF6FsmFa5y
 DKdfZh5H3wjtcw/gp/BlZWLMM2ZE7Eh8ZrFz9DdLUTy4Ebaw1WssOlPd8himfALVONZEqpd19eG
 x3BXCaeaQRcCkt2lmtzoi3a5aq7vVSuingi8JCfTlLe8Xa5+//sSJap69g
X-Gm-Gg: ASbGnctHXkNTDxNHoFBsGNMFOAgXo41dKZ3rCHSttniSNS250RreU3/XaxhPVjjTJmx
 3p0EiOcXE5bPCNkTmXh9RtauCiZtazl81ej+5Eu1tIUM/fE0rcils+lmE1r2RE5kGoyq23lk1+D
 73aS232/uDS+Eq8JrHKVcflhfiiKWBXs/l5qBLFvgdC7fkQoU3ALhY
X-Received: by 2002:a05:6402:4310:b0:627:2ad9:ce28 with SMTP id
 4fb4d7f45d1cf-6272ad9d19bmr12461781a12.23.1757509030937; 
 Wed, 10 Sep 2025 05:57:10 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IHThFEqi6MeX2g8zZbS/JZM1F9RnNGIktzlgCTJOGNQI2ccRWiNZaCHSoCyE1sofNzLsGodrnypTlxiq1eZz9U=
X-Received: by 2002:a05:6402:4310:b0:627:2ad9:ce28 with SMTP id
 4fb4d7f45d1cf-6272ad9d19bmr12461748a12.23.1757509030490; Wed, 10 Sep 2025
 05:57:10 -0700 (PDT)
MIME-Version: 1.0
References: <CABjvBV7wgfSv-OjGf_L2t9ranXfzTQTSBdRAFODpHH-nFcLFig@mail.gmail.com>
 <20250910082432.14764-1-hector.cao@canonical.com>
In-Reply-To: <20250910082432.14764-1-hector.cao@canonical.com>
From: Hector Cao <hector.cao@canonical.com>
Date: Wed, 10 Sep 2025 14:56:59 +0200
X-Gm-Features: AS18NWAoT1gqh5MSAkuuS9j4IS06ROccGuvZHEDgAY-aVaU7oiow9jg1P9-UIoQ
Message-ID: <CABjvBV7vs1pnjJBtK2sWKrFkbUQ+i5qQR-nwTj3keFq9daXzCA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/2] Fix cross migration issue with missing features:
 pdcm, arch-capabilities
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=hector.cao@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_REMOTE_IMAGE=0.01 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6453226913897060658=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6453226913897060658==
Content-Type: multipart/alternative; boundary="00000000000073be75063e71f547"

--00000000000073be75063e71f547
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

Sorry, you can ignore this submission,
it is not supposed to be sent to the grub-devel mailing list.

Kind regards

On Wed, Sep 10, 2025 at 2:55=E2=80=AFPM Hector Cao <hector.cao@canonical.co=
m> wrote:

> Hello,
>
> Since it is a blocking issue for us, we went further and ended up with a
> solution along [1]
> that allows us to get out of this situation.
>
> The idea is to add compatibility properties to restore legacy behaviors
> for machine types
> with older versions of QEMU (<10.1). 2 compatiblity properties have been
> added to address
> respectively the 2 missing features, each one is done in a separate patch=
.
>
> We know that 10.1 has been released and it's final, but working on a
> solution towards 11.0
> would allow everyone to settle on the fix and even consider backporting
> where not yet released
> like Ubuntu 25.10 for us.
>
> It is important to have upstream support going forward in this or any
> other way
> and therefore reach out with this RFC to ask you to think about it with u=
s.
>
> [1]
> https://gitlab.com/qemu-project/qemu/-/blob/master/docs/devel/migration/c=
ompatibility.rst
>
> Hector Cao (2):
>   target/i386: add compatibility property for arch_capabilities
>   target/i386: add compatibility property for pdcm feature
>
>  hw/core/machine.c     |  2 ++
>  migration/migration.h | 23 +++++++++++++++++++++++
>  migration/options.c   |  6 ++++++
>  target/i386/cpu.c     | 17 ++++++++++++++---
>  target/i386/kvm/kvm.c |  5 ++++-
>  5 files changed, 49 insertions(+), 4 deletions(-)
>
> --
> 2.45.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Hector CAO
Software Engineer =E2=80=93 Server Team / Virtualization
hector.cao@canonical.com
https://launc <https://launchpad.net/~hectorcao>hpad.net/~hectorcao
<https://launchpad.net/~hectorcao>

<https://launchpad.net/~hectorcao>

--00000000000073be75063e71f547
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello,</div><div><br></div>Sorry, you can ignore this=
 submission,<div>it is not supposed to be sent to the grub-devel mailing li=
st.</div><div><br></div><div>Kind=C2=A0regards</div></div><br><div class=3D=
"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">O=
n Wed, Sep 10, 2025 at 2:55=E2=80=AFPM Hector Cao &lt;<a href=3D"mailto:hec=
tor.cao@canonical.com">hector.cao@canonical.com</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">Hello,<br>
<br>
Since it is a blocking issue for us, we went further and ended up with a so=
lution along [1]<br>
that allows us to get out of this situation.<br>
<br>
The idea is to add compatibility properties to restore legacy behaviors for=
 machine types<br>
with older versions of QEMU (&lt;10.1). 2 compatiblity properties have been=
 added to address<br>
respectively the 2 missing features, each one is done in a separate patch.<=
br>
<br>
We know that 10.1 has been released and it&#39;s final, but working on a so=
lution towards 11.0<br>
would allow everyone to settle on the fix and even consider backporting whe=
re not yet released<br>
like Ubuntu 25.10 for us.<br>
<br>
It is important to have upstream support going forward in this or any other=
 way<br>
and therefore reach out with this RFC to ask you to think about it with us.=
<br>
<br>
[1] <a href=3D"https://gitlab.com/qemu-project/qemu/-/blob/master/docs/deve=
l/migration/compatibility.rst" rel=3D"noreferrer" target=3D"_blank">https:/=
/gitlab.com/qemu-project/qemu/-/blob/master/docs/devel/migration/compatibil=
ity.rst</a><br>
<br>
Hector Cao (2):<br>
=C2=A0 target/i386: add compatibility property for arch_capabilities<br>
=C2=A0 target/i386: add compatibility property for pdcm feature<br>
<br>
=C2=A0hw/core/machine.c=C2=A0 =C2=A0 =C2=A0|=C2=A0 2 ++<br>
=C2=A0migration/migration.h | 23 +++++++++++++++++++++++<br>
=C2=A0migration/options.c=C2=A0 =C2=A0|=C2=A0 6 ++++++<br>
=C2=A0target/i386/cpu.c=C2=A0 =C2=A0 =C2=A0| 17 ++++++++++++++---<br>
=C2=A0target/i386/kvm/kvm.c |=C2=A0 5 ++++-<br>
=C2=A05 files changed, 49 insertions(+), 4 deletions(-)<br>
<br>
-- <br>
2.45.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature"><div dir=3D"ltr"><div style=3D"text-align:left"></div><div style=
=3D"text-align:left">Hector CAO<br></div><div style=3D"text-align:left">Sof=
tware Engineer =E2=80=93 Server Team / Virtualization</div><div style=3D"te=
xt-align:left"><a href=3D"mailto:hector.cao@canonical.com" target=3D"_blank=
">hector.cao@canonical.com</a></div><div style=3D"text-align:left"><a href=
=3D"https://launchpad.net/~hectorcao" target=3D"_blank">https://launc</a><a=
 href=3D"https://launchpad.net/~hectorcao" target=3D"_blank">hpad.net/~hect=
orcao</a></div><div style=3D"text-align:left">
<p style=3D"line-height:100%;margin-bottom:0in"> =20
<a href=3D"https://launchpad.net/~hectorcao" target=3D"_blank"><img width=
=3D"96" height=3D"81" src=3D"https://ci3.googleusercontent.com/mail-sig/AIo=
rK4z5yECcB4DOFqFQjPXjogBAVC5Vv1klgihEnAZXkqybF5lNxe9SeDqtm-9dmSwj3Sbw2kDL58=
U"></a></p>

</div></div></div>

--00000000000073be75063e71f547--


--===============6453226913897060658==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6453226913897060658==--

