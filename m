Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KFcH7-0006za-4p
	for mharc-grub-devel@gnu.org; Sun, 06 Jul 2008 18:00:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KFcH4-0006yy-TI
	for grub-devel@gnu.org; Sun, 06 Jul 2008 18:00:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KFcH4-0006yk-FQ
	for grub-devel@gnu.org; Sun, 06 Jul 2008 18:00:02 -0400
Received: from [199.232.76.173] (port=38607 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KFcH4-0006yh-2f
	for grub-devel@gnu.org; Sun, 06 Jul 2008 18:00:02 -0400
Received: from mta31.charter.net ([216.33.127.82]:44615)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <id@isaac.cedarswampstudios.org>) id 1KFcH3-0007Ly-Th
	for grub-devel@gnu.org; Sun, 06 Jul 2008 18:00:02 -0400
Received: from aarprv04.charter.net ([10.20.200.74]) by mta31.charter.net
	(InterMail vM.7.08.03.00 201-2186-126-20070710) with ESMTP
	id <20080706215958.USMK2641.mta31.charter.net@aarprv04.charter.net>
	for <grub-devel@gnu.org>; Sun, 6 Jul 2008 17:59:58 -0400
Received: from [192.168.0.104] (really [71.10.234.12])
	by aarprv04.charter.net with ESMTP
	id <20080706215958.EFLM3533.aarprv04.charter.net@[192.168.0.104]>
	for <grub-devel@gnu.org>; Sun, 6 Jul 2008 17:59:58 -0400
Message-ID: <4871405B.1040303@isaac.cedarswampstudios.org>
Date: Sun, 06 Jul 2008 17:59:55 -0400
From: Isaac Dupree <id@isaac.cedarswampstudios.org>
User-Agent: Thunderbird 2.0.0.14 (X11/20080505)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <487002C8.3030307@isaac.cedarswampstudios.org>
	<20080706183724.GC22023@thorin>
In-Reply-To: <20080706183724.GC22023@thorin>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Chzlrs: 0
X-detected-kernel: by monty-python.gnu.org: Solaris 10 (1203?)
Subject: Re: "GRUB Loading kernel..." message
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
X-List-Received-Date: Sun, 06 Jul 2008 22:00:03 -0000

Robert Millan wrote:
> On Sat, Jul 05, 2008 at 07:24:56PM -0400, Isaac Dupree wrote:
>> I thought I remembered somewhere a discussion how the message
>> "GRUB Loading kernel"
>> is confusing, because it doesn't say what kernel it's loading, and grub 
>> loads lots of kernels
> 
> I think this is not accurate.  GRUB loads payloads.  It doesn't care if they're
> a standalone OS like invaders.elf or the kernel part of an OS that resides on
> disk/network/whatever.

okay, I'm getting pedantic, but that is very much from GRUB 
point-of-view; GRUB certainly does load payloads, but from non-GRUB 
point-of-view, those payloads are often also OS kernels.  So if you know 
GRUB terminology, GRUB would never say it was loading a kernel when it 
was loading a payload, because it neither knows nor cares whether anyone 
else would call that payload a "kernel".  Rather convincing.  Although, 
it would still be as accurate for a user to say that "GRUB is loading 
linux kernel" as it would be, if I'm blindly eating food, for someone to 
say I'm eating a banana.  But I don't care so much about philosophy, 
just that "GRUB Loading kernel" confuses lots of people and it seems 
we've found a just-as-good wording that doesn't :-)

Anyway, any change of the message vs. GRUB Legacy means that we can tell 
from the message whether it's GRUB1 or GRUB2 :-D

should I send a patch to change the message from "Loading kernel" to 
"Loading"?

-Isaac


