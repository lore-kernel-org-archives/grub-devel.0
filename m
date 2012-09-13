Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TCBiS-0006XA-9c
	for mharc-grub-devel@gnu.org; Thu, 13 Sep 2012 11:52:32 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36089)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TCBiM-0006Ef-BM
	for grub-devel@gnu.org; Thu, 13 Sep 2012 11:52:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TCBiH-0006Nc-Oa
	for grub-devel@gnu.org; Thu, 13 Sep 2012 11:52:26 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:51442)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TCBiH-0006NV-KC
	for grub-devel@gnu.org; Thu, 13 Sep 2012 11:52:21 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id BFAEE20C7C
	for <grub-devel@gnu.org>; Thu, 13 Sep 2012 11:52:19 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Thu, 13 Sep 2012 11:52:19 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Thu, 13 Sep 2012 11:52:19 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/5] msdos-part: allow embedding in extended partition
Message-ID: <20120913155219.GB23025@csclub.uwaterloo.ca>
References: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
	<1341864150-9588-3-git-send-email-jslaby@suse.cz>
	<50475396.8020306@gmail.com>
	<CAOx4COXwi8exA6gCv5Ryg4eQyWwe41H5zfYqcan8C28aoND3bw@mail.gmail.com>
	<20120912165701.GA23025@csclub.uwaterloo.ca>
	<CAOx4COXLieKSfsSFpExxxvCJaMR_4sZFu237omBR2M583NpMzA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOx4COXLieKSfsSFpExxxvCJaMR_4sZFu237omBR2M583NpMzA@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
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
X-List-Received-Date: Thu, 13 Sep 2012 15:52:29 -0000

On Thu, Sep 13, 2012 at 01:26:27PM +0800, Michael Chang wrote:
> Yes. And thanks to the great grub2 would do the check for us. :)
> 
> For openSUSE supported filesystem, they're all allowing embedding and
> grub|grub2 works pretty well.
> 
> I understand the drawbacks and pitfalls that having bootloaders
> installed on a partition in use, it's fragile, file system dependent
> and not work on lvm partiton.  The question here is that these maybe
> not enough to convince people to use mbr as default proposed location,
> especially to deal with multiboot setup. I illustrate some of the
> problems below:
> 
> 1. Booting after bios is thus fully controlled by a distro loader and
> you couldn't boot into other distro once that *main* disto failed. The
> active partition no longer worked.

Makes sense.

> 2. You can't use chainload if you're not installed to a partition.
> Grub2 has been done well to probe the foreign os config and knows how
> to load the kernel and initrd directly, thus the chainload seems not
> required. It's true but only if the foreign OS never changes his
> config. There's a problem reported that foregin os not booting after
> receiving kernel update. If using chainload then it would not have
> problem because it's no depend to config change.

I personally have never understood the desire for multiple linux installs
on a machine, and hence have never had a reason to have more than one
grub on the system.  Any other OS for me has always been one windows
install (and I don't have those very often either).

I used to install grub to the partition because whenever you reinstalled
windows it would overwrite the MBR and being able to change the active
partition to get back to linux was handy.  But since windows 95/98 aren't
common anymore, the need to reinstall windows every 3 to 6 months to keep
it working seems to have gone away, so now I just have grub in the MBR.
But that's just how I do things.

> So we are keeping the "boot from partition .." scenario although we
> know grub2 not encourage to do this. The question here is that we hope
> installing to extended partition could be supported, as unfortunately
> that's one of the scenario.

As far as I am aware, you can tell grub to force using the blockmap,
but it does require passing the appropriate force argument to do it.

> I agree with you that for gpt on legacy bios scheme, we should embed
> bootloader to the boot partition. Given that generic(or standard) mbr
> boot code is no longer to work on gpt (it always shows error, no
> active partition ;), there's no good reason to embed bootloader on
> partitions in use, assuming that the gpt introduces concept of boot
> partition, and the old-day booting from msdos active partition no
> longer worked or favored.

gpt does have a specific partition type to use for bootloaders, and grub
will use it automatically.  It works great.

Of course that again gives you back the problem of chainloading,
since there can be only one such partition on a given system I suspect.
I could be wrong, perhaps you could have multiple, but keeping track of
which is which sounds complicated.

> However syslinux which prefers living in a partition has provided
> gptmbr, it maybe used to boot off a gpt partition. But IMHO for grub,
> we should go for the bios boot partition (as it's name says GRAND
> UNIFIED ..) and gptmbr might be optional for those still insist in
> legacy way.

I believe gptmbr is to allow a legacy bios system to load the mbr and
execute code that will go do the right thing for a gpt disk (which a
legacy bios doesn't understand of course).

> >
> > After all getting rid of the block mapping in grub2 has made it a lot
> > less fragile, although you can still do it if you force it.
> 
> Yes. Using block-list install is much more improved on 2.00. Thanks
> for working on that. :)

Well someone did.  I mainly use grub, and report bugs when I find them
(mostly on IBM powerpc since x86 generally just works).  After much
discovery of endianess bugs and other fun stuff grub2 actually works
quite well on ibm powerpc machines now.  The serial console display is a
bit messed up for the menu still, although I haven't looked into why yet.
Perhaps I should.  I think they use ANSI rather than vt100 or something.

-- 
Len Sorensen

