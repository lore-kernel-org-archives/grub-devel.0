Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TC1wf-0002MH-Rs
	for mharc-grub-devel@gnu.org; Thu, 13 Sep 2012 01:26:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:59894)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TC1wc-0002M6-C6
	for grub-devel@gnu.org; Thu, 13 Sep 2012 01:26:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TC1wa-0004a9-Ue
	for grub-devel@gnu.org; Thu, 13 Sep 2012 01:26:30 -0400
Received: from mail-vc0-f169.google.com ([209.85.220.169]:41913)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1TC1wa-0004a5-NF
	for grub-devel@gnu.org; Thu, 13 Sep 2012 01:26:28 -0400
Received: by vcbfl17 with SMTP id fl17so209898vcb.0
	for <grub-devel@gnu.org>; Wed, 12 Sep 2012 22:26:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=8GxbEP65KN7cnUp7hFKBv20QDCDpgR1ygyXMVhSvyog=;
	b=tUG+UuosK6AnAt2cyrGPYpPg6IMX1nYiN6npMWJeiqCBf5BiKvct5IOORyZqVEjESG
	Uk/XEgtPGflT+mWNa6BXtVQyqRUid9+QyOkLnZzZI8kW7MMebj8D194JuGZzD4wzouvy
	/Og80zBkzrAH9F6GkC/HBsw7G55ahw8JN1BXrS6xPECtAGUFPs9GyzPxKHzmA7kT06j+
	9x2WQvdSO6kPiJFEQvSbjIj7D8F9GHw99rM4dC7nLU+lKaggrfdThgeJCODgGiP9u1ft
	/G7K003/XvplFWztRBq65Z6eI/Z/5yC/5MSsxYtzhcNpSlBBUvrWCDjUSIwWSoY6dXXS
	IYCQ==
MIME-Version: 1.0
Received: by 10.220.119.204 with SMTP id a12mr492642vcr.66.1347513988005; Wed,
	12 Sep 2012 22:26:28 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.220.191.66 with HTTP; Wed, 12 Sep 2012 22:26:27 -0700 (PDT)
In-Reply-To: <20120912165701.GA23025@csclub.uwaterloo.ca>
References: <1341864150-9588-1-git-send-email-jslaby@suse.cz>
	<1341864150-9588-3-git-send-email-jslaby@suse.cz>
	<50475396.8020306@gmail.com>
	<CAOx4COXwi8exA6gCv5Ryg4eQyWwe41H5zfYqcan8C28aoND3bw@mail.gmail.com>
	<20120912165701.GA23025@csclub.uwaterloo.ca>
Date: Thu, 13 Sep 2012 13:26:27 +0800
X-Google-Sender-Auth: YQ6j0b7Qq0c2uS0CyEkmocACtQ4
Message-ID: <CAOx4COXLieKSfsSFpExxxvCJaMR_4sZFu237omBR2M583NpMzA@mail.gmail.com>
Subject: Re: [PATCH 3/5] msdos-part: allow embedding in extended partition
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.220.169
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
X-List-Received-Date: Thu, 13 Sep 2012 05:26:31 -0000

2012/9/13 Lennart Sorensen <lsorense@csclub.uwaterloo.ca>:
> On Wed, Sep 12, 2012 at 03:25:43PM +0800, Michael Chang wrote:
>> Installing on extended partition is one of scenarios for SUSE and
>> openSUSE installation. If the /boot resides in a logical partition,
>> the installer would propose installing bootloader to extended
>> partition.  For historic reasons, we prefer partition bootsector than
>> mbr, and use a generic mbr boot code to control the booting to active
>> partition. This is good or bad depends on what's the your view point,
>> but the point here is that for users who upgrade to grub2, we don't
>> want to break his current setup and still offer him the same options
>> he used to install grub. This is the major reason why we have to
>> install grub2 to extended partition.
>>
>> I could understand the patch is not good to be accepted , although it
>> works to solve our problem for now. However we'd like to feedback our
>> situation here and hope that grub2 could consider to support
>> installing to extended partition (I believe there must be more people
>> needs it) or point us a direction how to fix this problem cleanly.
>
> How much room is there in the filesystem for embedding the boot loader?
> It must depend on the filesystem in use too.

Yes. And thanks to the great grub2 would do the check for us. :)

For openSUSE supported filesystem, they're all allowing embedding and
grub|grub2 works pretty well.

I understand the drawbacks and pitfalls that having bootloaders
installed on a partition in use, it's fragile, file system dependent
and not work on lvm partiton.  The question here is that these maybe
not enough to convince people to use mbr as default proposed location,
especially to deal with multiboot setup. I illustrate some of the
problems below:

1. Booting after bios is thus fully controlled by a distro loader and
you couldn't boot into other distro once that *main* disto failed. The
active partition no longer worked.

2. You can't use chainload if you're not installed to a partition.
Grub2 has been done well to probe the foreign os config and knows how
to load the kernel and initrd directly, thus the chainload seems not
required. It's true but only if the foreign OS never changes his
config. There's a problem reported that foregin os not booting after
receiving kernel update. If using chainload then it would not have
problem because it's no depend to config change.

So we are keeping the "boot from partition .." scenario although we
know grub2 not encourage to do this. The question here is that we hope
installing to extended partition could be supported, as unfortunately
that's one of the scenario.

>
> What do you do when the disk is over 2TB in SUSE?  You must be using
> GPT instead for that.  Do you still try to embed the bootloader into
> the filesystem rather than use a GPT boot partition?

I agree with you that for gpt on legacy bios scheme, we should embed
bootloader to the boot partition. Given that generic(or standard) mbr
boot code is no longer to work on gpt (it always shows error, no
active partition ;), there's no good reason to embed bootloader on
partitions in use, assuming that the gpt introduces concept of boot
partition, and the old-day booting from msdos active partition no
longer worked or favored.

However syslinux which prefers living in a partition has provided
gptmbr, it maybe used to boot off a gpt partition. But IMHO for grub,
we should go for the bios boot partition (as it's name says GRAND
UNIFIED ..) and gptmbr might be optional for those still insist in
legacy way.

>
> After all getting rid of the block mapping in grub2 has made it a lot
> less fragile, although you can still do it if you force it.

Yes. Using block-list install is much more improved on 2.00. Thanks
for working on that. :)

Regards,
Michael

>
> --
> Len Sorensen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

