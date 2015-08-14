Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZQFj2-0007gk-Ts
	for mharc-grub-devel@gnu.org; Fri, 14 Aug 2015 10:12:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36336)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZQFj0-0007fl-4D
	for grub-devel@gnu.org; Fri, 14 Aug 2015 10:12:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZQFiw-00011N-8t
	for grub-devel@gnu.org; Fri, 14 Aug 2015 10:12:50 -0400
Received: from mail-oi0-x232.google.com ([2607:f8b0:4003:c06::232]:32921)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZQFiw-00010z-3t
	for grub-devel@gnu.org; Fri, 14 Aug 2015 10:12:46 -0400
Received: by oio137 with SMTP id 137so44865927oio.0
	for <grub-devel@gnu.org>; Fri, 14 Aug 2015 07:12:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=YzBaWvN4qucIKKbQaISK4P+qvkwrjEawI9XO6WJEUcA=;
	b=jFHdl3PbTNTmYjOtS7lycrhurjrB9SrU4GdtpSXg/Yz/AyIaTLa4avW3Dfi+NJrC3j
	k6Vq+XQn1Jzax4pTnf4W1vF0Q57UeQfFHXilYZZLlSWI8s14NgY/gppG8QH3uyB/FMB/
	675hudFR87i5R0cISzxV1BOr6KgVY4xP7pECh+s0c4TGuMOvLILjfRBjAgig4Z5ZvHRq
	jlQeWgZBnV6wD98bHNr2TBHnOzvm58s3GZNPJ6K/3T4E5kqRtlzmrp/fiLg0UseBiT3U
	C/SDgcm265xs1BwJt0kv8YQIQnKw6+8TbhUh3JExB6poIIrPYksB7DkZYxge9VjV/9R4
	QnNQ==
MIME-Version: 1.0
X-Received: by 10.202.77.78 with SMTP id a75mr27903713oib.32.1439561565714;
	Fri, 14 Aug 2015 07:12:45 -0700 (PDT)
Received: by 10.202.214.12 with HTTP; Fri, 14 Aug 2015 07:12:45 -0700 (PDT)
In-Reply-To: <20150814122923.GA14446@aepfle.de>
References: <20150814122923.GA14446@aepfle.de>
Date: Fri, 14 Aug 2015 17:12:45 +0300
Message-ID: <CAA91j0WE0U+mmcYroJVaYkizORj_KaMTBTEThnxMOEyiFmDmCQ@mail.gmail.com>
Subject: Re: i386-pc target and no block lists
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::232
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
X-List-Received-Date: Fri, 14 Aug 2015 14:12:51 -0000

On Fri, Aug 14, 2015 at 3:29 PM, Olaf Hering <olaf@aepfle.de> wrote:
> Last night I finally got around to update my grub1 chainloader to grub2.
> During install of the bootloader I ran into this issue:
>
> grub-install: warning: Embedding is not possible.  GRUB can only be installed in this setup by using blocklists.  However, blocklists are UNRELIABLE and their use is discouraged..
>
> I think everyone just gets around this message by always passing
> --do-it-anyway to grub2-install. At least the distro I'm using does
> this.
>
> But since the system I just reinstalled is still fresh I wonder what
> needs to be done to avoid the --do-it-anyway option?

If device onto which you install contains filesystem it has to provide
enough space to embed core.img outside of filesystem space. In
practice this means btrfs - the only besides zfs that reserves enough
space. Or install grub in MBR, 1MiB is enough.

>                                                                              Right now I can not
> imagine how the partition/filesystem layout has to look like.
>
> Olaf
>
>
> esprimo:~ #  parted -s /dev/disk/by-id/wwn-0x50014ee2590ff8f9 unit s print
> odel: ATA WDC WD6400BEVT-2 (scsi)
> Disk /dev/sda: 1250263728s
> Sector size (logical/physical): 512B/512B
> Partition Table: msdos
>
> Number  Start       End          Size         Type      File system     Flags
>  1      2048s       4196351s     4194304s     primary   ext3            boot, type=83
>  2      4196352s    6293503s     2097152s     primary   ext2            type=83
>  3      6293504s    23070719s    16777216s    primary   linux-swap(v1)  type=82
>  4      23070720s   1250263727s  1227193008s  extended                  lba, type=0f
>  5      23072768s   111153151s   88080384s    logical   ext4            type=83
>  6      111155200s  199235583s   88080384s    logical   fat32           type=83
>  7      199237632s  287318015s   88080384s    logical   ext4            type=83
>  8      287320064s  375400447s   88080384s    logical   ext3            type=83
>  9      375402496s  463482879s   88080384s    logical   ext4            type=83
> 10      463484928s  1250263727s  786778800s   logical   xfs             type=83
>

There was really no need to post the whole trace. And such question is
better asked on help-grub.

