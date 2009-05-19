Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M6Vgi-0004xW-QV
	for mharc-grub-devel@gnu.org; Tue, 19 May 2009 16:13:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M6Vgf-0004vA-Pn
	for grub-devel@gnu.org; Tue, 19 May 2009 16:13:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M6Vgb-0004t5-S3
	for grub-devel@gnu.org; Tue, 19 May 2009 16:13:21 -0400
Received: from [199.232.76.173] (port=57995 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M6Vgb-0004sw-G2
	for grub-devel@gnu.org; Tue, 19 May 2009 16:13:17 -0400
Received: from c60.cesmail.net ([216.154.195.49]:42540)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1M6VgZ-0002K5-6F
	for grub-devel@gnu.org; Tue, 19 May 2009 16:13:15 -0400
Received: from unknown (HELO epsilon2) ([192.168.1.60])
	by c60.cesmail.net with ESMTP; 19 May 2009 16:13:13 -0400
Received: from 68.32.204.196 ([68.32.204.196]) by webmail.spamcop.net
	(Horde MIME library) with HTTP; Tue, 19 May 2009 16:13:12 -0400
Message-ID: <20090519161312.8jkuacgmooo0g4kk-cebfxv@webmail.spamcop.net>
Date: Tue, 19 May 2009 16:13:12 -0400
From: Pavel Roskin <proski@gnu.org>
To: grub-devel@gnu.org
References: <20090517053338.32177.43678.stgit@ct.roinet.com>
	<d7ead6de0905170313n52cc457cr47897be47db68b19@mail.gmail.com>
	<4A11CF7C.8090303@t-online.de>
In-Reply-To: <4A11CF7C.8090303@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain;
	charset=ISO-8859-1;
	DelSp="Yes";
	format="flowed"
Content-Disposition: inline
Content-Transfer-Encoding: 7bit
User-Agent: Internet Messaging Program (IMP) H3 (4.1.4)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Use common linker script for all i386-pc systems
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
X-List-Received-Date: Tue, 19 May 2009 20:13:22 -0000

Quoting Christian Franke <Christian.Franke@t-online.de>:

> Good idea. Patch works on Cygwin. Does it work on Linux, FreeBSD, ... ?

It works on Linux.  I assume it should work on every OS that has GNU ld.

> The variable TARGET_IMG_LDFLAGS_AC can also be removed, see attached patch.

I think we can do a big cleanup.  The start address could be specified  
in the linker script.  Some tests will become unnecessary.  We should  
be able to move a lot of code from the configure script into the  
makefiles.

>>> +/* Linker script to create grub .img files on Cygwin.  */
>>>
>> This comment is out of sync

I know.

>>> VARIABLE(grub_end_addr)
>>> -       .long   END_SYMBOL
>>> +       .long   __bss_end__
>>>
>> This variable isn't used at all. In my Apple's CC patch I just remove it

OK, let's remove it.

> 'grub_start_addr' and '.globl start, _start' are also not used.

Patches are welcome.

-- 
Regards,
Pavel Roskin


