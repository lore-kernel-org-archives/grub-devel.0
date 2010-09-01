Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Oqqyf-0008Cj-7K
	for mharc-grub-devel@gnu.org; Wed, 01 Sep 2010 13:20:01 -0400
Received: from [140.186.70.92] (port=38164 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Oqqyc-0008Bb-9r
	for grub-devel@gnu.org; Wed, 01 Sep 2010 13:19:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oqqyb-0000P9-3W
	for grub-devel@gnu.org; Wed, 01 Sep 2010 13:19:58 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:35758)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Oqqya-0000Op-SU
	for grub-devel@gnu.org; Wed, 01 Sep 2010 13:19:57 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqqyY-0002Kb-N4
	for grub-devel@gnu.org; Wed, 01 Sep 2010 17:19:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OqqyX-0003dq-00; Wed, 01 Sep 2010 18:19:53 +0100
Date: Wed, 1 Sep 2010 18:19:52 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100901171950.GK21862@riva.ucam.org>
References: <AANLkTi=3KUoZUs5gqNDeHTETZyginn_uqBvyC++wzDOz@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <AANLkTi=3KUoZUs5gqNDeHTETZyginn_uqBvyC++wzDOz@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: release notes for 1.99 ?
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
X-List-Received-Date: Wed, 01 Sep 2010 17:19:59 -0000

On Wed, Sep 01, 2010 at 08:40:05AM -0700, Bruce Edge wrote:
> Is there a release notes page for the upcoming 1.99 release?
> (Or any other 1.99 specific info either for that matter)

There was only one entry for 1.99 in our NEWS file.  I've gone through
ChangeLog and fleshed that out a lot.  Here's what I have so far.
Developers, please do review this, correct anything that's wrong, and
add anything important that's missing.

Entries are roughly in reverse chronological order, like ChangeLog.


* New relocator.  Allows for more kernel support and more
  straightforward loader writing.

* Handle USB pendrives exposed as floppies.

* New Automake-based build system.

* Add `sendkey' command (i386-pc only).

* ZFS support in `grub-install' and `grub-mkconfig'.  Note: complete
  functionality requires external ZFS implementation (available from
  grub-extras).

* Support 1.x versions of mdadm metadata.

* Fix corruption when reading Reiserfs directory entries.

* Bidirectional text and diacritics support.

* Skip LVM snapshots.

* MIPS Yeeloong firmware port.

* Change grub-mkdevicemap to emit /dev/disk/by-id/ names where possible
  on GNU/Linux.

* Add `grub-mkconfig' support for Xen with Linux.

* Add `grub-mkconfig' support for initrd images on Fedora 13.

* Support >3GiB and <16MiB RAM in i386-qemu.

* Add support for Cirrus 5446 and Bochs video cards.

* Load more appropriate video drivers automatically in `grub-mkconfig'.

* USB improvements, including hotplugging/hotunplugging, hub support,
  and USB serial support.

* AMD Geode CS5536 support.

* Extensive updates to the Texinfo documentation.

* Add `grub-probe' support for the btrfs filesystem, permitting / to
  reside on btrfs as long as /boot is on a filesystem natively supported
  by GRUB.

* Handle symbolic links under /dev/mapper on GNU/Linux.

* Handle installation across multiple partition table types.

* Add `cmostest' command (i386/x86_64 only).

* Add support for DM-RAID disk devices on GNU/Linux.

* Remove `grub-mkisofs'.  `grub-mkrescue' now uses GNU xorriso to build
  CD images.

* `grub-mkrescue' support for EFI, coreboot, and QEMU platforms.

* Unify `grub-mkimage' source code across platforms.

* Fix VGA (as opposed to VBE) video driver, formerly a terminal driver.

* Add menu hotkey support.

* Add support for the nilfs2 filesystem.

* `grub-probe' and `grub-mkconfig' support for NetBSD.

* Support setting a background image in `grub-mkconfig'.

* Support multiple terminals in `grub-mkconfig'.

* Regexp support.

* MIPS multiboot2 support.

* Multiboot2 tag support.

* sunpc partition table support.

* Add a number of new language features to GRUB script: `for', `while',
  `until', `elif', function parameters, `break', `continue', and
  `shift'.

* Support nested partition tables.  GRUB now prefers to name partitions
  in the form `(hd0,msdos1,bsd1)' rather than `(hd0,1,a)'.

* Speed up consecutive hostdisk operations on the same device.

* Compile parts of `grub-emu' as modules.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

