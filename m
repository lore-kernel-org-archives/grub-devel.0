Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LRrdY-0000Ox-Br
	for mharc-grub-devel@gnu.org; Tue, 27 Jan 2009 12:22:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LRrdX-0000OK-3U
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:22:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LRrdT-0000Mx-Aa
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:22:06 -0500
Received: from [199.232.76.173] (port=44338 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LRrdT-0000Mr-7E
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:22:03 -0500
Received: from mailout11.t-online.de ([194.25.134.85]:44908)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <Christian.Franke@t-online.de>) id 1LRrdS-0007xl-TX
	for grub-devel@gnu.org; Tue, 27 Jan 2009 12:22:03 -0500
Received: from fwd08.aul.t-online.de by mailout11.sul.t-online.de with smtp 
	id 1LRrdR-0002LD-00; Tue, 27 Jan 2009 18:22:01 +0100
Received: from [10.3.2.2]
	(SI96v+ZVrhTAELRUE15rF3doR5AigubNHDhklqRxuYkbdSF5J5z6EPbpyQfmE-BQIY@[217.235.216.98])
	by fwd08.aul.t-online.de
	with esmtp id 1LRrdI-1XG4Qq0; Tue, 27 Jan 2009 18:21:52 +0100
Message-ID: <497F42B0.3060201@t-online.de>
Date: Tue, 27 Jan 2009 18:21:52 +0100
From: Christian Franke <Christian.Franke@t-online.de>
User-Agent: Mozilla/5.0 (Windows; U; Windows NT 5.1; en-US;
	rv:1.8.1.16) Gecko/20080702 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20090125231241.GA27873@thorin> <497E1596.7040802@t-online.de>
	<1233008230.24663.8.camel@localhost>
In-Reply-To: <1233008230.24663.8.camel@localhost>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ID: SI96v+ZVrhTAELRUE15rF3doR5AigubNHDhklqRxuYkbdSF5J5z6EPbpyQfmE-BQIY
X-TOI-MSGID: 05b6fa8b-a37f-4a9f-b2ea-73a24429b4ac
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] remove target_os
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
X-List-Received-Date: Tue, 27 Jan 2009 17:22:07 -0000

Javier Martín wrote:
>> Unfortunately, gcc has no '-fno_os' option to specify the bare CPU as 
>> target.
>>     
>
> Might -ffreestanding be what you are looking for?
>
>   

The option '-ffreestanding' is the same as '-fno-hosted'.

According to gcc (4.3.1) source, '-fno-hosted' clears variable 
'flag_hosted' and sets '-fno-builtin'. The latter is already set within 
GRUB build.

A cleared 'flag_hosted' apparently has only 2 effects:
- disable the special handling of 'main()'.
- #define __STDC_HOSTED__ to 0 instead of 1

There is no effect on the target_os dependent parts of the gcc code 
generation. For example, on i386, __enable_execute_stack() calls are 
generated for target_os netbsd, openbsd and cygwin, but not for linux. 
The emit call is hard-coded in 
gcc/configs/i386/i386.c:x86_initialize_trampoline().

Other workarounds are needed to support building GRUB with code 
generators tailored for various target_os.


>>
>>>  AC_MSG_CHECKING([for command to convert module to ELF format])
>>> -case "${host_os}:${target_os}" in
>>> -  cygwin:cygwin) TARGET_OBJ2ELF='grub-pe2elf' ;;
>>> +case "${host_os}" in
>>> +  cygwin) TARGET_OBJ2ELF='grub-pe2elf' ;;
>>>    *) ;;
>>>  esac
>>>   
>>>       
>> This won't work for a Linux cross compiler hosted on Cygwin. It would 
>> emit ELF format and does not need pe2elf.
>>     
>
> A, say, AMD64 Linux cross compiler hosted on x86 Cygwin would have
> $build=i686-pc-cygwin and $host=amd64-linux-gnu. Thus, no conflict ought
> to arise even with cross compilation enabled.
>
>   

But the opposite won't work: $host=i686-pc-cygwin would enable 
grub-pe2elf, even if this gcc emits ELF for a linux target.

Christian



