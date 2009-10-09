Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mw3vY-0000dB-Rz
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2009 21:05:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mw3vX-0000ay-9E
	for grub-devel@gnu.org; Thu, 08 Oct 2009 21:05:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mw3vS-0000Z5-T7
	for grub-devel@gnu.org; Thu, 08 Oct 2009 21:05:46 -0400
Received: from [199.232.76.173] (port=46565 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mw3vS-0000Z2-NM
	for grub-devel@gnu.org; Thu, 08 Oct 2009 21:05:42 -0400
Received: from web37103.mail.mud.yahoo.com ([209.191.85.105]:26253)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <love4boobies@yahoo.com>) id 1Mw3vS-0006uc-3A
	for grub-devel@gnu.org; Thu, 08 Oct 2009 21:05:42 -0400
Received: (qmail 42763 invoked by uid 60001); 9 Oct 2009 01:05:41 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1255050341; bh=CIcvcJkRDZuskMJPWhIM+7/PS3tR4LCP4aDY8UL8tqs=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=vskZr5DELnmJAOZGg6ltITaxGDi40os6kQ8Q25WtRywz7eYiu4v9RGaOE1aZeerldnzI8u0V/iPDWRGVZWrGDgGATAR0xZMrBMK2LRKxg3LKw+iv+mCckZuqfqpnqE9Kb/PLGkOnWIqLWO7j6HjhWh2DMQSI+TIaTMoRqJdPViA=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=MCstxtBu41QLq7+PxKgsIV+RwO2zwz5wEgm7OkXd8fc1c5yYlzeWsCIQMnxcMZiqrLwBfopmde752tP5kwcTDrJ0L4qOPLZY+mCj0Q2CWFLh09eWjsVl3iNAUZCoh8shGNxyAMz+XWqydysrmYQXniVwLeyaZeThLcui0ksWe9w=;
Message-ID: <210463.42371.qm@web37103.mail.mud.yahoo.com>
X-YMail-OSG: gMK5DbcVM1kE12VbTI.j475K0lsZ8bpK0ubxOxXXnsb5xb4_V2Qq58E0tpxtPOMpvTBoOuaBMw0iEdk4MAQ77C3Md4K4NM0O7Z6DR4BF97_zGhnnio7UcZ99mhOpVjmo8fcfmJARy9H86uYH5z7VeUj3_AV3..3G40TnvqG27nVUYloVhnuMxqba7UzrFpJJkP9f.XlP9k.j.pwTZV18XPxNPcnO9XMS31gmMkk5UIdJg2OHgE3PLU3MMR5Nt3H6_j8FKK8YMenE0Gd2VDPgtjWZuIjP4QNP00YKE0sWt3EmQtj1YJs2L2xrKu.9PVOeNwcWdijeuDs7oXJnoo6UpWq5LsmqRvl9HA--
Received: from [89.120.221.106] by web37103.mail.mud.yahoo.com via HTTP;
	Fri, 09 Oct 2009 01:05:41 GMT
X-Mailer: YahooMailRC/182.10 YahooMailWebService/0.7.347.2
References: <219513.91960.qm@web37103.mail.mud.yahoo.com>
	<4ACE7732.8050506@gmail.com>
	<573947.47644.qm@web37107.mail.mud.yahoo.com>
	<4ACE81F2.4010409@gmail.com>
Date: Fri, 9 Oct 2009 01:05:41 +0000 (GMT)
From: Bogdan <love4boobies@yahoo.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4ACE81F2.4010409@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: Re: Fw: 16-bit bootloader support?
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
X-List-Received-Date: Fri, 09 Oct 2009 01:05:48 -0000

I will need to look into any problems related with 16-bit code. ELF itself is not a problem - for instance binutils can work with 16-bit ELFs even if the standard doesn't actually define them. The Multiboot specification also lets people use other formats (e.g., a.out or plain binaries) so that souldn't be much of an issue anyway. If I run into any major problems that might create any maintainability issues in the future I will be sure to let you guys know before I commit any patches. However if I find an elegant solution I will come back to you soon.

Cheers,
Bogdan


----- Original Message ----
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Sent: Fri, October 9, 2009 3:21:06 AM
Subject: Re: Fw: 16-bit bootloader support?

Bogdan wrote:
> The difference is basically that you have no paging, the linear address is the same as the physical address, no virtual 8086 mode, no way of going back to real mode, the segment address inside the descriptor table is 24 bits wide and the limit is 16 bits wide.
>
> In response to Seth - there are still business and apparently research machines out there that still use the 80286. It's arguable whether one would actually need to be able to boot several OSes on such machines 
For multi-OS on pre-386 use mbrldr (mbrldr.sf.net)
> but I am an example of someone who is personally interested in this. If I write support for this can it be merged into GRUB 
Rule of a thumb is "if you do it in a way it doesn't create a
maintenance burden then it can be merged". Due to limited usefullness
the amount of maintenance burden I'm ok to tolerate is small. I would
define 286 as a separate architecture with perhaps some BIOS-related and
realmode code reusage. This way it minimises the amount of it getting in
the way
Due to 16-bit pointers it's still likely to get in the way of a lot of
code. Also even before you start you have to ensure grub2 can work with
less than 1 MiB of memory.
In whole I would say that maintaining 16-bit compatible code is a burden
and probably not worth if only PC 286 is considered. Additionally
without being able to load any kernel natively grub's usefulness
decreases. Many other modules become useless too because newer standards
aren't supported on 286 hardware. In whole I feel like multi-OS on 286
and 8086 niche is well filled by mbrldr.
(but I'm not maintainer)

> (and the spec)?
>
>  
multiboot spec is meant for 32-bit mode and relies on e.g. ELF standard.
It's also not meant for any other arcitecture than i386. multiboot2 may
be more appropriate because it's done with portability in mind.
The issue is different however if we take into account that some embeded
systems are 16-bit and some are even 8086 or 80286. Then we also have
some free kernels we may want to support like uClinux. In this case
maintenance issues are somewhat offset by greater usefullness.
Do we want grub2 to go in embedded systems?
Do we want grub2 to go in 16-bit embedded systems?
Do we want grub2 to go in 8-bit and less embedded systems?
> Cheers,
> Bogdan
>
>
> Bogdan wrote:
>  
>> I'm sorry for the top-down mail but Yahoo! Mail is gay. No, I don't mean virtual 8086 mode, I mean the 16-bit protected mode - which is 16-bit and not 32-bit. Protected mode was introduced on the Intel 80286 which was still a 16-bit CPU. Protected mode was later extended for 32-bit allowing of course for backward compatibility. Windows 3.1 is a good example of an OS capable of handling 16-bit pmode.
>>
>>  
>>    
> What is the difference between 16-bit and 32-bit protected mode? Is
> 16-bit protected mode like 32-bit protected mode, not paged mode but
> with upper 16-bits ignored?
> What are the benefits of supporting it?
>  
>> It's not legacy code I'm talking about.
>>
>> Cheers,
>> Bogdan
>>
>>
>> Bogdan wrote:
>>  
>>    
>>> Most probably the developers of GRUB will say that this is useless but
>>> did anyone think of adding 16-bit protected mode support to the
>>> Multiboot specification and to GRUB?
>>>    
>>>      
>> Which mode do you mean?
>> protected mode=32-bit mode
>> You may mean vm8086 mode but it's meant only for compatibility purposes.
>> As such it's an OS responsibility to set it up when executing legacy code
>>  
>>    
>>> Cheers,
>>> Bogdan
>>>
>>>    
>>>      
>>      
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>  
>>    
>
>
>  


-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel



      


