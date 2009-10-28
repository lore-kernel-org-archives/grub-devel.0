Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N35mB-0006CR-8s
	for mharc-grub-devel@gnu.org; Wed, 28 Oct 2009 06:29:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N35m9-0006BP-Tq
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:29:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N35m9-0006Au-9e
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:29:09 -0400
Received: from [199.232.76.173] (port=60340 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N35m9-0006Aj-1y
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:29:09 -0400
Received: from 74-93-104-97-washington.hfc.comcastbusiness.net
	([74.93.104.97]:37939 helo=sunset.davemloft.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <davem@davemloft.net>) id 1N35m7-0000vv-Lc
	for grub-devel@gnu.org; Wed, 28 Oct 2009 06:29:08 -0400
Received: from localhost (localhost [127.0.0.1])
	by sunset.davemloft.net (Postfix) with ESMTP id EA185C8C2A9;
	Wed, 28 Oct 2009 03:29:20 -0700 (PDT)
Date: Wed, 28 Oct 2009 03:29:20 -0700 (PDT)
Message-Id: <20091028.032920.102369671.davem@davemloft.net>
To: grub-devel@gnu.org, fzielcke@z-51.de
From: David Miller <davem@davemloft.net>
In-Reply-To: <1256725498.3273.3.camel@fz.local>
References: <1255337746.3204.23.camel@fz.local>
	<1256725498.3273.3.camel@fz.local>
X-Mailer: Mew version 6.2.51 on Emacs 22.1 / Mule 5.0 (SAKAKI)
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Error: [-] ERROR:
	/var/run/p0f.sock: Connection refused
Cc: 
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Wed, 28 Oct 2009 10:29:10 -0000

From: Felix Zielcke <fzielcke@z-51.de>
Date: Wed, 28 Oct 2009 11:24:58 +0100

> Am Montag, den 12.10.2009, 10:55 +0200 schrieb Felix Zielcke:
>> David are you still there?
>> And also anyone who has access to a powerpc machine (and experience)?
>> 
>> In Debian we the problem that the `__ashldi3' and `__bswapsi2' symbols
>> can't be found in the grub-ieee1275 build on powerpc and also sparc.
> 
> Ok the internal gcc symbols for sparc have been fixed now.
> But now there's another problem on sparc:
> 
>   ok boot
>   Boot device: disk  File and args:                                     
>   GRUB Illegal Instruction
>   ok 

Like I said, I won't be able to look into these kinds of things
for at least a month or so and I doubt anyone else here has the
sparc knowledge necessary to help you diagnose this.

Sorry.


