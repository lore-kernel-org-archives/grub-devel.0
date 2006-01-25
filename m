Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F1rTl-0006Ei-21
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2006 15:42:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F1rTi-0006AV-ST
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:42:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F1rTh-00065D-6j
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:42:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F1rTh-000650-2Q
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:42:53 -0500
Received: from [194.109.24.22] (helo=smtp-vbr2.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F1rR8-0002wg-JN
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:40:14 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr2.xs4all.nl (8.13.3/8.13.3) with ESMTP id k0PKdxki018809
	for <grub-devel@gnu.org>; Wed, 25 Jan 2006 21:40:00 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ef39265d0601241456s78717c2xc858f5434eafba6f@mail.gmail.com>
	<ef39265d0601241500g4d39a56bwc033109e5bd0df0c@mail.gmail.com>
	<873bjd5gkt.fsf@xs4all.nl>
	<ef39265d0601242003u22cf67cfub4e09abfd97d757e@mail.gmail.com>
	<87u0bsprup.fsf@xs4all.nl>
	<ef39265d0601251221w1113ec9cg14f2543d1dcb7b0a@mail.gmail.com>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Wed, 25 Jan 2006 21:40:01 +0100
In-Reply-To: <ef39265d0601251221w1113ec9cg14f2543d1dcb7b0a@mail.gmail.com>
	(Poe Chen's message of "Wed, 25 Jan 2006 15:21:50 -0500")
Message-ID: <8764o8yrby.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Successfully boot from a floppy on a GPT partitioned 2.18TB
	system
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
X-List-Received-Date: Wed, 25 Jan 2006 20:42:55 -0000

Poe Chen <poe.poechen@gmail.com> writes:

>>
>> Right.  have you tested how well GRUB can handle big filesystems, or
>> don't you have any?
>
>
> Like I said, I'm using GRUB2 to floppy boot a 2.1TB machine (the main
> barrier with large file system is 2TB) and t looks like it's working fine.
> However, I do have problems installing GRUB2 on the RAID system.  I'll
> describe it in another post.

Software RAID is not supported yet, if that is the question.

>> About the (hd0,0) to (hd0,1), it means that if you have (hd0,0) in regular
>> > PC partition table, it becomes (hd0,1) in GPT format.  Not sure why, but
>> > that's how I boot it since I can't find anything under (hd0,0) once I
>> switch
>> > to GPT.
>>
>> Oh, I see.  That's something that should be fixed I think.  I will
>> have a look at it, but it won't happen this month.
>
> That's a bug?  I thought that's how GPT partition works....  =)

Well, I am not sure. :-)

--
Marco



