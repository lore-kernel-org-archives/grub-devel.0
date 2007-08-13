Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IKetm-0008Mq-H1
	for mharc-grub-devel@gnu.org; Mon, 13 Aug 2007 14:44:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IKetk-0008KL-1Y
	for grub-devel@gnu.org; Mon, 13 Aug 2007 14:44:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IKeti-0008Hm-5m
	for grub-devel@gnu.org; Mon, 13 Aug 2007 14:44:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IKeth-0008HT-P9
	for grub-devel@gnu.org; Mon, 13 Aug 2007 14:44:13 -0400
Received: from nf-out-0910.google.com ([64.233.182.188])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1IKeth-0003oz-D3
	for grub-devel@gnu.org; Mon, 13 Aug 2007 14:44:13 -0400
Received: by nf-out-0910.google.com with SMTP id f5so629653nfh
	for <grub-devel@gnu.org>; Mon, 13 Aug 2007 11:44:10 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=UUx/kvIwajEt85C2fYHfBwWuXtAfsH2mVIW3G/wHgGnRuitA4YqqTfHYC1SqO8s5+RoPWbuTsCcSGiCnim/iRkTprETiJv2/EOH+KvRQhZi8Ve6bqAg8Eanz7/sAH7eUTrJ4I6seN6YXy8xHrYjcJCgkC0FGjcH/5cLZukwY5CM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=d3yuzciZcBZeU9zqywM59zAwPBWhquJnIGHb8+OE/TkvlS+syRLO2eLAh6dF4VuKUqwqssJrO+A4KL/3jAvaxoNFTZ5nmcfFlo/MjCW5odyX+dCAnObgKFTSbWPUH8HU82+xvqlmFsHXlzn4zpyk416zPIIJuIrmSImfAYEOmGI=
Received: by 10.86.68.16 with SMTP id q16mr4929908fga.1187030649924;
	Mon, 13 Aug 2007 11:44:09 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Mon, 13 Aug 2007 11:44:09 -0700 (PDT)
Message-ID: <8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
Date: Mon, 13 Aug 2007 14:44:09 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <87bqdb5o4s.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
	<87bqdb5o4s.fsf@xs4all.nl>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Using GRUB2 for booting from CD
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
X-List-Received-Date: Mon, 13 Aug 2007 18:44:16 -0000

On 13/08/07, Marco Gerards <mgerards@xs4all.nl> wrote:
> "Alex Roman" <alex.roman@gmail.com> writes:
>
> Does this mean you implemented IDE support, etc? :-)

Not yet :( but that's coming :)

I'm doing it the Grub Legacy way of having a "stage 1" specifically
for CD-ROM booting. So, instead of using diskboot.S, for "disk"
booting, I use a cdboot.S which loads the kernel at the right address
and boots it.

>
> The filesystem should automatically be detected.  What you can do is
> dumping the first sector of the CDROM to see if it is read correctly.
>
> Have a look at grub_iso9660_mount.  It first tries to read the
> superblock.  Next it does is checking if it is actually an ISO9660
> filesystem (by checking for "CD001").  This function should reach
> "return data" if it is indeed a ISO9660 filesystem.

I've been adding some debug prints in there...

I've modified biosdisk.c to recognize drives like (cd0) which
basically start at 0xe0 and have no partitions.

When I try to do something like ls (cd0)/, QEMU freezes (and I don't
see the prints I added), bochs quickly resets (and if the prints do
show up, I don't have time to see them before it resets)... :( I'll
probably step through with gdb or something...

>
> What you could do first is checking if grub-emu can read your
> filesystem image.  That way you can easily see if the problem is in my
> code or in your code.

How can I use grub-emu with a CD-ROM image?


Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


