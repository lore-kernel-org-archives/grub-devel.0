Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DEqok-0002pZ-3x
	for mharc-grub-devel@gnu.org; Fri, 25 Mar 2005 10:33:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DEqoi-0002ns-8C
	for grub-devel@gnu.org; Fri, 25 Mar 2005 10:33:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DEqog-0002mA-CC
	for grub-devel@gnu.org; Fri, 25 Mar 2005 10:33:42 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DEqki-0000am-Cr
	for grub-devel@gnu.org; Fri, 25 Mar 2005 10:29:36 -0500
Received: from [209.86.89.66] (helo=smtpauth06.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DEqGp-0001zG-QI
	for grub-devel@gnu.org; Fri, 25 Mar 2005 09:58:43 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth06.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DEqGo-0003WA-PU
	for grub-devel@gnu.org; Fri, 25 Mar 2005 09:58:42 -0500
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <87wtrwvi09.fsf@student.han.nl>
References: <20050324030054.GA21271@miracle> <87wtrwvi09.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <760297805a8bd800c27a04d97b275c27@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Fri, 25 Mar 2005 08:58:42 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec797aa347d7026dce4f07d4e2806d52d672350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [patch] PPC build fixes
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
X-List-Received-Date: Fri, 25 Mar 2005 15:33:44 -0000

On Mar 24, 2005, at 3:41 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>> 	(grub_halt_init): New function.
>> 	(grub_halt_fini): Likewise.
>
> Why do you need this?
>
>> 	(grub_reboot_init): New function.
>> 	(grub_reboot_fini): Likewise.
>
> Same here.

Because these commands need to be accessible from grub-emu (that is how 
you quit).

>> 	* include/grub/powerpc/ieee1275/init.h: Remove inaccurate
>> 	comment.
>
> Can you change the comment to something sane?

include/grub/i386/pc/init.h has no comment, and I don't know how to 
describe this anyways:
	void cmain (uint32_t r3, uint32_t r4, uint32_t r5);
	void grub_ofdisk_init (void);
	void grub_console_init (void);

"A tiny bit of miscellaneous stuff"? "Things related to booting"?

>> 	* util/powerpc/ieee1275/misc.c (grub_reboot): New function.
>> 	(grub_halt): Likewise.
>
> Isn't this just a completely new file?

Er, yes, sorry. :)

-Hollis



