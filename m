Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OUdW6-0005kL-R4
	for mharc-grub-devel@gnu.org; Fri, 02 Jul 2010 06:30:42 -0400
Received: from [140.186.70.92] (port=38522 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OUdW3-0005k7-6F
	for grub-devel@gnu.org; Fri, 02 Jul 2010 06:30:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jonatan44@gmail.com>) id 1OUdW2-000116-0Q
	for grub-devel@gnu.org; Fri, 02 Jul 2010 06:30:39 -0400
Received: from mail-fx0-f41.google.com ([209.85.161.41]:49228)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jonatan44@gmail.com>) id 1OUdW1-00010t-R6
	for grub-devel@gnu.org; Fri, 02 Jul 2010 06:30:37 -0400
Received: by fxm17 with SMTP id 17so2511808fxm.0
	for <grub-devel@gnu.org>; Fri, 02 Jul 2010 03:30:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:date:message-id
	:subject:from:to:content-type;
	bh=h6hgWtzd+TDYaLO4tjmc6ci/9KFMnTrqyLerY7V+jgw=;
	b=no2zaSBZxBIdaED7ty0l2H6SZV2Vy7auCvuy7qqTEhg0vIKsw8rneltpWPOzcg9uok
	U5kQDv8IcfewzIhMnthKr8SlHYbiIKVeoSJw4ORztBG9b2xO4JGLa5lOoqgDOutkeciC
	LtTO7klFtxwE0iu99pCVAMwXx0VgVg++HfT5o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=JDACidKPLvWW1PxPvW0ApEz2uplW1RvY8AoRrL6HpUfcjkJdiu+cZDfLSEdHJj5Qqa
	wEYQJm2pLuFmTpUPfSdUbnJNa6KFhBprjB0hD1H7iDbqqeLVcewM5wG9wuxHc8g9DFVI
	lnBXHR9gxHfb4j37eCRrnwrrVFMAaYre142i4=
MIME-Version: 1.0
Received: by 10.239.133.131 with SMTP id 3mr48729hbv.41.1278066635127; Fri, 02 
	Jul 2010 03:30:35 -0700 (PDT)
Received: by 10.239.163.75 with HTTP; Fri, 2 Jul 2010 03:30:35 -0700 (PDT)
Date: Fri, 2 Jul 2010 13:30:35 +0300
Message-ID: <AANLkTinNa5Z14lEDVGlQzrQErNNrfD1saC_KBELung2q@mail.gmail.com>
From: jonatan perry <jonatan44@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001485f7c438c93b11048a651398
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: USB Driver uhci.c legacy mode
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
X-List-Received-Date: Fri, 02 Jul 2010 10:30:40 -0000

--001485f7c438c93b11048a651398
Content-Type: text/plain; charset=ISO-8859-1

Hi all,
I am using grub2 uhci.c usb driver for testing new hardware, on some
occuisions the UHCI signature test fails (can be found on the PCI iteration
routine), the driver thest if the controller founded by PCI has a signature
as uhci should have (0x0c0300), on some of my new hardwares the signature is
as EHCI (usb 2.0) means 0x0c0302, if i change the signature that the driver
searches the rest of the driver fails, probably because i need to activate a
legacy bit in the configuration register in the EHCI Controller.
i have searched EHCI Specs for legacy mode and could not understand how to
configure legacy mode... and i hope some of you guy could help me.

thanks!

--001485f7c438c93b11048a651398
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi all,<br>I am using grub2 uhci.c usb driver for testing =
new hardware, on some occuisions the UHCI signature test fails (can be foun=
d on the PCI iteration routine), the driver thest if the controller founded=
 by PCI has a signature as uhci should have (0x0c0300), on some of my new h=
ardwares the signature is as EHCI (usb 2.0) means 0x0c0302, if i change the=
 signature that the driver searches the rest of the driver fails, probably =
because i need to activate a legacy bit in the configuration register in th=
e EHCI Controller.<br>
i have searched EHCI Specs for legacy mode and could not understand how to =
configure legacy mode... and i hope some of you guy could help me.<br><br>t=
hanks!<br></div>

--001485f7c438c93b11048a651398--

