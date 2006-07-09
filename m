Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FzNpq-00010h-07
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2006 21:11:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FzNpo-00010Z-32
	for grub-devel@gnu.org; Sat, 08 Jul 2006 21:11:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FzNpl-00010A-Jy
	for grub-devel@gnu.org; Sat, 08 Jul 2006 21:11:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FzNpl-000107-Fd
	for grub-devel@gnu.org; Sat, 08 Jul 2006 21:11:41 -0400
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FzNqW-0005Ah-3w
	for grub-devel@gnu.org; Sat, 08 Jul 2006 21:12:28 -0400
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 6BF6F3C9D65F1
	for <grub-devel@gnu.org>; Sun,  9 Jul 2006 05:02:58 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 9AF2E3C9D65F0
	for <grub-devel@gnu.org>; Sun,  9 Jul 2006 05:02:53 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sun, 9 Jul 2006 03:11:33 +0200
User-Agent: KMail/1.8.2
References: <87wtarepr8.wl%jeroen@vrijschrift.org>
	<200607082310.56584.okuji@enbug.org>
	<877j2nfz5x.wl%jeroen@vrijschrift.org>
In-Reply-To: <877j2nfz5x.wl%jeroen@vrijschrift.org>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200607090311.33372.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499939, version=0.17.2
Subject: Re: [PATCH] Set size of partition correctly in grub_disk_open()
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 09 Jul 2006 01:11:44 -0000

On Sunday 09 July 2006 01:35, Jeroen Dekkers wrote:
> The illogical thing for me is: You ask to open a partition, you get
> back a structure that has half the properties of the partition, and
> the other half has the properties of the disk the partition is on.

I don't see this. When you open a partiton or a disk, you get a device but not 
a disk... don't you?

> For me the grub_disk_* seem to just be an abstract interface to either
> open a disk or a partition. This just worked all fine, except that
> total_sectors that doesn't match what grub_disk_read() does.

Because, for me, a partition is an attribute for a disk.

> > > It's also not really useful: if you're opening a
> > > partition, your are interested in the size of the partition most of
> > > the time, not the size of the disk the partition is on.
> >
> > No. When you open something, you usually have no interest in the size.
>
> Yes, but those unusual places that do have interest in it want to know
> the size of the partition and not the size of the disk that contains
> the partition.

It depends on a case. I sometimes wanted to know disk information even when 
opening a partition, but I don't remember which case exactly. I must take a 
look at the code.

> > blocklist does not. I fixed this bug some weeks ago.
>
> grub_fs_blocklist_open() has the following:
>
> if (disk->total_sectors < blocks[i].offset + blocks[i].length)
>   {
>     grub_error (GRUB_ERR_BAD_FILENAME, "beyond the total sectors");
>     goto fail;
>   }

Ah, you meant the blocklist _filesystem_. I misunderstood that you meant the 
blocklist _command_. Yes, you are right. This is a bug. I haven't tested the 
blocklist filesystem with a partition, so I didn't know this bug. I will fix 
it later.

> > I don't remember about AFFS. I haven't proofread the code carefully.
>
> AFAICS it calculates the position of the root block wrong, by assuming
> that disk->total_sectors is the size of the partition it's reading.

I see. It is definitely a bug. I must fix it.

> The RAID superblock is located at 64KiB before the end of the device,
> which can either be a partition or a whole disk. (For AFFS it seems
> that the root block is located in the middle of the partition)

OK.

> So why do I get a disk structure when I want to open a partition, and
> not a partition structure, if disk structures aren't for partitions?

You get *both*. I assume that the question is the hierarchy. The current 
design is based on this concept:

device -> disk -> partition
      \
       -> net -> protocol

I did want to abstract all kinds of devices as just devices, whenever 
possible. And the real character of a given device is described as attributes 
to the device (here, "disk" and "net"). In this organization, it is natural 
to have "partition" under "disk". If this order is reverse, it is very 
strange to me, because "partition" does not exist without "disk", as the 
purpose of "partition" is to partition a disk. Am I wrong?

Okuji


