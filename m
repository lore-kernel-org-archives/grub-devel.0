Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U5LO8-00014E-GR
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2013 14:19:32 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49616)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1U5LO2-00013p-Lc
	for grub-devel@gnu.org; Tue, 12 Feb 2013 14:19:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1U5LO0-0001uK-Bj
	for grub-devel@gnu.org; Tue, 12 Feb 2013 14:19:26 -0500
Received: from smtp.volny.cz ([2001:4de8:71c:62::33]:46540)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1U5LO0-0001u3-4e
	for grub-devel@gnu.org; Tue, 12 Feb 2013 14:19:24 -0500
Received: from [192.168.6.162] (unknown [193.86.90.90])
	(using SSLv3 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: starous)
	by smtp.volny.cz (Postfix) with ESMTPSA id BD831260B59
	for <grub-devel@gnu.org>; Tue, 12 Feb 2013 20:19:21 +0100 (CET)
Subject: Re: USB3 3TB HDD boot
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
References: <CAN+r_45iPQV6yKAopDX4L5i3-E3AOttVtsYSzWz9dRZ0nsYQoQ@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-2"
Date: Tue, 12 Feb 2013 20:19:15 +0100
Message-ID: <1360696755.21718.53.camel@pracovna>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:4de8:71c:62::33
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
X-List-Received-Date: Tue, 12 Feb 2013 19:19:31 -0000

Hi Bob,

it is probably not GRUB bug according to Your description - it looks to
be BIOS problem.

1.
Currently I have no idea about Your HW, but it looks like Your xHCI (USB
3.0 controller) is not "native" part of the PC handled by BIOS, i.e.
BIOS cannot boot from any device connected to USB 3.0 port.

Or, if You are able to boot some another USB 3.0 devices on the same USB
3.0 port, BIOS probably cannot handle such huge device (4K sectors and
>2TB) - or has some another problem with Your new device.
But, unfortunately, the final result is the same - BIOS cannot load GRUB
and any other boot loader from Your new SEAGATE drive => You cannot boot
anything directly from such device.

There is no (easy) solution for such situation - it looks to be similar
situation like e.g. if You want boot from CD on some very old machine
where BIOS is able to boot only from floppy and it doesn't support
booting from CD...

Possibly You can use some additional small USB flash disc connected to
USB port where it can be handled by BIOS. Install GRUB manually on this
additional device together with copy of linux and initrd images from
SEAGATE Expansion, properly modify grub.cfg and boot Linux kernel from
it. I am afraid there is no better way. :-(

2.
Maybe is better to use GRUB BugTracker for such things, this case looks
more like bug report than developer's talk.. :-)

BR,
Ales

Bob Lemar wrote:
> Hi, guys
> 
> I got new SEAGATE Expansion USB 3.0 and want to boot linux from it.
> 
> I have successfully booted various linuxes before with different
> loaders from USB thumb flashes. But I cannot do it with this external
> drive.
> 
> There are three problems: USB3, 4K sectors and >2TB.
> 
> I try grub2 (fedora 17). Grub2 doesn't power on external USB drive.
> The drive is spinning up only after some OS is starting to load after
> grub2. So grub2 and BIOS don't see external HDD.
> 
> 
> Can someone point me out:
> 
> 1. either how to turn on external USB3 driver while computer is in grub2?
> 
> 2. or how to load OS with kexec from external USB3 4K sector drive
> (from OS which is located at internal HDD)?
> 
> --
> Best regards, Bob
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



