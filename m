Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P5N9E-0001e0-Pv
	for mharc-grub-devel@gnu.org; Mon, 11 Oct 2010 14:30:56 -0400
Received: from [140.186.70.92] (port=46997 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P5N9A-0001ZM-RW
	for grub-devel@gnu.org; Mon, 11 Oct 2010 14:30:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1P5N99-0003lL-Th
	for grub-devel@gnu.org; Mon, 11 Oct 2010 14:30:52 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:43476)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <metatechbe@gmail.com>) id 1P5N99-0003lF-Qo
	for grub-devel@gnu.org; Mon, 11 Oct 2010 14:30:51 -0400
Received: by iwn1 with SMTP id 1so5685218iwn.0
	for <grub-devel@gnu.org>; Mon, 11 Oct 2010 11:30:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type:content-transfer-encoding;
	bh=lvGqApoU+g4pCsFraHvGkvO/3D5Rishisfstf1vihKk=;
	b=FEJ9/BjKHWQ2dCoO7rvCwJBAu9l9yZWuezdHDnrT6yTYGcZTQ77R1WCz+1XDSwCvSe
	PC+IBIhA7o/ezDN/WMQ1KaqwT97QIzotIMArOv2xyT7QHbP3dBG+VL+ZrKAg8rYO1Y2p
	sW63l4evXVIrUA1OFXqNPLXN6URsDt5LvaMIc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	b=fbjUdkzzGpjprIg1zkfYo+0S4srULmxdEW9IP/6i+z4iciugJdlGROYN/3sRYHSeKb
	d27aQiD2MMR09z11ujTY9iSWD9juRSN3V3hbg1NFVhMF47yRWZUnnF0H2VbI/6Rp7uUj
	K/GqDSVBA5QGjPMDIlkFn8uzggC/LCmQ9Oe0Y=
Received: by 10.42.192.12 with SMTP id do12mr1767587icb.315.1286821850563;
	Mon, 11 Oct 2010 11:30:50 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.206.134 with HTTP; Mon, 11 Oct 2010 11:30:19 -0700 (PDT)
From: Metatech <metatechbe@gmail.com>
Date: Mon, 11 Oct 2010 20:30:19 +0200
Message-ID: <AANLkTi=qfzZ81c6+sHM9LoviV6O5iDM9gqKU6F2srx6-@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=windows-1252
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Reverse video highlighting oddity under grub EFI 64-bit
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
X-List-Received-Date: Mon, 11 Oct 2010 18:30:54 -0000

Vladimir,

I tested again with the latest grub from trunk and indeed the problem is fi=
xed !
There is still one difference with 1.98 tough : previously the font
color was grey but now it's white.
As far I am concerned, I think the white color gives better contrast=85

Thanks again,
Regards

metatech

=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D``
From:	 Vladimir '=CF-coder/phcoder' Serbinenko
Subject:	 Re: Reverse video highlighting oddity under grub EFI 64-bit
Date:	 Fri, 01 Oct 2010 20:44:16 +0200
User-agent:	 Mozilla/5.0 (X11; U; Linux x86_64; en-US;	rv:1.9.1.11)
Gecko/20100805 Icedove/3.0.6

Please retest the trunk

On 09/02/2010 07:29 AM, meta tech wrote:
> Hi,
>
> I compiled grub2 from bzr for EFI 64-bit and installed it.
> The command line mode works normally, but the menu selection has some
> graphical oddity.
> metatech
>

