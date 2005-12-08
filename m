Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EkUr7-0005uv-JD
	for mharc-grub-devel@gnu.org; Thu, 08 Dec 2005 18:07:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EkUr5-0005uS-MB
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:07:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EkUr4-0005u6-N0
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:07:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EkUr4-0005u2-8k
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:07:14 -0500
Received: from [64.233.184.197] (helo=wproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EkUs9-0003Mc-Qr
	for grub-devel@gnu.org; Thu, 08 Dec 2005 18:08:22 -0500
Received: by wproxy.gmail.com with SMTP id i32so721659wra
	for <grub-devel@gnu.org>; Thu, 08 Dec 2005 15:06:53 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:mime-version:in-reply-to:references:x-gpgmail-state:content-type:message-id:content-transfer-encoding:from:subject:date:to:x-mailer;
	b=uZVjDxlz98UsU1WC6sMvJZb6hGZ8ImBZ74qH4qEUd6vOHDBzL5+kZL6wa85khJxSCzh58RBDsonX8N21Fda7uzbs7lxgDL/dr2ynzkkaDHjI+yb1kTJZEA9CAh1R9iI88i568h3ylxVKnplF89cPyezr5PxHNoWXGEYNsa+hU84=
Received: by 10.64.184.10 with SMTP id h10mr3370665qbf;
	Thu, 08 Dec 2005 15:06:52 -0800 (PST)
Received: from ?192.168.198.55? ( [69.219.51.131])
	by mx.gmail.com with ESMTP id e11sm1647305qbc.2005.12.08.15.06.51;
	Thu, 08 Dec 2005 15:06:52 -0800 (PST)
Mime-Version: 1.0 (Apple Message framework v746.2)
In-Reply-To: <W7860112133186631134079310@webmail2>
References: <W7860112133186631134079310@webmail2>
X-Gpgmail-State: !signed
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
Message-Id: <D74B3464-D173-4217-9ED2-C75F485A09EB@gmail.com>
Content-Transfer-Encoding: 7bit
From: Andrei Warkentin <andrey.warkentin@gmail.com>
Date: Thu, 8 Dec 2005 17:06:43 -0600
To: The development of GRUB 2 <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.746.2)
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Thu, 08 Dec 2005 23:07:15 -0000


On Dec 8, 2005, at 4:01 PM, andre-smith@speakeasy.net wrote:

> The Mac OS X GCC compiler will not build GRUB2, due static linking  
> at address 0x2000; this error can be confirmed during the configure  
> process. If I could build GRUB2 using the Mac OS X GCC, I would be  
> able to build GRUB2 images from Mac OS X.

The OS X ld is not the GNU linker - so sure it can't link at 0x2000,  
it doesn't know what -T means. You would probably use some  
permutation of the -segaddr option. Moreover, OS X uses the Mach-O  
binary format, not ELF...

>
> The binary I attempted the build using the cross compiler tool  
> chain powerpc-elf, would have executed on PowerPC Linux, but I  
> would not build due to the nested function support being disabled  
> in the Apple GCC

I don't think I understand - you can build a bootstrap GCC targetted  
at powerpc-linux, from the sources obtained via official GNU ftp.  
There would not be any restrictions there... This would allow you to  
build powerpc-elf binaries needed by OF.

>
> Since the GRUB2 tools built using a Linux GCC compiler will suffice  
> at the moment, I can see why the team is not overly concerned with  
> this issue. If GRUB2 is going to be portable(Mac OS X), then some  
> changes will be needed to accomplish this goal.

I think it would be an interesting idea to allow the use of different  
toolsets to produce the boot-time files and the system utilities.  
This way, the boot-time stuff can be build as powerpc-elf, while the  
OS X system utilities can be built as Mach-O (well, not 'can' -  
should, there is no other way here).

>
> If stack execution support is disabled in future releases of other  
> operating systems, it will become an issue of nested functions  
> implemented with stack execution, and less of an Apple GCC compiler  
> issue.
>
> I do agree that more arguments will be needed on function calls if  
> nested functions are not going to be used, if the list is willing  
> to accept patches to address this issue.
>
> As far as the GRUB2 tools, binaries executed on the PowerPC  
> platform only need to be pure ELF. I am not sure if creating Mach-O  
> boot binaries will yield any benefits for bringing up a kernel. If  
> GRUB2 is to be used on the Mac OS X operating system, the tools  
> need to be Mach-O based.
>
> Andre
>
>> -----Original Message-----
>> From: Andrei Warkentin [mailto:andrey.warkentin@gmail.com]
>> Sent: Thursday, December 8, 2005 08:10 PM
>> To: 'The development of GRUB 2'
>> Subject: Re: GRUB2 Build on Mac OS X
>>
>> I understand (still had my mind on GRUB 1 :)) - then looks like two
>> GCC installations will be
>> required to construct GRUB2 on OS X - one to generate OS X-hosted
>> GRUB utilities (which will
>> be Mach-O files), and one to generate ELF files  that will be used in
>> the booting process.
>>
>> On Dec 8, 2005, at 2:00 PM, Marco Gerards wrote:
>>
>>> Andrei Warkentin <andrey.warkentin@gmail.com> writes:
>>>
>>> Hi Andrei,
>>>
>>>> There is another issue with GRUB2 on OS X which I am not sure has
>>>> been brought up yet.
>>>> Right now, AFAIK (but I haven't tested it), GRUB2 (the part that  
>>>> runs
>>>> from OpenFrimware) can be built
>>>> with a bootstrap powerpc-elf-targetted GCC hosted on OS X. However,
>>>> the local GRUB2 binary (one that can run
>>>> from OS X and perform installation and some such) needs to be
>>>> compiled with the OS X compiler. Why? OS X doesn't use ELF -
>>>> it uses Mach-O. If you want to be able to build GRUB2 in OS X with
>>>> purely the OS X GCC, then the build procedure must take into  
>>>> account
>>>> the Mach-O
>>>> output format. AFAIK, new OpenFirmware versions (3.x) can boot  
>>>> Mach-O
>>>> binaries but I haven't had a chance to experiment with this yet.
>>>
>>> You mean the utilities like grub-setup, grub-mkimage, grub-emu, etc?
>>> They should be able to run on macos, right?  Of perhaps I am missing
>>> your point.
>>>
>>> If those utilities can be build in a better way so nothing breaks  
>>> and
>>> it will work on macos, I am quite interested in hearing how to solve
>>> that.
>>>
>>> Mach-O binaries for booting is a different subject.  We rely on ELF
>>> files, grub-mkimage even creates ELF files and uses ELF load
>>> segments.  Without it GRUB just won't work, unless grub-mkimage is
>>> changed intensively.  So it seems easier just to use ELFs in any  
>>> case.
>>>
>>> --
>>> Marco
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
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel



