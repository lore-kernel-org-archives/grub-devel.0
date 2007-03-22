Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HUAyL-0006k8-Jp
	for mharc-grub-devel@gnu.org; Wed, 21 Mar 2007 20:16:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HUAyJ-0006jm-R2
	for grub-devel@gnu.org; Wed, 21 Mar 2007 20:16:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HUAyI-0006ja-4k
	for grub-devel@gnu.org; Wed, 21 Mar 2007 20:16:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HUAyI-0006jX-21
	for grub-devel@gnu.org; Wed, 21 Mar 2007 19:16:02 -0500
Received: from [208.2.156.141] (helo=mailhub.znyx.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <dan.weaver@znyx.com>) id 1HUAwY-00046x-1N
	for grub-devel@gnu.org; Wed, 21 Mar 2007 20:14:14 -0400
Received: from fre_eng_dan.znyx.com (znx208-2-156-125.znyx.com [208.2.156.125])
	by mailhub.znyx.com (8.12.9/8.12.8) with ESMTP id l2M0Dx2r060466;
	Wed, 21 Mar 2007 17:13:59 -0700 (PDT)
	(envelope-from dan.weaver@znyx.com)
Message-Id: <5.2.1.1.2.20070321170919.0267acb8@maildrop.znyx.com>
X-Sender: dan.weaver@znyx.com@maildrop.znyx.com
X-Mailer: QUALCOMM Windows Eudora Version 5.2.1
Date: Wed, 21 Mar 2007 17:11:37 -0700
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Dan Weaver <dan.weaver@znyx.com>
Cc: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <1218.88.146.1.38.1174240375.squirrel@drak.ucw.cz>
References: <1174238837.26780.13.camel@diesel>
	<5.2.1.1.2.20070307094407.02701008@znyx.com>
	<1173927344.4611.11.camel@diesel>
	<39011.195.113.21.148.1173959343.squirrel@drak.ucw.cz>
	<1174238837.26780.13.camel@diesel>
Mime-Version: 1.0
Content-Type: text/plain; charset="us-ascii"; format=flowed
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: Native Endianess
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
X-List-Received-Date: Thu, 22 Mar 2007 00:16:04 -0000


Context:
The new Multiboot specification uses the term Native Endianess to imply 
that big endian processors can load big endian objects and little endian 
processors can load little endian objects.

Ambiguity:
The Power PC is considered a Big Endian machine but can be booted in little 
endian mode.  The term Native is vague.

Objective:
Define a tern or definition that clearly states the ability of the boot loader.

Discussion:
Not all processors do Little Endian the same way.  Some processors scramble 
32-bit fetches and some scramble the 8-bit fetches.  On RISC machines it is 
common to scramble the 8-bit fetches which would allow a machine to flip 
endianness without messing up the instruction set.  Neat trick.

According to the definition of the GRUB header I was reading all the values 
are 32-bit.  (Magic number, text size, bss size, start etc.)  If GRUB is 
used in a 64-bit machine it will be restricted to the first 4 gig.

If you really need a definition for correct value send me a private email 
and I will give you one.  Mail to: .nadvaewz@re.xyn moc after doing byte swap.


Alternate Definition:
The Endianess of the object must match the current endianess mode of the 
processor.  Byte swapped objects are not supported.




