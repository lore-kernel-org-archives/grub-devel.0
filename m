Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cvlSr-0003JT-BQ
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2017 09:59:13 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eensanimehr@gmail.com>) id 1cvlSp-0003JL-Lh
	for grub-devel@gnu.org; Wed, 05 Apr 2017 09:59:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eensanimehr@gmail.com>) id 1cvlSp-0008Fw-3q
	for grub-devel@gnu.org; Wed, 05 Apr 2017 09:59:11 -0400
Received: from mail-vk0-x234.google.com ([2607:f8b0:400c:c05::234]:35527)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <eensanimehr@gmail.com>)
	id 1cvlSo-0008Fs-Vs
	for grub-devel@gnu.org; Wed, 05 Apr 2017 09:59:11 -0400
Received: by mail-vk0-x234.google.com with SMTP id r69so7395221vke.2
	for <grub-devel@gnu.org>; Wed, 05 Apr 2017 06:59:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=jhlzK8hCHcic5XJeG/R45YXSm2OCBEiIR+e66o2HAms=;
	b=Q+/U7JUcdqZEPltVNEj+8q8ADCW+xOBhsVE+rzucM5oW0ApldU+KXt4ofzipkM2UCB
	vqtOTbZpnu4rnQzp0XafmijvoQm9lpswJ6wGPClefGgmPh3TdkxZa9YTPZOLEHTKvBwd
	5J0QXj89I5NzAY5Y/JamQjkILGb7tjbY+y1kt/KXCzohU4e8BkOxOUTxTqXlxdBrwhW6
	uZtNUD7x6upEVRHQjtE7LZ5DkteGqnUxmoxTihbc8froImTrfhYb6hSrsUjTSfdvLd7S
	Hn3hj53eBudyKPeu7v02lcdojJTIvN3vRvVWdGviHkNv5zh5bG0Sb0wQKrrN2Xmd6VJO
	g4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=jhlzK8hCHcic5XJeG/R45YXSm2OCBEiIR+e66o2HAms=;
	b=RpU0kxI0n1jjztk/YTuNF4It0xuGur3upoDPXGulDlNZKJBDV6zSazxa6Zkp6zIqle
	D5/yDJMJ6Gy79yvKGSUXfiQS5LByF+X8slOR4T7IATPMv53AXDDVrWKTidWs4wkIZT8B
	dj5EhoTo86rlUPMc1nmsSzIykG71fzFNWiKhP5I8fKH7FAAEZcKv92xm/XLDjlgh5FzZ
	tMKoKGpl2aQb5H+qRluSxHsWpaVNQhaLcXnTs0RKstn3a50RE8R99W95z/JMAykc2zNf
	EVfSIHU69XNH8u1f9EHl1TUSMPy93gXBvRMCB8J3OKJpUl1HPSWXwWphaKEUXU7/EUYJ
	BXfQ==
X-Gm-Message-State: AFeK/H1eymOtHWy98B3Bbh8VyvLcZn4TL1uwpML/OvzyuPlLTd8CMQO+1JmT5DJnu4Xs1szm1YNrl87TA3Gdjg==
X-Received: by 10.31.185.73 with SMTP id j70mr11671602vkf.102.1491400749814;
	Wed, 05 Apr 2017 06:59:09 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.103.91.151 with HTTP; Wed, 5 Apr 2017 06:59:09 -0700 (PDT)
From: esmaeel ensanimehr <eensanimehr@gmail.com>
Date: Wed, 5 Apr 2017 18:29:09 +0430
Message-ID: <CALtEHQYMHW3ycr6g4kP_A5GqyO7CSxAZpxVqYS5J2EB8XU+9Ag@mail.gmail.com>
Subject: (GRUB) 2.02~beta2_Add_Feature
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11439f3ce91692054c6bcb52
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::234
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
X-List-Received-Date: Wed, 05 Apr 2017 13:59:12 -0000

--001a11439f3ce91692054c6bcb52
Content-Type: text/plain; charset=UTF-8

Hi

I suggests adding a  little feature to GRUB (GRUB) 2.02~beta2-36ubuntu3.8.
(i am using UBUNTU 16.04 LTS)

in boot up selection menu add circular loop that can change between options
in circular way.

for example
1.option1 (UBUNTU 16.04)
2. option2 (Win7)
3. option3 (DOS)

if press 3 times down key, reach to first option UBUNTU
and if press up key reach to option3 DOS (circular) as the default option
is 1. UBUNTU

with best wishes and regards

Esmaeel E

--001a11439f3ce91692054c6bcb52
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div><div><div><div><div><div><div>Hi <br><br></div>I=
 suggests adding a=C2=A0 little feature to GRUB (GRUB) 2.02~beta2-36ubuntu3=
.8.<br></div><div>(i am using UBUNTU 16.04 LTS)<br><br></div>in boot up sel=
ection menu add circular loop that can change between options<br></div>in c=
ircular way.<br><br></div><div>for example<br></div>1.option1 (UBUNTU 16.04=
)<br></div>2. option2 (Win7)<br></div><div>3. option3 (DOS)<br><br></div>if=
 press 3 times down key, reach to first option UBUNTU<br></div>and if press=
 up key reach to option3 DOS (circular) as the default option is 1. UBUNTU<=
br><br></div><div>with best wishes and regards <br><br></div>Esmaeel E</div=
>

--001a11439f3ce91692054c6bcb52--

