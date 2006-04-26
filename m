Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FYY1v-0003lb-S8
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2006 20:37:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FYY1u-0003lK-4r
	for grub-devel@gnu.org; Tue, 25 Apr 2006 20:37:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FYY1s-0003l7-SN
	for grub-devel@gnu.org; Tue, 25 Apr 2006 20:37:17 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FYY1s-0003l4-Nb
	for grub-devel@gnu.org; Tue, 25 Apr 2006 20:37:16 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FYY4S-0003qK-73
	for grub-devel@gnu.org; Tue, 25 Apr 2006 20:39:56 -0400
Received: from [63.246.184.80] (helo=[192.168.0.102])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1FYY1r-0005NM-NP
	for grub-devel@gnu.org; Tue, 25 Apr 2006 20:37:15 -0400
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87bquvmgrm.fsf@xs4all.nl>
References: <d13b9409752ff8d1ad72db53f77d1266@penguinppc.org>
	<87bquvmgrm.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <e72d2ce1aa9d2226f12fa6cd98b49711@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 25 Apr 2006 19:37:14 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec793dfcee3571ef2c24d6861390efb9ffda350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [patch] rename "grubof" to "grub"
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
X-List-Received-Date: Wed, 26 Apr 2006 00:37:18 -0000

On Apr 21, 2006, at 4:15 AM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> This patch renames "grubof", the executable name for PPC and Sparc, to
>> "grub". I'm still not sure what the naming convention should be for
>> the executable output by grub-mkimage; I'm thinking maybe
>> "grub.ppc". It isn't an image ("grub.img"); it's still an ELF file...
>
> Personally I would prefer something like `_grub' so people see there
> is something special about it and just don't use it like that.  After
> that the output file can just be called grub if people want that.

What about "grubkernel" and "grub"? Or "grub.raw" and "grub"? I'd like 
to try to stay within 8.3 naming for all files, since people will be 
deploying the end result on FAT filesystems.

I was just bit by this issue myself, when I tried to run "grubof" 
without any modules. :) Unfortunately, because the module memory wasn't 
even mapped, when I tried to check the magic number I just ended up 
crashing my crappy Open Firmware. :( Need to come up with a better 
solution for that...

-Hollis



