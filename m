Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OcIky-0001bI-Mm
	for mharc-grub-devel@gnu.org; Fri, 23 Jul 2010 09:57:44 -0400
Received: from [140.186.70.92] (port=49677 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OcIkv-0001aH-91
	for grub-devel@gnu.org; Fri, 23 Jul 2010 09:57:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcIks-0000QK-4y
	for grub-devel@gnu.org; Fri, 23 Jul 2010 09:57:41 -0400
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:49917)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1OcIks-0000QB-2q
	for grub-devel@gnu.org; Fri, 23 Jul 2010 09:57:38 -0400
Received: from caffeine.csclub.uwaterloo.ca (localhost [127.0.0.1])
	by caffeine.csclub.uwaterloo.ca (Postfix) with ESMTP id 1668D25A4
	for <grub-devel@gnu.org>; Fri, 23 Jul 2010 09:57:37 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id 08CBBB403; Fri, 23 Jul 2010 09:57:37 -0400 (EDT)
Date: Fri, 23 Jul 2010 09:57:37 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100723135737.GK2632@caffeine.csclub.uwaterloo.ca>
References: <20100722212326.GJ2632@caffeine.csclub.uwaterloo.ca>
	<4C492F0B.6020701@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4C492F0B.6020701@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-Virus-Scanned: ClamAV using ClamSMTP
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub2 on power6 box.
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
X-List-Received-Date: Fri, 23 Jul 2010 13:57:42 -0000

On Fri, Jul 23, 2010 at 07:56:27AM +0200, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 07/22/2010 11:23 PM, Lennart Sorensen wrote:
> > I am trying to use grub2 to boot an IBM p520 power6 box.  I know yabo=
ot
> > can do the job, but it doesn't deal with software raid, ext4, LVM or
> > anything else useful.
> >
> > I have managed to get as far as booting to a grub prompt from disk.
> > Unfortunately it doesn't appear to be seeing any disks at that point.
> >
> > The way I got it this far was to create an 8MB (smallest cfdisk would
> > make) PReP boot partition, and then run grub-mkimage -n -o /tmp/grub =
-O
> > powerpc-ieee1275 *.mod in the ieee1275 grub directory.  I then dd'd
> > /tmp/grub to /dev/sda1 (the PReP boot partition).
> >
> >  =20
> You need to add -p "<your /boot/grub in grub notation>". Also avoid the
> raid and lvm-related modules you don't need. OFW exposes ghost devices
> so assembling raids which involves looking at all devices is slow

I will try that (although I think I did).

I can't even get it to do ls on any disk or anything.  It really seems
to be behaving as if it doesn't detect any disks.

--=20
Len Sorensen

