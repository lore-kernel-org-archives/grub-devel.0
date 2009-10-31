Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4O9r-0005Hw-W6
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 20:19:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4O9q-0005HY-Do
	for grub-devel@gnu.org; Sat, 31 Oct 2009 20:18:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4O9l-0005H5-VF
	for grub-devel@gnu.org; Sat, 31 Oct 2009 20:18:58 -0400
Received: from [199.232.76.173] (port=41297 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4O9l-0005H2-PE
	for grub-devel@gnu.org; Sat, 31 Oct 2009 20:18:53 -0400
Received: from ryu.zarb.org ([212.85.158.22]:33449)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <misc@mandriva.org>) id 1N4O9l-0005E1-Ct
	for grub-devel@gnu.org; Sat, 31 Oct 2009 20:18:53 -0400
Received: from localhost (localhost [127.0.0.1])
	by ryu.zarb.org (Postfix) with ESMTP id 946DE3F64C
	for <grub-devel@gnu.org>; Sun,  1 Nov 2009 00:55:32 +0100 (CET)
X-Virus-Scanned: amavisd-new at zarb.org
Received: from ryu.zarb.org ([127.0.0.1])
	by localhost (ryu.zarb.org [127.0.0.1]) (amavisd-new, port 10025)
	with ESMTP id SsdBIqvuaHYy for <grub-devel@gnu.org>;
	Sun,  1 Nov 2009 00:55:30 +0100 (CET)
Received: from [IPv6:2002:4ee0:1007:4:21c:b3ff:febe:cf35] (jolrael.ephaone.org
	[IPv6:2002:4ee0:1007:4:21c:b3ff:febe:cf35])
	by ryu.zarb.org (Postfix) with ESMTPSA id D3E563F628
	for <grub-devel@gnu.org>; Sun,  1 Nov 2009 00:55:29 +0100 (CET)
From: Michael Scherer <misc@mandriva.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <d8658f80910311209o2cf1463by8ffe80cf4c441258@mail.gmail.com>
References: <d8658f80910310215t2892982era860dbf083c1c9c8@mail.gmail.com>
	<d8658f80910311129r5b5beccdr748dc0b303b7c5b2@mail.gmail.com>
	<4AEC8470.9060204@gmail.com>
	<d8658f80910311150ibc0ae41ofc34fd956848d632@mail.gmail.com>
	<4AEC8830.7040500@gmail.com>
	<d8658f80910311209o2cf1463by8ffe80cf4c441258@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Sun, 01 Nov 2009 00:55:28 +0100
Message-Id: <1257033328.12165.14.camel@akroma.ephaone.org>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 (2.28.0-2.fc12) 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: Windows 98 (1)
X-Greylist: delayed 1376 seconds by postgrey-1.27 at monty-python;
	Sat, 31 Oct 2009 20:18:31 EDT
Subject: Re: GPT BIOS boot partition and installing to a partition
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 01 Nov 2009 00:18:59 -0000

Le samedi 31 octobre 2009 =C3=A0 15:09 -0400, Dave Vasilevsky a =C3=A9cri=
t :
> phcoder wrote:
> > Workaround for your problem is described here:
> > http://grub.enbug.org/TestingOnMacbook
>=20
> Are you talking about fix_video? When I tested, without fix_video I
> could use the console, but X was slow. With fix_video, X was
> accelerated, but the console was scrambled as soon as X started.

I have got it working with fix_video and with a working intel driver,
with accelerated 3d on a fedora 12 .

here is the grub entry :

menuentry "Fedora boot" {
    root=3D(hd0,2)
    fix_video
    loadbios /EFI/grub/vbios.bin /EFI/grub/int10.bin
    search -s -f /vmlinuz-2.6.31.5-96.fc12.i686.PAE
    linux /vmlinuz-2.6.31.5-96.fc12.i686.PAE ro
root=3D/dev/mapper/vg_akroma-lv_root nomodeset rhgb=3D0
    initrd /initramfs-2.6.31.5-96.fc12.i686.PAE.img
}

Even plymouth is working fine.

The xorg driver is the following :
xorg-x11-drv-intel-2.9.1-1.fc12.i686

--=20
Michael Scherer



