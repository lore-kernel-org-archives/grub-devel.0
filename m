Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PSn9x-00031F-RJ
	for mharc-grub-devel@gnu.org; Wed, 15 Dec 2010 03:56:29 -0500
Received: from [140.186.70.92] (port=58838 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PSn9v-00030e-Hz
	for grub-devel@gnu.org; Wed, 15 Dec 2010 03:56:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PSn9u-0007BN-Cz
	for grub-devel@gnu.org; Wed, 15 Dec 2010 03:56:27 -0500
Received: from mail-fx0-f48.google.com ([209.85.161.48]:53674)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannubuntu@gmail.com>) id 1PSn9u-0007BA-4f
	for grub-devel@gnu.org; Wed, 15 Dec 2010 03:56:26 -0500
Received: by fxm2 with SMTP id 2so1683230fxm.35
	for <grub-devel@gnu.org>; Wed, 15 Dec 2010 00:56:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=hox2ceL9YnOQGBWRHAOO+LFn8r0/YDLRktGpIle4JX4=;
	b=FZJ8Zb5jenN42VsYWjm59EdJBfgpHUaGTzYXjCGFaOt/ewJ95BO1+ZtyRrHjxJHyrq
	ly4l8hx2/+9z3mJMmN67NrFMxRD6HEjQRXi/fgLEnCvGjBACGh+ejD3E7LzAsIASHL9w
	Yo5fMdziJljSlUXQJzeCXu4njVOmOHdPNFKNw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=OMRI+teQdD6b5YJIl27unHSyx08MNcCVmUPMzY6m6zIy5heMp8v35M0KiXfP92kPWC
	6r3E0tHjmGrSzA5u51BS22UTF08YVlzAwqE8knG09Qmxp5Dm043xm5MCMi2CB6NbZyAg
	HQ0KXrJ8+UGrO7SRwf4wTJpKiFeA48lZ7PfqY=
MIME-Version: 1.0
Received: by 10.223.83.11 with SMTP id d11mr432527fal.37.1292403384523; Wed,
	15 Dec 2010 00:56:24 -0800 (PST)
Received: by 10.223.87.66 with HTTP; Wed, 15 Dec 2010 00:56:24 -0800 (PST)
In-Reply-To: <AANLkTi=STv50x7h6TG-QMMe5_7ArOcYOxM1Y-6ey2oYo@mail.gmail.com>
References: <AANLkTi=STv50x7h6TG-QMMe5_7ArOcYOxM1Y-6ey2oYo@mail.gmail.com>
Date: Wed, 15 Dec 2010 17:56:24 +0900
Message-ID: <AANLkTin6N2oWQ0VncwM=62eYqCoZJ5wZZuXLXit1uvi9@mail.gmail.com>
From: "yannubuntu@gmail.com" <yannubuntu@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf3054a549a41d5904976f1c02
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: How to hide an OS from os-prober ?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 15 Dec 2010 08:56:28 -0000

--20cf3054a549a41d5904976f1c02
Content-Type: text/plain; charset=ISO-8859-1

2010/12/15 yannubuntu@gmail.com <yannubuntu@gmail.com>

> Dear all,
>
> I did the following test :
> - install Ubuntu 10.04 on my dev/sda3 , it is correctly recognized by
> os-prober
> - move all its files into a folder (to simulate its deletion while being
> able to easily restore it) :
> sudo mount /dev/sda3 /mnt ; sudo mkdir /mnt/test_delete;  sudo mv /mnt/*
> /mnt/test_delete
> - Result : os-prober still detects it !
>
> 1) Is it an expected result ?
> 2) How can I hide an OS from os-prober (without deleting it) ?
>
> Thank you in advance
> Yann
>

I double-checked and it appears that os-prober does NOT detect the OS any
more. I think I mistook in my previous message, sorry for the noise if it is
the case.

Yann

--20cf3054a549a41d5904976f1c02
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2010/12/15 <a href=3D"mailto:yannubuntu@=
gmail.com">yannubuntu@gmail.com</a> <span dir=3D"ltr">&lt;<a href=3D"mailto=
:yannubuntu@gmail.com">yannubuntu@gmail.com</a>&gt;</span><br><blockquote c=
lass=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px s=
olid rgb(204, 204, 204); padding-left: 1ex;">
Dear all,<br><br>I did the following test :<br>- install Ubuntu 10.04 on my=
 dev/sda3 , it is correctly recognized by os-prober<br>- move all its files=
 into a folder (to simulate its deletion while being able to easily restore=
 it) :<br>

sudo mount /dev/sda3 /mnt ; sudo mkdir /mnt/test_delete;=A0 sudo mv /mnt/* =
/mnt/test_delete<br>- Result : os-prober still detects it !<br><br>1) Is it=
 an expected result ?<br>2) How can I hide an OS from os-prober (without de=
leting it) ?<br>

<br>Thank you in advance<br>Yann<br></blockquote><div><br>I double-checked =
and it appears that os-prober does NOT detect the OS any more. I think I mi=
stook in my previous message, sorry for the noise if it is the case.<br>
<br>Yann<br><br><br></div></div><br>

--20cf3054a549a41d5904976f1c02--

