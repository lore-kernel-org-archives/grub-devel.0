Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CrznB-00064S-22
	for mharc-grub-devel@gnu.org; Fri, 21 Jan 2005 09:29:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Crzn0-0005yz-FM
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:29:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Crzms-0005si-86
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:29:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Crzms-0005pG-0C
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:29:22 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrzY2-000668-8M
	for grub-devel@gnu.org; Fri, 21 Jan 2005 09:14:02 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E374B924A
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 15:08:06 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 23274-05 for <grub-devel@gnu.org>;
	Fri, 21 Jan 2005 15:08:05 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id DC4029061
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 15:08:04 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4E988C046
	for <grub-devel@gnu.org>; Fri, 21 Jan 2005 15:08:04 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzv3vdvt.fsf@marco.marco-g.com>
	<200501211432.54494.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 21 Jan 2005 14:07:51 +0000
In-Reply-To: <200501211432.54494.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 21 Jan 2005 14:32:54 +0100")
Message-ID: <87is5qg9jc.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Loopback device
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
X-List-Received-Date: Fri, 21 Jan 2005 14:29:39 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 21 January 2005 01:12, Marco Gerards wrote:
>> Here is a patch to add loopback support to GRUB.  Although a lot of
>> people told me they would find it useful, I just wrote it out of
>> boredom without thinking about its use, just to figure out how hard
>> it would be.
>
> That's great. That is the very thing I wanted to have.
>
> BTW, I think it is better to make it possible to choose a device type 
> (i.e. if it has a partition table or not). I'm always annoyed with that 
> Linux cannot deal with a hard disk image.

I could add an argument for that.  Such thing is not hard.  But I
don't have a harddisk image around to test this.

Can someone suggest a good image (bochs or so) that has multiple
partitions and filesystems so I can test this?  I prefer ext2.

Thanks,
Marco



