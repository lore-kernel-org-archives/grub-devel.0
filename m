Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mw3EY-0001xT-Bb
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2009 20:21:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mw3EV-0001t3-ID
	for grub-devel@gnu.org; Thu, 08 Oct 2009 20:21:19 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mw3EQ-0001kU-Fh
	for grub-devel@gnu.org; Thu, 08 Oct 2009 20:21:18 -0400
Received: from [199.232.76.173] (port=42858 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mw3EQ-0001kE-AD
	for grub-devel@gnu.org; Thu, 08 Oct 2009 20:21:14 -0400
Received: from mail-ew0-f228.google.com ([209.85.219.228]:61276)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mw3EP-0001Fc-Rz
	for grub-devel@gnu.org; Thu, 08 Oct 2009 20:21:14 -0400
Received: by ewy28 with SMTP id 28so12296810ewy.42
	for <grub-devel@gnu.org>; Thu, 08 Oct 2009 17:21:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=uqpM1M1ymWm6JF4Wn0/fi7Kr0fEBDFM7Sdz3TAiEHc0=;
	b=yAv+9G9E0wQfF37B41z7EOi3if1QINogUapBalhtx7rozHm2fED6Cwb/g6tY0WKCVB
	riIJktnBj61lMWdYlT4bmMRKdROacBK8tzauregpBFkcOQi8R0G5oZAu/KL45ZvMsrTa
	ftUt7SZT6tuhI34BXppeyfg/muQevvqUWNaHs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=HyS086InxpEQsG8MhDsJBh5bA8J2Nx2vl72Fj5WlnHqHguzcQceUVeN+0bFEuZW3Ku
	jidm9GxKnDv0LDZ77osF9ajT3j04ZONc/7A/Dh1x7IPU0iAHtiLuwtQw/+bKVkucNaKz
	gVcSdxMtSw5OgE1cv5m4pFQouhVq0+zm/wh48=
Received: by 10.211.132.33 with SMTP id j33mr9052606ebn.20.1255047672353;
	Thu, 08 Oct 2009 17:21:12 -0700 (PDT)
Received: from debian.bg45.phnet (gprs25.swisscom-mobile.ch [193.247.250.25])
	by mx.google.com with ESMTPS id 7sm1254378eyb.21.2009.10.08.17.21.10
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 08 Oct 2009 17:21:11 -0700 (PDT)
Message-ID: <4ACE81F2.4010409@gmail.com>
Date: Fri, 09 Oct 2009 02:21:06 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <219513.91960.qm@web37103.mail.mud.yahoo.com>	<4ACE7732.8050506@gmail.com>
	<573947.47644.qm@web37107.mail.mud.yahoo.com>
In-Reply-To: <573947.47644.qm@web37107.mail.mud.yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Fri, 09 Oct 2009 00:21:19 -0000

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



