Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EikJS-0005Xi-U1
	for mharc-grub-devel@gnu.org; Sat, 03 Dec 2005 22:13:19 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EikJR-0005Xc-9X
	for grub-devel@gnu.org; Sat, 03 Dec 2005 22:13:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EikJQ-0005XM-Kf
	for grub-devel@gnu.org; Sat, 03 Dec 2005 22:13:17 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EikJQ-0005XI-FH
	for grub-devel@gnu.org; Sat, 03 Dec 2005 22:13:16 -0500
Received: from [64.233.162.192] (helo=zproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EikJg-0001X8-4f
	for grub-devel@gnu.org; Sat, 03 Dec 2005 22:13:32 -0500
Received: by zproxy.gmail.com with SMTP id v1so688275nzb
	for <grub-devel@gnu.org>; Sat, 03 Dec 2005 19:13:11 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=C6d5SKNgtZwJ8cwTlPlenOmnhGwipTvd3Ljhir536mvEMu/FsI15PjPwg3CYC8PKcxkCkS8j9sgbYU7NjNahPQ/lQzXtgltHzv9HAMDdWy6LajpmgckKW7UuTqYxqH7yafKaZzxTzSCkWMURbXkbYv53VAkMbX6qKMP43eFwWm4=
Received: by 10.36.196.12 with SMTP id t12mr3980647nzf;
	Sat, 03 Dec 2005 19:13:11 -0800 (PST)
Received: from ?192.168.1.101? ( [64.135.199.23])
	by mx.gmail.com with ESMTP id 7sm2763143nzo.2005.12.03.19.13.10;
	Sat, 03 Dec 2005 19:13:10 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <FCFA26D4-C9D6-49BA-A5DA-994C1A2EDAE3@speakeasy.net>
References: <7AD654D7-3FC1-452B-99EA-6B43B67C85FF@speakeasy.net>
	<4d84612795ff256ef07442b799a03518@penguinppc.org>
	<E942266C-B82E-4266-B0DE-1B39801D2C91@speakeasy.net>
	<8764q6pc75.fsf@xs4all.nl>
	<A8DA1B9F-55C1-4D5B-B458-69243B51ED26@speakeasy.net>
	<FB8201AB-C2E7-48AB-AC67-10194650A1CB@gmail.com>
	<FCFA26D4-C9D6-49BA-A5DA-994C1A2EDAE3@speakeasy.net>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <D2518087-60EC-4723-914A-74B3A491049B@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Sat, 3 Dec 2005 21:13:17 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: Broken Build on Mac OS X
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
X-List-Received-Date: Sun, 04 Dec 2005 03:13:17 -0000

Hello,

I should add a 'caveat emptor'. I've never built GRUB2 on OS X  
before, and, although I do not anticipate issues with the method I  
mentioned in my previous email, I am not guaranteeing success either.  
I've built my kernel both on Linux and OS X this way though, and I  
had no issues. My understanding is that you will have to somehow  
convince the GRUB2 build to use your gcc versus the system one.

Have a good day.

On Dec 3, 2005, at 8:49 PM, Andre Smith wrote:

> Thanks Much! I will build that tool chain and rebuild GRUB2.
>
>
> On Dec 3, 2005, at 9:05 PM, Andrei Warkentin wrote:
>
>> Hello,
>>
>> I would suggest building a bootstrap gcc powerpc crosscompiler and  
>> binutils, where the the host is your OS X system and the target is  
>> powerpc-linux. This will allow you to build PowerPC ELF objects,  
>> which you can then boot with OF. It is my understanding that the  
>> GRUB2 PowerPC build pretty much assumes ELF. OpenFirmware is now  
>> capable of running Mach-O executables, but I have never tried that.
>>
>> Here is the configure
>> command I passed to configure GCC4 prior to compiling -
>>
>> ../gcc-4.0.2/configure --target=powerpc-linux
>> --prefix=/Users/andreywarkentin/crossdev/powerpc-linux --disable- 
>> shared --disable-threads
>> --enable-languages=c,c++ --with-newlib
>>
>>
>> On Dec 3, 2005, at 11:30 AM, Andre Smith wrote:
>>
>>> Thank you for that information Marco. I will get on the gcc  
>>> mailing list to see if there is a known process for re-enabling  
>>> nested functions. I swear that really bites, and I wish Apple  
>>> used some sort of flag to disable that feature. If I find out  
>>> something positive, I'll report back to GRUB2 list.
>>>
>>> Andre
>>>
>>>
>>> On Dec 3, 2005, at 8:00 AM, Marco Gerards wrote:
>>>
>>>> Andre Smith <andre-smith@speakeasy.net> writes:
>>>>
>>>>> gcc -Icommands -Igrub2/commands -I. -Iinclude -Igrub2/include - 
>>>>> Wall -
>>>>> W -DGRUB_DATADIR=\"/usr/local/share/grub/powerpc-ieee1275\" -g - 
>>>>> O2 -
>>>>> DGRUB_UTIL=1  -c -o grub_emu-commands_help.o grub2/commands/help.c
>>>>> grub2/commands/help.c: In function 'grub_cmd_help':
>>>>> grub2/commands/help.c:42: error: nested functions are not  
>>>>> supported
>>>>> on MacOSX
>>>>> grub2/commands/help.c:65: error: nested functions are not  
>>>>> supported
>>>>> on MacOSX
>>>>> make: *** [grub_emu-commands_help.o] Error 1
>>>>
>>>> After searching a bit with google, I found this thread:
>>>>
>>>> http://lists.apple.com/archives/Xcode-users/2005/Nov/msg00267.html
>>>>
>>>> It seems that the apple version of gcc (?) had nested functions
>>>> disabled because of the executable stack.  It seems to me that this
>>>> was done by the apple developers and not by the gcc developers.
>>>>
>>>> The reason they did this was because they was to disable executable
>>>> stacks.  And the way they did seems quite awkward to me.   
>>>> Instead of
>>>> disabling it by default they just disabled it completely.  You  
>>>> might
>>>> have to consider building gcc yourself or using an older version.
>>>>
>>>> --
>>>> Marco
>>>>
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



