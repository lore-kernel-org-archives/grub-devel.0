Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IkRCZ-0004BO-Tz
	for mharc-grub-devel@gnu.org; Tue, 23 Oct 2007 17:22:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IkRCY-0004BJ-W9
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:22:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IkRCV-0004Ar-9v
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:22:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IkRCV-0004Ao-6y
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:22:11 -0400
Received: from ik-out-1112.google.com ([66.249.90.183])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andrey.warkentin@gmail.com>) id 1IkRCU-0002w6-NV
	for grub-devel@gnu.org; Tue, 23 Oct 2007 17:22:11 -0400
Received: by ik-out-1112.google.com with SMTP id c29so1058402ika
	for <grub-devel@gnu.org>; Tue, 23 Oct 2007 14:22:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	bh=ZzqQoBVZhxXl2plNurj9Ytbw6l2QH2rrY+Zo/7dw0tk=;
	b=O/SZNZ4HrUOenG0KKhf81KdN9Z1tCPn7VZhwydGzhu4Q5XSS8zkvsHcgMuosy96Ad1dJei3hecAozA+9Te2U7GwLzaff6DhF3YuAV5biHAfWdQGHOTzmQQJ2zXqhOjMgdJLb4W5s6octuxihrzDTGyefq5/k9i9ioekZQM5+Ivk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:mime-version:in-reply-to:references:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=RR9GLPth+uMWC/Vr479l9tvCezUYTFVv0eXeEw5NACRh2m4vq3VR1xwEgupXg/h8VNhuXTUNBOfHz2Q5y9Zj53ydsyZnAQbbIQzdnvUzyuAiYK0j3EJ3uevtCBJ1NGdN2qz3PIxkWbV9Tgt1PLGOtrmx5k1k4m5d+U0Do3+2wxk=
Received: by 10.150.216.8 with SMTP id o8mr1355361ybg.1193174528444;
	Tue, 23 Oct 2007 14:22:08 -0700 (PDT)
Received: from ?192.168.198.110? ( [69.219.51.131])
	by mx.google.com with ESMTPS id e27sm2852709elf.2007.10.23.14.22.07
	(version=TLSv1/SSLv3 cipher=OTHER);
	Tue, 23 Oct 2007 14:22:07 -0700 (PDT)
Mime-Version: 1.0 (Apple Message framework v752.3)
In-Reply-To: <20071023201713.GA29047@thorin>
References: <507931.10540.qm@web28104.mail.ukl.yahoo.com>
	<688281.39758.qm@web28115.mail.ukl.yahoo.com>
	<20071023123149.GA2354@thorin>
	<60954307-5783-43C8-9A67-1203319A2E9C@gmail.com>
	<20071023201713.GA29047@thorin>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <8A5B720B-2FA1-4B9F-8614-0F5F263C5AF5@gmail.com>
Content-Transfer-Encoding: 7bit
From: "Andrei E. Warkentin" <andrey.warkentin@gmail.com>
Date: Tue, 23 Oct 2007 16:21:59 -0500
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.752.3)
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 23 Oct 2007 21:22:15 -0000

> [1] Well, assuming our hypervirus is not dumb, they would just see  
> that
>     your computer lacks a Treacherous Chip or is not using it,  
> which is
>     not very useful.  But of course, this has an easy solution:
>     - Premise: everyone who's not on TC is therefore running an  
> hypervirus
>     - Consequence: let the witch hunt begin!  :-)
>

...but you expect one. And refuse to boot up without one in a state  
you expect.

>> I think the SELinux people might object to that. One of the biggest
>> problems with security in Linux is that the Linux kernel is not and
>> cannot be the core root of trust, as it is by far not the first thing
>> running and is not located on unmodifiable medium.
>
> How can you trust your BIOS if you can't even read its source code,  
> let
> alone verify it was built from it?
>

I agree. Which also, ultimately, why I think legacy BIOS is dead.

>> Man, those write-once read-many system-measurement registers are just
>> one step closer to losing the right to read, right?
>
> It's obvious that with computers being general-purpose machines,  
> they cannot
> take away basic rights.  TC is specificaly designed [1] to take  
> away these
> rights and turn them into concessions.
>
> [1] Yes, really.  If you disagree, please explain why the Owner  
> Override
>     proposal (http://www.linuxjournal.com/article/7055) was rejected.
>

TC is a technology. Like all technology, it has both benign and  
malignant and antisocial usage cases. I use a kitchen knife to dice  
veggies for food, while a psycho might use it to stab a room of  
people. Does this make kitchen knives somehow less desirable within  
society? I don't think so. Same goes for TC.

Implementing third party access is very different from being able to  
perform system measurements in the first place. Given a desire to  
specifically combat antisocial usage scenarios of TC, there is  
nothing stopping someone from NOT HAVING the 3rd party inspection  
interfaces in the first place. Or to turn them off. This doesn't  
affect secure boot or the use of a TPM to ensure system integrity.

>> Or maybe to
>> actually be in control of your system from power-on to shell prompt?
>
> Being in control is not the same as trusting someone else who  
> claims to be.
>
> -- 
> Robert Millan
>
> <GPLv2> I know my rights; I want my phone call!
> <DRM> What use is a phone call, if you are unable to speak?
> (as seen on /.)
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



