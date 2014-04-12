Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WZ1O0-0000ps-1S
	for mharc-grub-devel@gnu.org; Sat, 12 Apr 2014 13:06:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WZ1Nt-0000kJ-4v
	for grub-devel@gnu.org; Sat, 12 Apr 2014 13:06:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WZ1Nn-00046N-Gh
	for grub-devel@gnu.org; Sat, 12 Apr 2014 13:06:29 -0400
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:65532)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1WZ1Nn-00046F-A4
	for grub-devel@gnu.org; Sat, 12 Apr 2014 13:06:23 -0400
Received: by mail-lb0-f169.google.com with SMTP id q8so4603537lbi.28
	for <grub-devel@gnu.org>; Sat, 12 Apr 2014 10:06:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type:content-transfer-encoding;
	bh=6nz5E6j3F3AO3mBE5/cz1qY1MXRNJSsZ8hadS4uQ1WU=;
	b=CAEMx+4TGZ3RTQPDzGt72h1MVHjMiYmQzAkkdJeG2PHMcywfjJ6HdTDMsRu1BD0Vqo
	Wgn2gqV1yvHsYKvGcdNe4Hk/UDzmh29VGeljNbsbs3iAVyaG7HD6fZVJziCOMOXJJ+yD
	QGnz5m2ADkH7OraIkB2jZG7wwKSOyp44MXZdfkfvN6MrIDWJlQLvhO3MB0Kdl84R0x1L
	n4OPfZCTtoU2BewO3Az1oiLTOuonoHi1oSv9XN0syFT4Hg0Iqu3nmsMqSIFFRwY1cPYq
	DlSBgmKbiE0F8AyMkSjP44PFLz8qhXPd/gxCQC6MfsdHHAqevYkDzoJqpB5N22j7vgFE
	hgnQ==
X-Received: by 10.152.88.70 with SMTP id be6mr22214045lab.13.1397322382149;
	Sat, 12 Apr 2014 10:06:22 -0700 (PDT)
Received: from opensuse.site (ppp37-190-15-130.pppoe.spdop.ru. [37.190.15.130])
	by mx.google.com with ESMTPSA id a2sm9126289lbz.25.2014.04.12.10.06.21
	for <multiple recipients>
	(version=SSLv3 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Sat, 12 Apr 2014 10:06:21 -0700 (PDT)
Date: Sat, 12 Apr 2014 21:06:20 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Patch to compile grub2 with Apple compiler
Message-ID: <20140412210620.6cf2563c@opensuse.site>
In-Reply-To: <4B88F6F1-7508-493F-AEFF-38E80FE8100D@zetam.org>
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
	<534301C7.9060306@gmail.com>
	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>
	<CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
	<FFF7D58D-DC50-4427-B47A-DE469974C3C2@zetam.org>
	<53470B1D.5090908@gmail.com>
	<4B88F6F1-7508-493F-AEFF-38E80FE8100D@zetam.org>
X-Mailer: Claws Mail 3.9.2 (GTK+ 2.24.22; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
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
X-List-Received-Date: Sat, 12 Apr 2014 17:06:34 -0000

=D0=92 Sat, 12 Apr 2014 13:27:57 +0200
Yves Blusseau <blusseau@zetam.org> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

> The "i386-pc" version built from OSX doesn't work.
> It will only display Grub Loading=E2=80=A6
>=20

On which platform?=20

