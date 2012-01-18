Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RnfG8-0004C0-AC
	for mharc-grub-devel@gnu.org; Wed, 18 Jan 2012 18:49:40 -0500
Received: from eggs.gnu.org ([140.186.70.92]:33674)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RnfG6-0004Bo-1t
	for grub-devel@gnu.org; Wed, 18 Jan 2012 18:49:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RnfG4-0004QU-Hv
	for grub-devel@gnu.org; Wed, 18 Jan 2012 18:49:38 -0500
Received: from rcsinet15.oracle.com ([148.87.113.117]:47307)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RnfG4-0004QD-BO
	for grub-devel@gnu.org; Wed, 18 Jan 2012 18:49:36 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	q0INnYN1004708
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 18 Jan 2012 23:49:35 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	q0INnXba027810
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 18 Jan 2012 23:49:34 GMT
Received: from abhmt103.oracle.com (abhmt103.oracle.com [141.146.116.55])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	q0INnXVO004857
	for <grub-devel@gnu.org>; Wed, 18 Jan 2012 17:49:33 -0600
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 18 Jan 2012 15:49:33 -0800
Date: Wed, 18 Jan 2012 15:47:55 -0800 (PST)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Build failure: Error: attempt to move .org backwards
In-Reply-To: <4F1759AD.1050601@googlemail.com>
Message-ID: <alpine.GSO.2.00.1201181546590.717@oretfbsg>
References: <4F174BFA.3030208@googlemail.com>
	<alpine.GSO.2.00.1201181451370.717@oretfbsg>
	<4F1759AD.1050601@googlemail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090205.4F175A8F.0071,ss=1,re=0.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 18 Jan 2012 23:49:39 -0000

Hi,

  I should also mention that I ifdef'ed out the reed-solomon add redundancy 
stuff in grub-setup (since it was causing me problems I haven't had time to 
identify).  You may want to try that also -- make sure you ifdef out the code 
that sets the redundancy size also, otherwise, you're going to crash.

  --S

Quoting Andreas Born, who wrote the following on Thu, 19 Jan 2012:

> Yes, that's exactly what I tried, but apparently it doesn't work. The lowest 
> working value is 0x800 here.
> So gcc 4.5 seems to be worse than 4.4 and 4.6 better than both.
>
> Andreas
>
> Am 18.01.2012 23:53, schrieb Seth Goldberg:
>> Hi,
>>
>>   Yes, I'm seeing that also.  I guess version 4.5.2 of the compiler just 
>> isn't as efficient as the most-recent GCC.  I edited 
>> include/grub/offsets.h:
>> 
>> And changed:
>> #define GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_PART 0x7e0
>> 
>> To:
>> #define GRUB_KERNEL_I386_PC_NO_REED_SOLOMON_PART 0x7f0
>>
>>  And that was enough.  phcoder posted to this list not-too-long-ago with 
>> that suggestion for another person as well.  He said you can increase it as 
>> long as you don't do it too much and as long as the value is divisible by 
>> 8.
>>
>>  --S
>> 
>> Quoting Andreas Born, who wrote the following on Wed, 18 Jan 2012:
>> 
>>> Hello,
>>> 
>>> having trouble building the latest bzr 3757. This happens with gcc 4.5.2 
>>> on Salix/Slackware 13.37 x86_64 system, but doesn't happen with gcc 4.6.2 
>>> on Arch Linux x86_64.
>>> I also checked recent other reports of such problems, but wasn't able to 
>>> find a solution.
>>> 
>>> Here's some output:
>>> gcc -Os -Wall -W -Wshadow -Wpointer-arith -Wmissing-prototypes -Wundef 
>>> -Wstrict-prototypes -g -falign-jumps=1 -falign-loops=1 -falign-functions=1 
>>> -mno-mmx -mno-sse -mno-sse2 -mno-3dnow -fno-dwarf2-cfi-asm 
>>> -fno-asynchronous-unwind-tables -m32 -fno-stack-protector 
>>> -mno-stack-arg-probe -Werror   -mrtd -mregparm=3       -fno-builtin   -m32 
>>> -Wl,--build-id=none   -nostdlib -Wl,-N,-S -Wl,-N -Wl,-Ttext,0x6000   -o 
>>> lnxboot.image boot/i386/pc/lnxboot_image-lnxboot.o
>>> gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include 
>>> -DGRUB_MACHINE_PCBIOS=1 -DGRUB_MACHINE=I386_PC -DGRUB_TARGET_CPU_I386=1 
>>> -m32 -nostdinc -isystem 
>>> /usr/lib64/gcc/x86_64-slackware-linux/4.5.2/include 
>>> -DGRUB_FILE=\"boot/i386/pc/startup_raw.S\" -I. -I. -I.. -I.. -I../include 
>>> -I../include     -g -m32 -DASM_FILE=1     -MT 
>>> boot/i386/pc/lzma_decompress_image-startup_raw.o -MD -MP -MF 
>>> boot/i386/pc/.deps-core/lzma_decompress_image-startup_raw.Tpo -c -o 
>>> boot/i386/pc/lzma_decompress_image-startup_raw.o `test -f 
>>> 'boot/i386/pc/startup_raw.S' || echo './'`boot/i386/pc/startup_raw.S
>>> reed_solomon.c: Assembler messages:
>>> reed_solomon.c:651: Warning: ignoring changed section attributes for .text
>>> boot/i386/pc/startup_raw.S:119: Error: attempt to move .org backwards
>>> make[3]: *** [boot/i386/pc/lzma_decompress_image-startup_raw.o] Fehler 1
>>> make[3]: Leaving directory 
>>> `/home/shador/projects/checkouts/grub/branches/build/grub-core'
>>> make[2]: *** [all] Fehler 2
>>> make[2]: Leaving directory 
>>> `/home/shador/projects/checkouts/grub/branches/build/grub-core'
>>> make[1]: *** [all-recursive] Fehler 1
>>> make[1]: Leaving directory 
>>> `/home/shador/projects/checkouts/grub/branches/build'
>>> make: *** [all] Fehler 2
>>> 
>>> Regards,
>>> Andreas Born
>>> 
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>> 
>> 
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

