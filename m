Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oysj4-0004xG-28
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 16:49:06 -0400
Received: from [140.186.70.92] (port=45084 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oysj2-0004x1-50
	for grub-devel@gnu.org; Thu, 23 Sep 2010 16:49:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oysj0-0004Uc-El
	for grub-devel@gnu.org; Thu, 23 Sep 2010 16:49:03 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:46422)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oysj0-0004UC-3u
	for grub-devel@gnu.org; Thu, 23 Sep 2010 16:49:02 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oysiy-0003Ty-5k
	for grub-devel@gnu.org; Thu, 23 Sep 2010 20:49:00 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Oysiu-0005cL-00; Thu, 23 Sep 2010 21:48:56 +0100
Date: Thu, 23 Sep 2010 21:48:55 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100923204855.GZ21862@riva.ucam.org>
References: <AANLkTimuK6NoJ_a48PumUM5KJCCufnNeK7cMiaC3D4p-@mail.gmail.com>
	<20100923105422.GS21862@riva.ucam.org>
	<AANLkTincTX4m3kVbUf4LkSE-cXUNqVH_xxjDFwrnG=7F@mail.gmail.com>
	<20100923140117.GX21862@riva.ucam.org>
	<AANLkTikjCn5Bx-W1W8_7zn+s0f5+figvkbxPXkJM=PUB@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <AANLkTikjCn5Bx-W1W8_7zn+s0f5+figvkbxPXkJM=PUB@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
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
X-List-Received-Date: Thu, 23 Sep 2010 20:49:05 -0000

On Thu, Sep 23, 2010 at 12:06:37PM -0400, Patrick Doyle wrote:
> On Thu, Sep 23, 2010 at 10:01 AM, Colin Watson <cjwatson@ubuntu.com> wrote:
> > On Thu, Sep 23, 2010 at 09:47:44AM -0400, Patrick Doyle wrote:
> >> reading around, it seems that some folks have been able to boot with
> >> full capabilities (i.e. ACPI and both cores) when booting via EFI.
> >
> > I'm afraid I don't know how you might do that.  The best way to find out
> > why your system is hanging at boot is to attach a serial console to it,
> > if you can, and boot it with console=ttyS0 so that you can see the early
> > console messages.
> 
> Alas, my MacBook doesn't have a built in serial port.  I suspect that
> trying to get early console messages out through a USB serial port
> dongle (especially the cheap Radio Shack one that I have) is doomed to
> frustration.
> 
> OTOH, I have seen references to certain kernel command line parameters
> that make me think that a) EFI provides some sort of console API, and
> b) that Linux might have some sort of support for output to that
> console.  I'll add that to the list of things to look into.

In both cases (USB serial and EFI console), Linux supports console
output, but it isn't initialised early enough to catch oopses early on
in the boot process.

> > To me it sounds as if your machine has 64-bit EFI but that for some
> > reason the 64-bit kernel oopses at boot, before the console comes up.
> > I've seen this before and a serial console is about the only practical
> > way to debug it.
> 
> So, if my 64-bit EFI can boot a 64-bit grub (which seems to be the
> case), can I reasonably expect to boot either a 32 or a 64 bit kernel
> from grub?  Or should I only be able to boot a 64 bit kernel?

If everything is working correctly, then it should be possible to boot
either a 32-bit or a 64-bit kernel, but only the 64-bit kernel will
operate in EFI mode.

> >> This might not be the correct forum to ask this, but does anybody know
> >> what installing the "grub-efi-amd64" package really does for Ubuntu?
> >> Does it replace the grub-pc package that was presumably installed off
> >> the CD?
> >
> > On Ubuntu 10.04 LTS, grub-efi-amd64 installs the files but you have to
> > install the actual boot loader yourself.  On Ubuntu 10.10, it should
> > install the boot loader as well.  In both cases, it conflicts with
> > grub-pc - you can only have one or the other installed at once.
> 
> Just to make sure I'm understanding this correctly, should I do
> something vaguely similar to:
> 
> $ apt-get remove grub-pc
> $ apt-get install grub-efi-amd64
> $ grub-install /dev/sda3
> 
> ... if I want an EFI aware, 64-bit grub installed as my bootloader?

You don't need to explicitly remove grub-pc, since grub-efi-amd64
already conflicts with it.  grub-install will only work on 10.10, and on
EFI it doesn't take a device argument - instead it creates a grub.efi
image (there are a few possible names) and puts it in a particular
place.  On 10.04, you'll have to look up the documentation on
grub.enbug.org.  I strongly suggest looking through that documentation
anyway to orient yourself.

If you're already expecting to place an image in /efi/grub on your OS X
file system, then you might be better off following the wiki
instructions anyway ...

> If I do that, what should I expect to be differerent than the grub-pc
> bootloader that was (presumably) installed when I installed Ubuntu?

You get a new and exciting host of problems, since EFI mode is in
general less well-tested. :-)

> >> Should I be using that instead of compiling my own version of
> >> grub-1.98 (in a VMware box on my Mac) and placing my own version in
> >> /efi/grub?
> >
> > Well, it would probably at least save you compiling it.
> 
> Right now, when I compile it, I do so in order to produce a set of
> files that I can place in /efi/grub on my MacOS file system.  If I
> install grub-efi-amd64, it will be installed in the partition and in
> files on my Linux file system,

Sure, but you can always copy the resulting image around.

Cheers,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

