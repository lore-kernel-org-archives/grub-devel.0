Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TBqGG-00036Z-Fn
	for mharc-grub-devel@gnu.org; Wed, 12 Sep 2012 12:58:00 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40439)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TBqFs-0002yu-DZ
	for grub-devel@gnu.org; Wed, 12 Sep 2012 12:57:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TBqFM-00010c-07
	for grub-devel@gnu.org; Wed, 12 Sep 2012 12:57:36 -0400
Received: from mail.csclub.uwaterloo.ca ([129.97.134.52]:51079)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1TBqFL-000107-Ss
	for grub-devel@gnu.org; Wed, 12 Sep 2012 12:57:03 -0400
Received: from caffeine.csclub.uwaterloo.ca (caffeine.csclub.uwaterloo.ca
	[129.97.134.17])
	by mail.csclub.uwaterloo.ca (Postfix) with SMTP id B35CB20715
	for <grub-devel@gnu.org>; Wed, 12 Sep 2012 12:57:01 -0400 (EDT)
Received: by caffeine.csclub.uwaterloo.ca (sSMTP sendmail emulation);
	Wed, 12 Sep 2012 12:57:01 -0400
From: "Lennart Sorensen" <lsorense@csclub.uwaterloo.ca>
Date: Wed, 12 Sep 2012 12:57:01 -0400
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 3/5] msdos-part: allow embedding in extended partition
Message-ID: <20120912165701.GA23025@csclub.uwaterloo.ca>
References: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
	<1341864150-9588-3-git-send-email-jslaby@suse.cz>
	<50475396.8020306@gmail.com>
	<CAOx4COXwi8exA6gCv5Ryg4eQyWwe41H5zfYqcan8C28aoND3bw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAOx4COXwi8exA6gCv5Ryg4eQyWwe41H5zfYqcan8C28aoND3bw@mail.gmail.com>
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
X-List-Received-Date: Wed, 12 Sep 2012 16:57:59 -0000

On Wed, Sep 12, 2012 at 03:25:43PM +0800, Michael Chang wrote:
> Installing on extended partition is one of scenarios for SUSE and
> openSUSE installation. If the /boot resides in a logical partition,
> the installer would propose installing bootloader to extended
> partition.  For historic reasons, we prefer partition bootsector than
> mbr, and use a generic mbr boot code to control the booting to active
> partition. This is good or bad depends on what's the your view point,
> but the point here is that for users who upgrade to grub2, we don't
> want to break his current setup and still offer him the same options
> he used to install grub. This is the major reason why we have to
> install grub2 to extended partition.
> 
> I could understand the patch is not good to be accepted , although it
> works to solve our problem for now. However we'd like to feedback our
> situation here and hope that grub2 could consider to support
> installing to extended partition (I believe there must be more people
> needs it) or point us a direction how to fix this problem cleanly.

How much room is there in the filesystem for embedding the boot loader?
It must depend on the filesystem in use too.

What do you do when the disk is over 2TB in SUSE?  You must be using
GPT instead for that.  Do you still try to embed the bootloader into
the filesystem rather than use a GPT boot partition?

After all getting rid of the block mapping in grub2 has made it a lot
less fragile, although you can still do it if you force it.

-- 
Len Sorensen

