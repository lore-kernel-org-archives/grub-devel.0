Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OymMg-0005EM-0A
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 10:01:34 -0400
Received: from [140.186.70.92] (port=52091 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OymMX-0005Cn-8P
	for grub-devel@gnu.org; Thu, 23 Sep 2010 10:01:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OymMT-0004LU-D8
	for grub-devel@gnu.org; Thu, 23 Sep 2010 10:01:24 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:60288)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OymMT-0004KB-1i
	for grub-devel@gnu.org; Thu, 23 Sep 2010 10:01:21 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OymMQ-0007x1-Qm
	for grub-devel@gnu.org; Thu, 23 Sep 2010 14:01:19 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OymMQ-0001dU-00; Thu, 23 Sep 2010 15:01:18 +0100
Date: Thu, 23 Sep 2010 15:01:18 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100923140117.GX21862@riva.ucam.org>
References: <AANLkTimuK6NoJ_a48PumUM5KJCCufnNeK7cMiaC3D4p-@mail.gmail.com>
	<20100923105422.GS21862@riva.ucam.org>
	<AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Booting 64-bit Linux on a Macbook5,2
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
X-List-Received-Date: Thu, 23 Sep 2010 14:01:32 -0000

On Thu, Sep 23, 2010 at 09:47:44AM -0400, Patrick Doyle wrote:
> Thank you for the reply.  I am able to boot either the 32-bit or the
> 64-bit kernel via grub when it is installed in /dev/sda3 (my Linux
> partition).  But I have to set acpi=off (or maxcpus=1) in order to
> boot the kernel.  (This is a known issue, see
> https://bugzilla.kernel.org/show_bug.cgi?id=13170 and
> https://bugs.launchpad.net/acpi/+bug/341230).  However as I've been
> reading around, it seems that some folks have been able to boot with
> full capabilities (i.e. ACPI and both cores) when booting via EFI.

I'm afraid I don't know how you might do that.  The best way to find out
why your system is hanging at boot is to attach a serial console to it,
if you can, and boot it with console=ttyS0 so that you can see the early
console messages.

> I've compiled a 64-bit version of grub and can bring up boot menus
> with that, but things hang when I attempt to launch the kernel.  I've
> tried both 32 and 64 bit kernels (full installations, actually) as
> well as ext2 and ext4 root file systems.  Nothing I try seems to be
> able to reproduce what I thought I saw work once before.

To me it sounds as if your machine has 64-bit EFI but that for some
reason the 64-bit kernel oopses at boot, before the console comes up.
I've seen this before and a serial console is about the only practical
way to debug it.

> I've tried compiling grub trunk with platform=efi, fetched with bzr,
> but the compile failed.  (I don't have my computer in front of me
> right now, so I can't tell you exactly what failed -- I'll double
> check that, unless that was to be expected).

It should work now; things were in flux over the last few days in the
run-up to the 1.99 freeze.

> Can you tell me if 1.98 supports ext4?  I've seen some (older) web
> pages that claim that it doesn't.  It would be nice to eliminate one
> variable from consideration.

Yes - those web pages are wrong.  They're probably just confused by the
fact that GRUB's 'ext2' module supports all of ext2, ext3, and ext4.

> This might not be the correct forum to ask this, but does anybody know
> what installing the "grub-efi-amd64" package really does for Ubuntu?
> Does it replace the grub-pc package that was presumably installed off
> the CD?

On Ubuntu 10.04 LTS, grub-efi-amd64 installs the files but you have to
install the actual boot loader yourself.  On Ubuntu 10.10, it should
install the boot loader as well.  In both cases, it conflicts with
grub-pc - you can only have one or the other installed at once.

> Should I be using that instead of compiling my own version of
> grub-1.98 (in a VMware box on my Mac) and placing my own version in
> /efi/grub?

Well, it would probably at least save you compiling it.

> Should I expect to install grub-efi-amd64 in /dev/sda3 and be able to
> boot directly from that?

There are instructions for EFI installation on the GRUB wiki
(grub.enbug.org), or the version of grub-install in Ubuntu 10.10 (or for
that matter in quite recent GRUB trunk) should do it automatically.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

