Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EZjE6-0003oY-OW
	for mharc-grub-devel@gnu.org; Wed, 09 Nov 2005 01:14:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EZjE4-0003nw-Qd
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:14:28 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EZjE2-0003ls-OX
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:14:28 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EZjE2-0003ll-Kj
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:14:26 -0500
Received: from [209.86.89.70] (helo=smtpauth10.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EZjE2-0006Iz-C6
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:14:26 -0500
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth10.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1EZjE1-0001K1-2L
	for grub-devel@gnu.org; Wed, 09 Nov 2005 01:14:25 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <877jbjknf5.fsf@student.han.nl>
References: <87u0f0t30k.fsf@student.han.nl> <87zmolxuju.fsf@student.han.nl>
	<87mzkhe7l0.fsf@student.han.nl>
	<cdc238a2072ff2ceb6ae7c921c49d325@penguinppc.org>
	<877jbjknf5.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <0fa242ca59d9b2d8b7fc0fd9d11354b2@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 9 Nov 2005 00:14:24 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79a5e55926c816bdf2db0dc56adc73bec5350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: Scripting support (PATCH)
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
X-List-Received-Date: Wed, 09 Nov 2005 06:14:29 -0000

On Nov 8, 2005, at 12:24 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>
>> On Nov 6, 2005, at 4:26 PM, Marco Gerards wrote:
>>>
>>> Please test if everything still works.  Of course I took great care 
>>> in
>>> testing and implementing, but a lot changed and I am not perfect.
>>> This week I will have some time, so if there are any problems
>>> reported, they should be fixed in no time.
>>
>> Could you add a configure check for yacc? I didn't have it installed
>> on my system, and got a compile error.
>
> That is really weird, I have added such test:
>
> 	* configure.ac: Add `AC_PROG_YACC' test.
>
> When configuring I see:
>
> checking for bison... bison -y
>
> Did you see that test and what did it output?

	checking for bison... no
	checking for byacc... no

And then it happily continued to configure and make, with the eventual 
output:
	yacc -d -p grub_script_yy -b grub_script ../normal/parser.y
	make: yacc: Command not found

It's a little late for me, otherwise I'd have a look at configure.ac 
myself.

-Hollis



