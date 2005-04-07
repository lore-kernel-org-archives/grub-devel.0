Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJKBd-0007be-28
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2005 19:43:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJKBV-0007Yp-E4
	for grub-devel@gnu.org; Wed, 06 Apr 2005 19:43:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJKBT-0007SH-8O
	for grub-devel@gnu.org; Wed, 06 Apr 2005 19:43:43 -0400
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJKUU-0002ab-7w
	for grub-devel@gnu.org; Wed, 06 Apr 2005 20:03:22 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DJKTy-0003fm-8w
	for grub-devel@gnu.org; Wed, 06 Apr 2005 20:02:50 -0400
Mime-Version: 1.0 (Apple Message framework v619.2)
In-Reply-To: <1112802181.42540385e191c@imp1-q.free.fr>
References: <78d5a6962754dbc4b0f64fb15ffd7b79@penguinppc.org>
	<200504050741.17929.okuji@enbug.org>
	<586cd7c33d0accab0a0305828b8a41fb@penguinppc.org>
	<87oectxjd3.fsf@student.han.nl>
	<91c22e6070f38158827c1d28b16e13d9@penguinppc.org>
	<87u0mkbek0.fsf@student.han.nl>
	<baf8e15921c5a4ffcb07c911907cfe1a@penguinppc.org>
	<1112802181.42540385e191c@imp1-q.free.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <09d5e0fe0d7b9a8fff11646ce127b650@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 6 Apr 2005 19:02:50 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.619.2)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec798a0de497d347b9ce0220f69f73afd242350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: partition layouts - "root"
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
X-List-Received-Date: Wed, 06 Apr 2005 23:43:51 -0000

On Apr 6, 2005, at 10:43 AM, Antoine Terrienne wrote:

> Selon Hollis Blanchard <hollis@penguinppc.org>:
>>
>> Okuji? Hmm, what about "device"?
>> 	title foo
>> 		set device=bar
>> 		multiboot /kernel root=baz
>>
>> I would like to avoid this:
>> 	title foo
>> 		set root=bar
>> 		multiboot /kernel root=baz
>> ... because here we are specifying two unrelated "root" variables.
>
> The first root variable is a Grub variable but se second is a Linux 
> kernel
> argument. I think changing the Grub notation just beacause it can 
> confuse with
> the kernel argument is not that good. Linux uses "root" but we cannot 
> garanteed
> that a another system (*BSD, L4, Mac OS, AmigaOS, etc...) will not use 
> "device".

Agreed. However, we know right now that several OSs do this, and that 
by far covers the greatest number of GRUB users.

> So whaterver the name we use for the Grub variables/function we cannot 
> be sure
> it will not be used by the system we boot.
> I think keeping "root" is a good choice as the user is supposed to 
> know the
> arguments of the kernel he wants to boot and how to invoque it.

It's clear to you and I, but seeing "root=foo" "root=bar" is obviously 
not very friendly and in general should be avoided.

-Hollis


