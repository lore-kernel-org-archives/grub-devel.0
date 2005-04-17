Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DNEWV-00029a-Sy
	for mharc-grub-devel@gnu.org; Sun, 17 Apr 2005 14:29:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DNEWQ-00026u-40
	for grub-devel@gnu.org; Sun, 17 Apr 2005 14:29:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DNEWI-00022R-OK
	for grub-devel@gnu.org; Sun, 17 Apr 2005 14:29:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DNEWI-00020b-BP
	for grub-devel@gnu.org; Sun, 17 Apr 2005 14:29:22 -0400
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DNESI-00080Y-4C
	for grub-devel@gnu.org; Sun, 17 Apr 2005 14:25:14 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DNEQx-0002lC-77
	for grub-devel@gnu.org; Sun, 17 Apr 2005 14:23:51 -0400
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <8764yl8fi6.fsf@student.han.nl>
References: <20050213165452.GA4503@miracle> <874qg5pwju.fsf@student.han.nl>
	<612fe64ec525dea867c45362eb985354@penguinppc.org>
	<87br8hffvf.fsf@student.han.nl>
	<0c5e52fe3d2654cb915852cd96d0d7ca@penguinppc.org>
	<8764yl8fi6.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <9462cb437966802c2fb51c95b8c0a907@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sun, 17 Apr 2005 13:23:48 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792b4699bb369c5f6f716b61b1a079b7cf350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: partition numbering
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
X-List-Received-Date: Sun, 17 Apr 2005 18:29:32 -0000

On Apr 17, 2005, at 12:44 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>>
>> If GRUB counts partition numbers different than Open Firmware, I
>> consider this a bug that must be fixed. 0-based partition numbers are
>> quite confusing enough.
>
> And I do not consider that a bug.  We can not confirm to the way every
> OS/firmware implementation numbers its partitions.  This is *not*
> about 0-basic partition numbers, but about how the same things can be
> handled differently.  We can adapt to the most popular
> implementations.  But I am sure things will fail someday.

I agree we cannot match OS device names and numbering, though it would 
make users' lives much happier if we did. Actually, to brainstorm for a 
minute, what if we could install GRUB with a different device naming 
scheme per OS? Booting different OSs would then be a problem, but what 
about making each scheme easily distinguishable? For example, use 
"(linux:hda3)" or "(bsd:disk1s2)"?

Anyways, GRUB, as a bootloader that uses firmware services, surely must 
match firmware names and numbering. For example, on x86 you identify 
disks as "hd0" and "hd1" because this is how the firmware enumerates 
them.

-Hollis



