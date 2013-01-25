Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TynE4-0005xL-2D
	for mharc-grub-devel@gnu.org; Fri, 25 Jan 2013 12:38:04 -0500
Received: from eggs.gnu.org ([208.118.235.92]:47523)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TynDu-0005tg-3H
	for grub-devel@gnu.org; Fri, 25 Jan 2013 12:38:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TynDl-0002Jr-6F
	for grub-devel@gnu.org; Fri, 25 Jan 2013 12:37:53 -0500
Received: from qmta11.emeryville.ca.mail.comcast.net ([76.96.27.211]:53255)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lists@colorremedies.com>) id 1TynDk-0002JR-Te
	for grub-devel@gnu.org; Fri, 25 Jan 2013 12:37:45 -0500
Received: from omta17.emeryville.ca.mail.comcast.net ([76.96.30.73])
	by qmta11.emeryville.ca.mail.comcast.net with comcast
	id sFmE1k00A1afHeLABHdi2n; Fri, 25 Jan 2013 17:37:42 +0000
Received: from mingisapsycho.hsd1.co.comcast.net ([24.9.205.42])
	by omta17.emeryville.ca.mail.comcast.net with comcast
	id sHdh1k0070vQSkg8dHdiGF; Fri, 25 Jan 2013 17:37:42 +0000
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 6.2 \(1499\))
Subject: Re: Mac OS X entries don't work (fail or crash), part 1
From: Chris Murphy <lists@colorremedies.com>
In-Reply-To: <510244F1.4080500@gmail.com>
Date: Fri, 25 Jan 2013 10:37:43 -0700
Content-Transfer-Encoding: quoted-printable
Message-Id: <1E199CE6-0901-4AE0-8C7C-0CE3148AA50A@colorremedies.com>
References: <E490D26A-0847-4079-95B9-F50E455D0CC7@colorremedies.com>
	<510244F1.4080500@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.1499)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=comcast.net;
	s=q20121106; t=1359135462;
	bh=rHxAVYOymiNF6iTzvuamv6ddx7XIs7PzzID8ZuKsvZA=;
	h=Received:Received:Content-Type:Mime-Version:Subject:From:Date:
	Message-Id:To;
	b=YB1TXXbjPQryYN969kRCsSdkJyF1VYYz9005YQQYnahZgAyT9F/wzdQG/WLSQjtiA
	MDZ9Vi/BqGHDA0FsueM7MfPzI3cK/WmRQq2NYo6U6baftrftoAm8WoFUgOoLcV/VQq
	Z1uD3RLpkbMRmrVth1PNDliUBluZ0HlLiPFyQ+e93/v3j+xYsTbXZRQsKhhEBTw8XN
	RvIu/EkjWCHIQmkZGycew1uQ+Q9QSLSdXTnWbuIvTeWkc4weQGBRYIrlTTEaS+H0km
	THGL5kpB7D5dslKpUPtR8ebqY4gGWH3O8CSBqORhrwn2o+pbNZVpzhlHVtv1wJcjDR
	eR2H5/184d1TA==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 76.96.27.211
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
X-List-Received-Date: Fri, 25 Jan 2013 17:38:03 -0000


On Jan 25, 2013, at 1:40 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko =
<phcoder@gmail.com> wrote:

>=20
> GRUB supports only modules under $prefix/$cpu-$platform which can be =
on
> memdisk.

I do not understand $prefix. I do understand $cpu-platform. I don't =
understand memdisk.

If the grubx64.efi prefix points to the actual location where modules =
are stored, is this supported?

> It seems that some people start shuffling it around using
> custom stuff. It's not supported by upstream and if it fails like in
> your case we don't care.

I'm not asking for upstream support. I'm asking to understand design and =
intent, so I can properly communicate the bug to Fedora, and to users so =
the problem can be fixed. Not just for me.

I totally understand that a grubx64.efi that doesn't contain the modules =
called for in grub.cfg, and points to ESP//EFI/fedora, which doesn't =
contain an x86_64-efi folder containing GRUB modules, isn't going to =
work. And I know how to fix this for myself, but just because I can get =
it to work for me, doesn't mean that's the recommended best practice =
downstream.

So, should the modules be stored on the ESP? Or should they be installed =
in /boot/grub, just as with BIOS computers? Or does it not matter?


> Unless you use one of official ways
> (grub-install, grub-mknetdir, grub-mkrescue or grub-mkstandalone) you
> have an unsupported config which may fail in a number of ways but it's
> not my problem. Using unofficial install way =3D no support. I haven't
> seen any valid reason to use any other install (except when preparing
> coreboot or loongson ROM image). If there are valid reasons a
> corresponding install tool can be added (like it was the case of
> grub-mknetdir).
> Use grub-install to reinstall properly.

My understanding is they do this because grubx64.efi is signed, so they =
include one prebaked and signed grubx64.efi for everyone. But it appears =
to be using an improper prefix to search for additional GRUB modules, =
thus even if they were installed, they wouldn't be found. So that may be =
the Fedora bug? I've filed it here:

https://bugzilla.redhat.com/show_bug.cgi?id=3D903937

But even if we aren't talking about Fedora custom stuff, there is a =
problem for Macs and grub-install. The problem is that for Macs the =
grub-install result is not persistent. The grubx64.efi is not found by =
the Mac EFI boot manager, or the OS X Startup Disk panel. Once the user =
clears NVRAM, or chooses to boot OS X from the Startup Disk panel, it's =
no longer possible to find and thus load grubx64.efi.

For this to work persistently on Macs, the grubx64.efi needs to be =
installed on a JHFS+ volume which contains:

1. a dummy mach_kernel file
2. the grubx64.efi needs to be installed to =
/System/Library/CoreServices/boot.efi
3. a SystemVersion.plist file in the same location as the boot.efi, with =
at least a ProductName field, so that the boot option has a recognizable =
name.

So basically, if you want to support booting on Macs, then there are =
special requirements because they aren't exactly doing things strictly =
the UEFI way.

Further, grub-install doesn't like JHFS+ ESPs, and refuses to install a =
grubx64.efi file if the ESP is not FAT32. I just tried replacing the =
JHFS+ ESP with a FAT32 ESP, and I no longer get the error, and a new =
grubx64.efi is installed, whereas with a JHFS+ ESP this is not the case.

So across the board, this isn't working for EFI Macs out of the box.

Chris Murphy=

