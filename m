Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEBub-0003bc-Oz
	for mharc-grub-devel@gnu.org; Sun, 03 Oct 2004 15:20:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEBuZ-0003ah-LM
	for grub-devel@gnu.org; Sun, 03 Oct 2004 15:20:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEBuZ-0003aC-5d
	for grub-devel@gnu.org; Sun, 03 Oct 2004 15:20:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CEBuZ-0003a6-0h
	for grub-devel@gnu.org; Sun, 03 Oct 2004 15:20:47 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CEBnm-0000Zv-B6
	for grub-devel@gnu.org; Sun, 03 Oct 2004 15:13:46 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 4801B8DFC
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 21:09:54 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 12950-08 for <grub-devel@gnu.org>;
	Sun,  3 Oct 2004 21:09:51 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 81DB686B6
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 21:09:51 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id AFCE9C04B
	for <grub-devel@gnu.org>; Sun,  3 Oct 2004 21:09:44 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410012051570.11723-100000@localhost.localdomain>
	<87oejkf974.fsf@marco.marco-g.com>
	<68697116-1564-11D9-8D2A-000A95A0560C@penguinppc.org>
	<87zn33ekpv.fsf@marco.marco-g.com>
	<CC8BD181-156B-11D9-8D2A-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 03 Oct 2004 19:09:57 +0000
In-Reply-To: <CC8BD181-156B-11D9-8D2A-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Sun, 3 Oct 2004 13:41:12 -0500")
Message-ID: <87mzz3ehyy.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] support SCSI disks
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
X-List-Received-Date: Sun, 03 Oct 2004 19:20:47 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

>>> If a system does turn up later in which some additional searching is
>>> needed, the problem can be resolved then. For now, my preference is
>>> not to write and maintain code that isn't needed, as unneeded code can
>>> only cause bugs.
>>
>> What I mean is not writing unneeded code, just making it a bit more
>> generic.  For example scan from all the childs of aliases for block
>> devices.  In your case scsi/foo will show up.
>
> Keep in mind that on my New World Mac, I have both an "ide1" and an
> "hd" devalias. That will mean that GRUB will find and list both "hd"
> and "ide1/disk" as separate devices, even though they are just
> different names for the same thing. If you're happy with that then
> it's ok with me. Just make sure to check for both device_type == "ide"
> and "ata"; my New World says "ata" but my briQ says "ide".

It is not a problem to be able to access one device in multiple ways.
At least not for me.  It is more important to me to find all block
devices dynamically.

Thanks,
Marco



