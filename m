Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wst0A-0000g0-Cv
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2014 08:12:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36078)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wsszy-0000fp-KI
	for grub-devel@gnu.org; Fri, 06 Jun 2014 08:12:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wsszl-00084z-QZ
	for grub-devel@gnu.org; Fri, 06 Jun 2014 08:11:54 -0400
Received: from mail-ve0-x22b.google.com ([2607:f8b0:400c:c01::22b]:52619)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zaphod@berentweb.com>) id 1Wsszc-0007xo-LJ
	for grub-devel@gnu.org; Fri, 06 Jun 2014 08:11:41 -0400
Received: by mail-ve0-f171.google.com with SMTP id oz11so2994781veb.30
	for <grub-devel@gnu.org>; Fri, 06 Jun 2014 05:11:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:in-reply-to:references:date:message-id
	:subject:from:to:cc:content-type;
	bh=JWBzHvdIcVbF/4cujirJFURPxIEO82O09vuPovDvaMk=;
	b=jUvIkSmA4UZIk4MfxtPgDVyOPVkhqbNLsO3y6HoFWwDQiVR6gslOHQmJODj/fZwQzO
	tFTNdlWOFyWuTaKPXf2lACqyxKNILdW3u45nMgwkZWny5WZtv4U4LkGJsoKI+wUDtgal
	v+lHo0TyJTkOXnLgN+VsBITqJFGFzdTiMh+4M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:in-reply-to:references
	:date:message-id:subject:from:to:cc:content-type;
	bh=JWBzHvdIcVbF/4cujirJFURPxIEO82O09vuPovDvaMk=;
	b=nK5NZfPIJDhT0beCdu9jpWt9+//JalDkp99wnXw+wi5KIgKCuRJJrfdZnfSOBikLTW
	vPRgMzA0U9eGUbFpa3KsJcOpN+8o2fSOtUmnjdjGMpcX3HFSWiaEqiwiORiBNy7qP0X1
	yNRVwgk4EB52J2W2cigxkv0yo4TMTcseDQazi55NvXVHkQWIAHSHj2019RWh8unLoD0A
	k4TxFi24QGO0ljf5q3+tYXxpi8Y/EkJDf0kI/ylyxXOsT5C5bPNtCkKTDnwWW9JnLPS6
	igS9AQZ3NVVmV+HdFnQpjcgG7VcxAXVr1VQKVCbkYGBp3u3voiMd5upwwBwWUmb/d65P
	X8Fw==
X-Gm-Message-State: ALoCoQnq+7zLf2bq7ljDde80UWmRKNEwbgIme9rcgvv/Y2XwocBlXUJl6ZErbKjBjMguLSsoMTjy
X-Received: by 10.58.126.135 with SMTP id my7mr4536719veb.27.1402056683173;
	Fri, 06 Jun 2014 05:11:23 -0700 (PDT)
Received: from mail-ve0-f180.google.com (mail-ve0-f180.google.com
	[209.85.128.180]) by mx.google.com with ESMTPSA id
	ek1sm15844187vdc.28.2014.06.06.05.11.22 for <grub-devel@gnu.org>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 06 Jun 2014 05:11:22 -0700 (PDT)
Received: by mail-ve0-f180.google.com with SMTP id jw12so72314veb.25
	for <grub-devel@gnu.org>; Fri, 06 Jun 2014 05:11:22 -0700 (PDT)
MIME-Version: 1.0
X-Received: by 10.52.14.9 with SMTP id l9mr3750316vdc.41.1402056682679; Fri,
	06 Jun 2014 05:11:22 -0700 (PDT)
Received: by 10.221.57.5 with HTTP; Fri, 6 Jun 2014 05:11:22 -0700 (PDT)
X-Originating-IP: [83.66.220.90]
In-Reply-To: <CAPSTskvHJx-ArBDuiSMit3WYmMB1hgN8uQwpYetaxP16jzC4Yg@mail.gmail.com>
References: <CAPSTsks1k2vCP5Nq6doz5_cRV4H2_MRXi30PDNiOHDrQLDiHJg@mail.gmail.com>
	<20140602091519.11933ca5@opensuse.site>
	<CAPSTsks08ZpatiVm9Xvf67CdrV=MekR-pwC2K0e9p-rxPKfm7g@mail.gmail.com>
	<C84542C2-3C58-4D75-8B8F-C9AF895FB394@gmail.com>
	<CAPSTskukWX7kYMMXj+fdb5xKHbN3ZC+jXvJE4QqHNF==HjU6ug@mail.gmail.com>
	<20140602195031.5cdd6497@opensuse.site>
	<CAPSTskvHJx-ArBDuiSMit3WYmMB1hgN8uQwpYetaxP16jzC4Yg@mail.gmail.com>
Date: Fri, 6 Jun 2014 15:11:22 +0300
Message-ID: <CAPSTsksFBbKSKn4a+akDzmMTvpyLt_pBXop4YsvTyQGGrbhNpw@mail.gmail.com>
Subject: Re: PXE boot over NFS please
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=485b397dd4cf86d13404fb29c2e5
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::22b
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 06 Jun 2014 12:12:05 -0000

--485b397dd4cf86d13404fb29c2e5
Content-Type: text/plain; charset=UTF-8

>
> I must also boot FreeBSD on NFS via TFTP (not HTTP), but this won't work:
> menuentry 'FreeBSD chainload BTX' {
>    kfreebsd      boot/loader
>
or kfreebsd     boot/pxeboot  }
>

This is because the BTX loader has not been booted in PXE mode and has no
record of available PXE devices. Booting into boot/pxeboot also does not
work.

I would prefer to be able to chainload into BTX for the BSD items, because
there are too many settings under boot/loader.conf of BSD that may cause
difficulties or incompatibility for direct-boot from grub.cfg.

Any idea how to do this?

--485b397dd4cf86d13404fb29c2e5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_extra"><div=
 class=3D"gmail_quote">
<div><div>I must also boot FreeBSD on NFS via TFTP (not HTTP), but this won=
&#39;t work:</div>
<div>menuentry &#39;FreeBSD chainload BTX&#39; {</div><div>=C2=A0 =C2=A0kfr=
eebsd =C2=A0 =C2=A0 =C2=A0boot/loader</div></div></div></div></div></blockq=
uote><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left-width:1px;border-left-color:rgb(204,204,204);border-left-style:so=
lid;padding-left:1ex">
<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote"><div=
><div>or kfreebsd =C2=A0 =C2=A0 boot/pxeboot =C2=A0}</div></div></div></div=
></div></blockquote><div><br></div><div>This is because the BTX loader has =
not been booted in PXE mode and has no record of available PXE devices. Boo=
ting into boot/pxeboot also does not work.</div>
<div>=C2=A0</div><div>I would prefer to be able to chainload into BTX for t=
he BSD items, because there are too many settings under boot/loader.conf of=
 BSD that may cause difficulties or incompatibility for direct-boot from gr=
ub.cfg.</div>
<div><br></div><div>Any idea how to do this?</div></div>
</div></div>

--485b397dd4cf86d13404fb29c2e5--

