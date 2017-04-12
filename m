Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cyD0j-0004Ii-6P
	for mharc-grub-devel@gnu.org; Wed, 12 Apr 2017 03:48:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48316)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1cyD0g-0004H1-9i
	for grub-devel@gnu.org; Wed, 12 Apr 2017 03:48:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <list@xenhideout.nl>) id 1cyD0b-0008Iq-DX
	for grub-devel@gnu.org; Wed, 12 Apr 2017 03:48:14 -0400
Received: from smtp1.signet.nl ([83.96.147.43]:36006)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <list@xenhideout.nl>) id 1cyD0b-00085n-7K
	for grub-devel@gnu.org; Wed, 12 Apr 2017 03:48:09 -0400
Received: from webmail.dds.nl (app1.dds.nl [81.21.136.61])
	by smtp1.signet.nl (Postfix) with ESMTP id 0A08A8C914
	for <grub-devel@gnu.org>; Wed, 12 Apr 2017 09:47:42 +0200 (CEST)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Wed, 12 Apr 2017 09:47:42 +0200
From: Xen <list@xenhideout.nl>
To: grub-devel@gnu.org
Subject: Re: Grub2, can the following be done
In-Reply-To: <19ced075-c8ea-d5bd-489e-5e57a87bd9d5@gmail.com>
References: <1491947516.31748.4.camel@gmail.com>
	<CAEaD8JNcgJzTt5+5Fcg7aF8tTq8wtVPMXtY11PGpRjj=9RLDsA@mail.gmail.com>
	<19ced075-c8ea-d5bd-489e-5e57a87bd9d5@gmail.com>
Message-ID: <8e9b87a7f963f19271f0992867cf308a@xenhideout.nl>
X-Sender: list@xenhideout.nl
User-Agent: Roundcube Webmail/1.2.4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 83.96.147.43
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 12 Apr 2017 07:48:15 -0000

Andrei Borzenkov schreef op 12-04-2017 5:26:

> For PCBIOS having each distribution install its GRUB in own partition
> and chainloading it is well understood and established practice, but it
> makes it rather hard to auto-detect and incorporate such boot blocks.

You mean autodetecting Grub boot records in partitions is not the 
friendliest thing to do and you would much rather have a process of 
adjusting their actual boot menus or do you mean to generate these 
yourself?

There are two options:
- take existing menus and filter them
- regenerate new ones for the master installation

Did you want to keep chainloading from the master into the individual 
grubs, or do you plan to have separate master grubs that each can also 
give access to the other OSes?

Seeing you speak of 5 different systems I assume the goal is for them to 
be able to operate independently, ie. either EFI or BIOS can select them 
as primary boot device?

So you now want to source a master copy but do you not ideally want to 
source an authoritative boot line for that specific system?

But in sourcing you try to prevent the other 4 systems so to speak to be 
updated...

Ideally then each system has a "self" boot entry that needs to be there?

I mean it's very simple, if you can't autodetect, then you'll need a 
configuration file that does it for you.

So really what you need is a configuration snippet for each system that 
can be included but perhaps ideally not as a grub-mkconfig run but as a 
live thing...?

But that would mean sourcing from 5 different disks so to speak at each 
boot.

Would it not be possible to extract a system's main configuration entry 
(boot entry) and place it in a file in /boot, or /boot/grub,

then, convoluted as it may be, run an automatic chrooted update script 
on the 4 other systems? Each update script either runs grub-mkconfig 
without probing for other systems, or just runs it and source the 
configuration snippets from the other systems 'manually'. This way there 
won't "be" a master grub configuration as each system is responsible for 
sourcing its own boot entries. The boot entries you source from other 
systems only require a configuration as to where to find its /boot 
directory, in essence.

So either you prevent grub-mkconfig from auto-generating by detection, 
or your update script finds and replaces existing entries for the same 
devices. Typically "full generation" is a better solution as you only 
need one generator path, so it would seem the grub-mkconfig invocation 
would need to generate the "self" entry on disk as well as not 
auto-detect as well as be followed by inclusion of "self" snippets from 
the other systems.

This does require updating every system on every change but it means 
chrooting into every other system in turn and running an identical 
update script from each system.

But maybe you already have this lol.

You now want these self entries to be collected in one place and for 
Grub to source this as an inclusion file while recognising any duplicate 
and letting it be superseded by the self configuration already present 
prior to inclusion.

>>> Current-Setup
>>> =============
>>> SYSTEM-A Grub2 >-----+ Points to A,B,C,D,E
>>>                      +-->SYSTEM-B Grub2 Points to B,A,C,D,E
>>>                      +-->SYSTEM-C Grub2 Points to C,A,B,D,E
>>>                      +-->SYSTEM-D Grub2 Points to D,A,B,C,E
>>>                      +-->SYSTEM-E Grub2 Points to E,A,B,C,D
>>> 
>>> Problem
>>> =======
>>> any update to A,B.C.D.E needs a recreation of grub.cfg for each (all)
>>> the others
>>> 
>>> 
>>> Is it possible to do the following?
>>> 
>>> SYSTEM-A Grub2 >-----+A,[MASTER=Grub2]
>>>                      +-->SYSTEM-B Grub2 Points to B,[MASTER=Grub2]
>>>                      +-->SYSTEM-C Grub2 Points to C,[MASTER=Grub2]
>>>                      +-->SYSTEM-D Grub2 Points to D,[MASTER=Grub2]
>>>                      +-->SYSTEM-E Grub2 Points to E,[MASTER=Grub2]
>>> 
>>> [Master-Grub2]
>>>      Copy of all Grub.cfgs, neatly organized?
>>> 
>>> Any update of any system must also update MASTER-GRUB2

Personally I always feel "distributed" equal-importance solutions are 
better, in the sense of letting each system take care of itself.

If each system is going to update master-grub2 config you better ensure 
they all do the same thing.

Anyway, good luck.

