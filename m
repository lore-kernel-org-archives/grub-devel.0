Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dn42U-000709-8W
	for mharc-grub-devel@gnu.org; Mon, 27 Jun 2005 20:33:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dn42M-0006x1-Dw
	for grub-devel@gnu.org; Mon, 27 Jun 2005 20:33:14 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dn42D-0006qT-HN
	for grub-devel@gnu.org; Mon, 27 Jun 2005 20:33:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dn42D-0006jA-8Z
	for grub-devel@gnu.org; Mon, 27 Jun 2005 20:33:05 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dn3zf-0003ko-3B
	for grub-devel@gnu.org; Mon, 27 Jun 2005 20:30:27 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Dn3vK-0002lR-PH
	for grub-devel@gnu.org; Mon, 27 Jun 2005 20:25:58 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87r7eo42he.fsf@student.han.nl>
References: <2d5a560e06481e7a00c3495609cc49c9@penguinppc.org>
	<1119355494.3293.23.camel@enki.eridu>
	<874qbrg1bl.fsf@student.han.nl>
	<92ba99fdb9609a75ebcff6b6ed96d50b@penguinppc.org>
	<87r7eo42he.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <e0a06f9fcce02d93bc3c794a17fb9491@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Mon, 27 Jun 2005 19:25:43 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7916c6777c0c27ea3e1742c865cf2581f4350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Apple partition map bug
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
X-List-Received-Date: Tue, 28 Jun 2005 00:33:17 -0000

On Jun 27, 2005, at 3:40 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> On Jun 21, 2005, at 10:46 AM, Marco Gerards wrote:
>>>
>>> You can always use the raw disk, in which case it will be detected as
>>> iso9660.  So in this case:
>>>
>>> foo (cd)/
>>> instead of:
>>> foo (cd,0)/
>>
>> I assume you're implying tab-completion here. I just want a command to
>> list all partitions on the CD. It seems there is no such command?
>> Tab-completion feels awkward for this...
>
> No, what I mean is that the CDROM can be accessed directly without
> using partitions.
>
> For listing disks and partitions you can use the ls command, IIRC.

ls lists *all* the devices present. This output overflows the screen 
and there is no scrollback. Hence, this is not useful to me.

-Hollis



