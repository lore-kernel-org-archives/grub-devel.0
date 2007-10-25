Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ikyqz-0007Ea-Se
	for mharc-grub-devel@gnu.org; Thu, 25 Oct 2007 05:18:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ikyqx-0007D4-Vh
	for grub-devel@gnu.org; Thu, 25 Oct 2007 05:18:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ikyqv-0007Aq-Vi
	for grub-devel@gnu.org; Thu, 25 Oct 2007 05:18:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ikyqv-0007Ab-NJ
	for grub-devel@gnu.org; Thu, 25 Oct 2007 05:18:09 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ikyqv-0005vk-CG
	for grub-devel@gnu.org; Thu, 25 Oct 2007 05:18:09 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Ikyqs-0004XN-JH
	for grub-devel@gnu.org; Thu, 25 Oct 2007 11:18:07 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ikyql-0004Qc-H6
	for grub-devel@gnu.org; Thu, 25 Oct 2007 11:17:59 +0200
Date: Thu, 25 Oct 2007 11:17:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071025091759.GA16090@thorin>
References: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
	<688281.39758.qm@web28115.mail.ukl.yahoo.com>
	<20071023123149.GA2354@thorin>
	<60954307-5783-43C8-9A67-1203319A2E9C@gmail.com>
	<20071023201713.GA29047@thorin>
	<8A5B720B-2FA1-4B9F-8614-0F5F263C5AF5@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8A5B720B-2FA1-4B9F-8614-0F5F263C5AF5@gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: help installing grub-ima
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
X-List-Received-Date: Thu, 25 Oct 2007 09:18:12 -0000

On Tue, Oct 23, 2007 at 04:21:59PM -0500, Andrei E. Warkentin wrote:
> >>I think the SELinux people might object to that. One of the biggest
> >>problems with security in Linux is that the Linux kernel is not and
> >>cannot be the core root of trust, as it is by far not the first thing
> >>running and is not located on unmodifiable medium.
> >
> >How can you trust your BIOS if you can't even read its source code,  
> >let
> >alone verify it was built from it?
> >
> 
> I agree. Which also, ultimately, why I think legacy BIOS is dead.

It has nothing to do with legacy; you're in the same situation with EFI.  And
even with LinuxBIOS.  A third party signs binaries and tells you they're
safe; that's all you have.

> TC is a technology. Like all technology, it has both benign and  
> malignant and antisocial usage cases.

I can make arguments like these too:  "A cluster bomb is a technology. Like
all technology, it has both benign and malignant and antisocial usage
cases."

Although every time I heard of someone using cluster bombs it involved mass
murder of civilians.  Why?  Well, to quote Bernard Baruch:

  "If all you have is a hammer, everything looks like a nail."

TC *could* have been designed to serve only benign (but useless) purposes
rather than mallicious ones.  This would be the case if they included the
so-caled owner override mechanism, but this mechanism was rejected.
Without this mechanism, remote attestation works automatically due to
network effects.  Which is fine when you actually want someone else to spy
on you, but is not that nice when you don't.

> I use a kitchen knife to dice  
> veggies for food, while a psycho might use it to stab a room of  
> people. Does this make kitchen knives somehow less desirable within  
> society? I don't think so. Same goes for TC.

So far noone has found a practical way to design knives in a way they can
only be used to cut beef or pork but not to cut someone else's throat.  If
this was possible, I'm sure it'd have been done.  Your argument does not
apply to TC, where the way to do that has already been found and proposed
(and rejected).

Besides, given that the benign uses are mostly useless, one can only
speculate on why they are being advertised at all.  Surely this marketing
approach has to serve a purpose.

> Implementing third party access is very different from being able to  
> perform system measurements in the first place. Given a desire to  
> specifically combat antisocial usage scenarios of TC, there is  
> nothing stopping someone from NOT HAVING the 3rd party inspection  
> interfaces in the first place. Or to turn them off. This doesn't  
> affect secure boot or the use of a TPM to ensure system integrity.

Ok, I want to turn them off.  So when someone wants to perform 3rd party
inspection on me, my TC chip will allow me to lie to them and make them
believe I'm running Microsoft Internet Explorer.  How can I do that?

The chip won't let me.  And it turns out it has physical self-destruction
mechanisms in case I attempt to tamper it.  Anything else I can try?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


