Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzgOV-0005PR-DU
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 06:31:59 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35573)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1gzgOU-0005PL-8c
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:31:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1gzgOR-0003V6-QI
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:31:57 -0500
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a]:43348)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1gzgOR-0003Tq-FH
	for grub-devel@gnu.org; Fri, 01 Mar 2019 06:31:55 -0500
Received: by mail-ed1-x52a.google.com with SMTP id m35so19685214ede.10
	for <grub-devel@gnu.org>; Fri, 01 Mar 2019 03:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=4OLbjL1drf3eJe9umTT3hl2YpwRRC5WnKaGSlZIJYek=;
	b=PKHnz7DSZUmnUdbMKpq4N2yjBcv9todcXsycKYF9tfQIiNuYr3LQG5STOdvDLK4Vjj
	dlCjleKKmX5Z/G0bZMu3AmQLIS8w2qWkmrPzLM0p4ZI+zHNdoyscC8wi1FWFA95YC/nO
	JGSqV+L+sXTJw0SY0PJ6TffCLxfCbeZLOrhYGvty0GJSj/BEdWHgXI9A+FSbplJnRGHf
	ybUV9Zo4Zxlj/RCX0+WDcwZlea1asg3K4VCdRqWjItCBfzrDvk59j7Sfw5EJnYpDKiIw
	B9H8ABeRoLaNM3bitSwCSfg+fmHbalh6FXDqfoVjuge9IuFTWbs5mLTQELKMW/+/nSFG
	vrAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=4OLbjL1drf3eJe9umTT3hl2YpwRRC5WnKaGSlZIJYek=;
	b=qIW7Oo3PUR3UFN+yuHTIsOL6MhC3633itWm0CNzXs1qHbhFgLy4iTMxsEH+I+PaSiI
	W0uhzGV0frOEQE8YyLPThJcqJAFnKUmg/HD/YAMhb5rxdAzdFsDlnNYj0+XZPafduEYW
	EKOkwTBnJSvHc35TR1lQTGrl9KRxKSgwtgaPUFevS7PXnpfVcHSIL0Ujubpu+sRLSrjX
	jZpkWFSPH96mPy2jQLJMHk3VyruyoX1J8n/p74Op8rJ/K7ybWwPwMq2fCcGiAkV5P0uB
	gQmEl26WVDZZVwUzV6ENAgOvicsWuLwnF82VQ2OPTKKNCt3+GAMN+/6apCKET5YWjDJT
	O4gA==
X-Gm-Message-State: APjAAAUCI5XTsi2mpmUUDI1AhsU0bw9yrSyBH4t/cfyu8DUxMRl4O5nt
	T43LCBw1tnsJNAF5vIF0eyTVTE4h3wC29rVoH5kmow==
X-Google-Smtp-Source: APXvYqxoZGTX+owawlt7i7L4FK/gcFb4GANkjI5P3eGVYtaRtX1Yj15IM6OQTQpHZSMxZ31pBEsg24PcLNckCRCPcvs=
X-Received: by 2002:a50:be42:: with SMTP id b2mr3840249edi.78.1551439912417;
	Fri, 01 Mar 2019 03:31:52 -0800 (PST)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 1 Mar 2019 12:31:40 +0100
Message-ID: <CAEaD8JOh1y_huXu4PcGm--Pr394m3YBGBcFOxwX3nfP6WgAU7Q@mail.gmail.com>
Subject: GRUB 2.04 freeze date announcement
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000debd8d058306c0ea"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Mar 2019 11:31:59 -0000

--000000000000debd8d058306c0ea
Content-Type: text/plain; charset="UTF-8"

Hello everyone!

We are happy to announce that the upcoming release of Grub 2.04 is expected
in March. In order to prepare the release we would freeze on Monday, March
11, 23:59:59 UTC. From that point no new features are accepted unless there
is a very good reason to. We will still accept bugfixes. In fact we kindly
ask to test systems and features you care about

All the best from  GRUB maintainers team

--000000000000debd8d058306c0ea
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><span id=3D"inbox-inbox-docs-internal-guid-92304d28-7fff-b=
0f1-22c5-983dc8f38f07"><p dir=3D"ltr" style=3D"line-height:1.38;margin-top:=
0pt;margin-bottom:0pt"><span style=3D"font-size:10pt;font-family:Roboto;col=
or:rgb(38,50,56);background-color:transparent;font-variant-numeric:normal;f=
ont-variant-east-asian:normal;vertical-align:baseline;white-space:pre-wrap"=
>Hello everyone!</span></p><p dir=3D"ltr" style=3D"line-height:1.38;margin-=
top:0pt;margin-bottom:0pt"><span style=3D"font-size:10pt;font-family:Roboto=
;color:rgb(38,50,56);background-color:transparent;font-variant-numeric:norm=
al;font-variant-east-asian:normal;vertical-align:baseline;white-space:pre-w=
rap">We are happy to announce that the upcoming release of Grub 2.04 is exp=
ected in March. In order to prepare the release we would freeze on Monday, =
March 11, 23:59:59 UTC. From that point no new features are accepted unless=
 there is a very good reason to. We will still accept bugfixes. In fact we =
kindly ask to test systems and features you care about</span></p><br><p dir=
=3D"ltr" style=3D"line-height:1.38;margin-top:0pt;margin-bottom:0pt"><span =
style=3D"font-size:10pt;font-family:Roboto;color:rgb(38,50,56);background-c=
olor:transparent;font-variant-numeric:normal;font-variant-east-asian:normal=
;vertical-align:baseline;white-space:pre-wrap">All the best from =C2=A0GRUB=
 maintainers team</span></p></span><br class=3D"inbox-inbox-Apple-interchan=
ge-newline"></div>

--000000000000debd8d058306c0ea--

