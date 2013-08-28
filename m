Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VEgv1-00009x-Hv
	for mharc-grub-devel@gnu.org; Wed, 28 Aug 2013 10:40:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57107)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1VEguv-00007k-19
	for grub-devel@gnu.org; Wed, 28 Aug 2013 10:40:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1VEgup-0007nw-Jn
	for grub-devel@gnu.org; Wed, 28 Aug 2013 10:40:16 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:56314)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1VEgup-0007nq-GH
	for grub-devel@gnu.org; Wed, 28 Aug 2013 10:40:11 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id 17C272B868
	for <grub-devel@gnu.org>; Wed, 28 Aug 2013 10:43:43 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Wed, 28 Aug 2013 10:43:43 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Wed, 28 Aug 2013 10:43:42 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub2 boot freedos kernel.sys
Message-ID: <20130828144342.GI12616@csclub.uwaterloo.ca>
References: <CAPSTsksNaYcSDPCkz0NoyjgJu784oLBz0bduzo4MH-AMK4pNQA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPSTsksNaYcSDPCkz0NoyjgJu784oLBz0bduzo4MH-AMK4pNQA@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 129.97.134.52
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
X-List-Received-Date: Wed, 28 Aug 2013 14:40:22 -0000

On Wed, Aug 28, 2013 at 12:04:31PM +0300, Beeblebrox wrote:
> I would like to know if the following is possible:
> 
> * USB thumb drive has grub-1.98 on hd(0,1) gpt layout (boot-bios is hd0,2)
> * hd(0,1)/boot/freedos has files
> autoexec.bat, command.com, config.sys, kernel.sys, sys.com
> Un-tarred from freedos FDOEM.144 and copied into folder
> * Boot into USB drive's grub2 boot menu and try to boot freedos by:
> menuentry "DOS kernel" {
>    root=UUID=8D40-EC8D
>    chainloader --ebx=0x0180 (hd0,1)/boot/freedos/kernel.sys
>    boot  }
> gives err msg: "wrong signature". Probably expected, since files being
> booted are for a "virtual floppy", but I also tried it with the files from
> ke386f32 .zip as well.
> 
> Q: Is what I'm trying to do possible?
> I don't want to boot into a ram-limited 1.44 or 2.88 virtual floppy. My
> purpose for this is to be able to make mobo BIOS-updates (place BIOS
> dosflash.exe + bios.rom files on USB drive, boot into grub2 -> chainload to
> dos, mount thumbdrive in dos to make files visible, run dosflash.exe)
> 
> I asked this question on the freedos mail list, but they could not help
> much because of insufficient grub2 expertise. The feasibility of the
> concept is described here:
> http://www.novell.com/coolsolutions/feature/3612.html
> I would appreciate some help on how to get this done, or if someone has
> ideas on how to flash the BIOS using the grub2 menu, that would also work.
> Regards.

I don't see how that describes any such thing.  It is perfectly known
how to boot linux kernel and a ramdisk of arbitrary size.  linux was
designed to allow exactly that.  DOS was NOT designed to have ramdisks
loaded along with the OS.  DOS doesn't even have much of a clue about
devices without the BIOS doing all the work unless you add device drivers
to help it.

I think the most practical thing to do would be to make a bootable USB
key and use that along with the USBASPI.SYS driver to get access to the
rest of the USB key after booting DOS.  That should work, and I see
no practical difference from what you were proposing in terms of what
it accomplishes.  Sure you boot to a virtual floppy but then the virtual
floppy can load the USB driver and mount the rest of the USB drive as
a harddisk to access the BIOS file.

You are trying to make it way too complicated.  DOS doesn't like
complicated.

Remember DOS needs access to config.sys and autoexec.bat using primitive
BIOS disk access calls.  That is why the BIOS emulates a floppy drive
while booting from USB.  DOS has no idea how to access a USB drive
normally.  now if you could have the BIOS emulate a harddisk using the
USB key, DOS could boot from that too and use it directly I suspect, but
that would involve the BIOS booting the USB drive directly, not using
grub as far as I know, since the BIOS has to setup the disk emulation
so that the BIOS calls needed by DOS to access the disk are present.

I doubt grub can ask the BIOS to setup such emulation, and grub does
not stick around in memory after loading the OS to provide such access.

-- 
Len Sorensen

