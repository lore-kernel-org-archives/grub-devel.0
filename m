Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ElA6i-0000oR-DS
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2005 14:10:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ElA6g-0000nW-DJ
	for grub-devel@gnu.org; Sat, 10 Dec 2005 14:10:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ElA6d-0000lz-QB
	for grub-devel@gnu.org; Sat, 10 Dec 2005 14:10:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ElA6d-0000ln-Jh
	for grub-devel@gnu.org; Sat, 10 Dec 2005 14:10:03 -0500
Received: from [209.86.89.67] (helo=smtpauth07.mail.atl.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ElA83-0002zI-Ek
	for grub-devel@gnu.org; Sat, 10 Dec 2005 14:11:31 -0500
Received: from [63.246.184.80] (helo=[192.168.0.100])
	by smtpauth07.mail.atl.earthlink.net with asmtp (Exim 4.34)
	id 1ElA6D-00057h-ID
	for grub-devel@gnu.org; Sat, 10 Dec 2005 14:09:37 -0500
Mime-Version: 1.0 (Apple Message framework v623)
In-Reply-To: <87pso4nbkm.fsf@xs4all.nl>
References: <c137d3989aac385f8cea48b90f10624f@penguinppc.org>
	<87lkytnih3.fsf@xs4all.nl>
	<0cb01399208c02264ffcc84d96bb80cf@penguinppc.org>
	<87pso4nbkm.fsf@xs4all.nl>
Content-Type: text/plain; charset=US-ASCII; format=flowed
Message-Id: <ec961706c1bdebd0c99d6972e706b7f5@penguinppc.org>
Content-Transfer-Encoding: 7bit
From: Hollis Blanchard <hollis@penguinppc.org>
Date: Sat, 10 Dec 2005 13:09:33 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.623)
X-ELNK-Trace: 77a46389d001b1f223bcf3e39c2f8b5f1aa676d7e74259b7b3291a7d08dfec79c2051c390b78f3018fc02b8898e9c54b350badd9bab72f9c350badd9bab72f9c
X-Originating-IP: 63.246.184.80
Subject: Re: PPC update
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
X-List-Received-Date: Sat, 10 Dec 2005 19:10:07 -0000

On Dec 10, 2005, at 10:47 AM, Marco Gerards wrote:
>
>>> Can you describe your biarch change and how that affects the AMD64
>>> port?  Can I still crosscompile like I was used to?
>>
>> http://cvs.savannah.gnu.org/viewcvs/grub/grub2/configure.ac.diff?
>> tr1=1.17&tr2=1.18&r1=text&r2=text
>
> Heh, that's code and not a description. ;)
>
> I was wondering why it was required, some background, etc.

I was on a ppc64 system with a biarch compiler. In this case, the 
compiler was set to emit ppc32 binaries by default, but -m32 doesn't 
hurt. Other PPC biarch compilers may emit ppc64 binaries by default, in 
which case -m32 is required, same as on an x86-64 system.

-Hollis



