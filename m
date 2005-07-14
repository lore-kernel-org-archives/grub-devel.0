Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dsrzl-0001cI-Mj
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 20:54:33 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dsrzg-0001Xa-U1
	for grub-devel@gnu.org; Wed, 13 Jul 2005 20:54:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dsrzb-0001SE-E5
	for grub-devel@gnu.org; Wed, 13 Jul 2005 20:54:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dsrza-0001PA-Gq
	for grub-devel@gnu.org; Wed, 13 Jul 2005 20:54:22 -0400
Received: from [209.86.89.68] (helo=smtpauth08.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dsrwy-00085A-O1
	for grub-devel@gnu.org; Wed, 13 Jul 2005 20:51:40 -0400
Received: from [63.246.184.80] (helo=[192.168.0.101])
	by smtpauth08.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1Dsrp2-0007hE-0S
	for grub-devel@gnu.org; Wed, 13 Jul 2005 20:43:28 -0400
Mime-Version: 1.0 (Apple Message framework v622)
In-Reply-To: <42D59268.4090005@yahoo.fr>
References: <42D4129A.6010802@yahoo.fr>
	<42D4D714.5090405@yahoo.fr>	<878y0aad8u.fsf@student.han.nl>
	<42D58159.7010302@yahoo.fr> <87ackq8jht.fsf@student.han.nl>
	<42D59268.4090005@yahoo.fr>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <23f63ec505913b950c9734eee2477a7b@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Wed, 13 Jul 2005 19:43:30 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.622)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec797c1aedac0ec27e63f2f6313f6a1dccf3350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: [PATCH] sparc64 (common & specific files)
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
X-List-Received-Date: Thu, 14 Jul 2005 00:54:30 -0000

On Jul 13, 2005, at 5:15 PM, Vincent Pelletier wrote:
>
> Marco Gerards wrote:
>> For which reason?
>>
>> But if it should be more precise, it should be a grub_uint64_t.
>
> If the architecture give us a 32 bit number, we won't invent the
> remaining 32 bits...

We don't invent them; they are 0.

-Hollis



