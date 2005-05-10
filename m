Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVeYn-0001AO-Km
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 19:54:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVeYj-00017m-3N
	for grub-devel@gnu.org; Tue, 10 May 2005 19:54:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVeYe-00015I-Ma
	for grub-devel@gnu.org; Tue, 10 May 2005 19:54:37 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVeYe-00013p-BR
	for grub-devel@gnu.org; Tue, 10 May 2005 19:54:36 -0400
Received: from [209.86.89.63] (helo=smtpauth03.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVeY9-0007XU-8x
	for grub-devel@gnu.org; Tue, 10 May 2005 19:54:05 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth03.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DVeRr-00060s-91
	for grub-devel@gnu.org; Tue, 10 May 2005 19:47:35 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <87u0lbossi.fsf@student.han.nl>
References: <20050509050526.GA18510@miracle> <87u0lbossi.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <811ed086d5b08215d23e094172632612@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 10 May 2005 18:47:34 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec792917346f747532727f4e99114480a9e2350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [ppc] [patch] set environment from commandline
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
X-List-Received-Date: Tue, 10 May 2005 23:54:44 -0000

On May 10, 2005, at 1:11 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> Also, this patch allows you to boot from the OF commandline, 
>> overriding
>> the defaults. Example:
>>     boot enet:,grubof prefix=foo; debug=bar
>
> This looks like a nice feature to me, especially for development.  I
> wonder what others think of it.

Yeah, I consider it absolutely required, so that when users say "it 
crashed before I could do anything" we can just ask them to boot with 
"debug=all".

>> Comments?
>
> Where is the changelog entry? ;)

I was looking for other comments first. I guess you have no problem 
with it...

2005-05-10  Hollis Blanchard  <hollis@penguinppc.org>

         * boot/powerpc/ieee1275/cmain.c (cmain): Remove code to parse
         /chosen/bootargs.
         * kern/powerpc/ieee1275/init.c (grub_machine_init): Parse
         /chosen/bootargs as "variable=value" pairs.

-Hollis



