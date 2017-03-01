Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cixXY-0008UB-ND
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 01:15:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cixXU-0008QC-8E
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:15:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cixXT-000396-0V
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:15:04 -0500
Received: from mail-vk0-x236.google.com ([2607:f8b0:400c:c05::236]:35150)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cixXS-000391-Rn
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:15:02 -0500
Received: by mail-vk0-x236.google.com with SMTP id x75so4085882vke.2
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 22:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=1HbKlzO4owgFXslcK2cEsu0hPTBX1zvNETYdI6k0JhU=;
	b=grBWxrFQFW0l9fwgxb3S8YhcTgsIvOs/nNpGqOUHfe0yZYXukxU0ethvGdAqrwgiOR
	UFBUCnMX7WM34wjM2GB8kaTJTth3M0Xgj06NjVn6u3eNnw2QbSu2rGOSAF2fcXSgU6Xh
	fEY7Yg5aGRBbBWL/TGrmdUr1I7tz20RC2lyibVmELnF2bzczi5qu7j/5qj0N2XNLM2Gy
	6yKjgdf1zYdVVNM7vZLPb5U2/k26WlIKnMenf7tnGG3dkgoGUhY6aKzGjJV5kabnOqNX
	/UuJahm9n7xY2hGgSVFueNrW3D+q77bI9Fz/CdpQB+qOC77MU04cCHB//QwD25pZPXsq
	1eXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=1HbKlzO4owgFXslcK2cEsu0hPTBX1zvNETYdI6k0JhU=;
	b=pDfI9eV3IK/YsRg3V6Sre7YWZ/v7jR9zDKHPVJHq7EbsDsRFg3DIlbhDj42qnbRmG8
	o9YRif4Taj7vR1IGaMgaO71XmRIqgX/vz+yCMcriDCGrhd40Iq985ev+/mpqs3Ck0oyJ
	pI21X7Kg+vARA3+7gqGz5TiLJ45Ix6JyytH7GpeaK3H4VafxMVcNZruOMbvfWSUf1KK4
	20kUTyLNcp3ht2hb5zCRwMPQ10KN2f4YvHMQjD8KTJlQJcwOVPMAwPNbCUfn5ircaNKP
	XHtZCBvjppix4XaAQNExKIyYQDxCepEZLE/vFhn5sJVTppOfArlInTZ4V3FmQ4f6Nn3b
	YyJQ==
X-Gm-Message-State: AMke39nmTkhhOQ25MxAytB2f08H2Tv09gA5VM4hB5tNV+zVtv8oJkiNZMQmvCKHVDaYzHiEpB+W0KJoMvds3XA==
X-Received: by 10.31.136.210 with SMTP id k201mr2989424vkd.78.1488348902248;
	Tue, 28 Feb 2017 22:15:02 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Tue, 28 Feb 2017 22:15:01 -0800 (PST)
In-Reply-To: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 11:45:01 +0530
Message-ID: <CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
Subject: Fwd: 8250 memory mapped UART
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a114125149edcac0549a53bef
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::236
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
X-List-Received-Date: Wed, 01 Mar 2017 06:15:08 -0000

--001a114125149edcac0549a53bef
Content-Type: text/plain; charset=UTF-8

Hi Experts,

I am using GRUB2 on intel apollo lake board. This board does not have IO
mapped uart instead it has 8250 memory mapped UART.

GRUB2 does not recognize memory mapped uart and gives error ("serial port
COM0 not found). There is a 8250 memory mapped driver available in
coreboot. Is it possible to port that driver to Grub2?

Thanks

--001a114125149edcac0549a53bef
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr">Hi Experts,<di=
v><br></div><div>I am using GRUB2 on intel apollo lake board. This board do=
es not have IO mapped uart instead it has 8250 memory mapped UART.=C2=A0</d=
iv><div><br></div><div>GRUB2 does not recognize memory mapped uart and give=
s error (&quot;serial port COM0 not found). There is a 8250 memory mapped d=
river available in coreboot. Is it possible to port that driver to Grub2?</=
div><div><br></div><div>Thanks</div></div>
</div><br></div>

--001a114125149edcac0549a53bef--

