Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DVdMK-0001H8-Es
	for mharc-grub-devel@gnu.org; Tue, 10 May 2005 18:37:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DVdLh-00018N-En
	for grub-devel@gnu.org; Tue, 10 May 2005 18:37:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DVdLc-00014q-I5
	for grub-devel@gnu.org; Tue, 10 May 2005 18:37:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DVdLa-000130-MH
	for grub-devel@gnu.org; Tue, 10 May 2005 18:37:02 -0400
Received: from [209.86.89.63] (helo=smtpauth03.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DVdP0-0003nr-3C
	for grub-devel@gnu.org; Tue, 10 May 2005 18:40:34 -0400
Received: from [63.246.184.80] (helo=[192.168.0.103])
	by smtpauth03.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1DVdIi-0003M4-6C
	for grub-devel@gnu.org; Tue, 10 May 2005 18:34:04 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <873bsvq7ss.fsf@student.han.nl>
References: <20050510013936.GA20230@miracle> <873bsvq7ss.fsf@student.han.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <be21309862846e2079e1aff6a630ff77@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Tue, 10 May 2005 17:34:02 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec7929e107a6d84afebf107e2ef1038f6101350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [ppc] [patch] more cleanups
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
X-List-Received-Date: Tue, 10 May 2005 22:37:10 -0000

On May 10, 2005, at 1:01 PM, Marco Gerards wrote:

> Hollis Blanchard <hollis@penguinppc.org> writes:
>> --- include/grub/powerpc/ieee1275/kernel.h	4 Jan 2005 14:01:45 
>> -0000	1.1
>> +++ include/grub/powerpc/ieee1275/kernel.h	10 May 2005 01:27:36 -0000
>> @@ -21,6 +21,6 @@
>>  #define GRUB_KERNEL_MACHINE_HEADER	1
>>
>>  /* Where grub-mkimage places the core modules in memory.  */
>> -#define GRUB_IEEE1275_MODULE_BASE 0x0300000
>> +#define GRUB_IEEE1275_MODULE_BASE 0x00300000
>
> Huh? Can you explain this?  I would even prefer:
>
> #define GRUB_IEEE1275_MODULE_BASE 0x300000

What is to explain? The address has 7 chars in it when it should have 
8. The leading zeroes make it easier to read.

>> Index: loader/powerpc/ieee1275/linux.c
>
> [...]
>
>> -      initrd_addr = 0xc0000000;
>> +      initrd_addr = 0;
>
> Does loading linux with an initrd still work?

I said it did...

-Hollis



