Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CUmz2-00053r-HU
	for mharc-grub-devel@gnu.org; Thu, 18 Nov 2004 09:10:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CUmz0-00053l-Kn
	for grub-devel@gnu.org; Thu, 18 Nov 2004 09:09:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CUmz0-00053Z-5s
	for grub-devel@gnu.org; Thu, 18 Nov 2004 09:09:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CUmz0-00053W-30
	for grub-devel@gnu.org; Thu, 18 Nov 2004 09:09:58 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CUmq3-0003ek-6u
	for grub-devel@gnu.org; Thu, 18 Nov 2004 09:00:45 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id C6B16E264
	for <grub-devel@gnu.org>; Thu, 18 Nov 2004 14:58:15 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 24223-03 for <grub-devel@gnu.org>;
	Thu, 18 Nov 2004 14:58:13 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E7CE2E2B1
	for <grub-devel@gnu.org>; Thu, 18 Nov 2004 14:58:07 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 88F80C045
	for <grub-devel@gnu.org>; Thu, 18 Nov 2004 14:58:07 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87actg8ehq.fsf@marco.marco-g.com>
	<200411181032.10290.okuji@enbug.org>
	<8765434epy.fsf@marco.marco-g.com>
	<200411181220.04322.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 18 Nov 2004 13:58:14 +0000
In-Reply-To: <200411181220.04322.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 18 Nov 2004 12:20:04 +0100")
Message-ID: <87llcz45u1.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Partition modules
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
X-List-Received-Date: Thu, 18 Nov 2004 14:09:58 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Thursday 18 November 2004 11:46, Marco Gerards wrote:
>> The BSD disklabel is a weird special case.  Perhaps we need some kind
>> of nested partitions or so.  I don't know if that will make sense
>> because I have no knowledge about BSD slices and how they are used.
>
> Take a look at this:
>
> http://www.freebsd.org/doc/en_US.ISO8859-1/books/handbook/disk-organization.html
>
> Note that you can make a BSD disklabel without any PC partition, if you 
> wish. This is not supported by GRUB legacy (except for floppies).

Thanks a lot for this information.

If I understand the GRUB 2 partition code correctly, such partition is
identified with only a command, right?  For example: (hd0,,a).  Am I
right about this?

At the moment the partition (slice) type is checked to figure out if
there is a BSD partition.  If so, the BSD partitions are iterated.
How about the apple, amiga, etc?  Does it work the same?  Otherwise
code might be shared.

Because I do not have *BSD installed on any system I can not work on
this, but it might be worthwhile to think about this and make it a
todo item related to the PPC port.

Thanks,
Marco



