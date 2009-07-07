Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MO4Zk-0000Og-Op
	for mharc-grub-devel@gnu.org; Tue, 07 Jul 2009 02:54:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MO4Zi-0000OE-Jn
	for grub-devel@gnu.org; Tue, 07 Jul 2009 02:54:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MO4Zd-0000Nh-F4
	for grub-devel@gnu.org; Tue, 07 Jul 2009 02:54:45 -0400
Received: from [199.232.76.173] (port=42711 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MO4Zd-0000Ne-1c
	for grub-devel@gnu.org; Tue, 07 Jul 2009 02:54:41 -0400
Received: from mx20.gnu.org ([199.232.41.8]:52226)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1MO4Zc-0005UV-9m
	for grub-devel@gnu.org; Tue, 07 Jul 2009 02:54:40 -0400
Received: from main.gmane.org ([80.91.229.2] helo=ciao.gmane.org)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <gcbgd-grub-devel@m.gmane.org>) id 1MO4Zb-0003Bd-5J
	for grub-devel@gnu.org; Tue, 07 Jul 2009 02:54:39 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1MO4ZV-00025h-Ib
	for grub-devel@gnu.org; Tue, 07 Jul 2009 06:54:33 +0000
Received: from ppp121-45-187-234.lns11.adl2.internode.on.net ([121.45.187.234])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 06:54:33 +0000
Received: from arthur.marsh by ppp121-45-187-234.lns11.adl2.internode.on.net
	with local (Gmexim 0.1 (Debian)) id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Tue, 07 Jul 2009 06:54:33 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Arthur Marsh <arthur.marsh@internode.on.net>
Date: Tue, 07 Jul 2009 16:21:20 +0930
Message-ID: <8s7bi6-vqf.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
References: <4A51AE6A.6060708@impulze.org>	<2m2ai6-i7b.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>	<1246927104.31361.43.camel@mj>	<pujai6-5b9.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>	<1246931931.2549.21.camel@mj>	<iisai6-qn8.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>	<1246940583.2549.57.camel@mj>
	<d70bi6-23r.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: ppp121-45-187-234.lns11.adl2.internode.on.net
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
In-Reply-To: <d70bi6-23r.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Sender: news <news@ger.gmane.org>
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6, seldom 2.4 (older,
	4)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Caseless UUID comparsion in search command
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
X-List-Received-Date: Tue, 07 Jul 2009 06:54:47 -0000

Arthur Marsh wrote, on 07/07/09 14:10:
> Pavel Roskin wrote, on 2009-07-07 13:53:
>> On Tue, 2009-07-07 at 13:08 +0930, Arthur Marsh wrote:
>>> Pavel Roskin wrote, on 07/07/09 11:28:
>>>> On Tue, 2009-07-07 at 10:41 +0930, Arthur Marsh wrote:
>>>>
>>>>> using grub-emu at the moment. I'll try in real grub when I reboot.
>>>> Could you please try booting Linux in grub-emu?  You can interrupt qemu
>>>> before the kernel tries to mount anything.  Or you can remove the
>>>> "linux" line.  What matters is whether the "search" command works.  
>>>> That
>>>> would show if BIOS limitations play any role.
>>> I haven't used grub-emu to boot linux.
>>
>> Sorry, I was thinking about qemu when I wrote this.
>>
>>> In grub-emu I get:
>>>
>>> sh:grub> ls -l
>>> Device hd0: Partition table
>>>          Partition hd0,7: Filesystem type ext2, Last modification 
>>> time 2009-07-07
>>>   03:21:45 Tuesday, UUID 96c96a61-8615-4715-86d0-09cb8c62638c
>>>          Partition hd0,6: Filesystem type fat, UUID 7417-5aff
>>>          Partition hd0,5: Unknown filesystem
>>>          Partition hd0,1: Filesystem type ext2, Last modification 
>>> time 2009-07-07
>>>   03:23:54 Tuesday, UUID bfdeb6d6-0b77-4beb-a63d-bdc3e455b8ea

ok, after applying the "second take" search.c patch, I get:

  sh:grub> ls -l
Device hd0: Partition table
         Partition hd0,7: Filesystem type ext2, Last modification time 
2009-07-07
  06:24:14 Tuesday, UUID 96c96a61-8615-4715-86d0-09cb8c62638c
         Partition hd0,6: Filesystem type fat, UUID 7417-5aff
         Partition hd0,5: Unknown filesystem
         Partition hd0,1: Filesystem type ext2, Last modification time 
2009-07-07
  06:26:23 Tuesday, UUID bfdeb6d6-0b77-4beb-a63d-bdc3e455b8ea


>>>
>>> sh:grub> search -l ""
>>> Segmentation fault
>>
>> This should be fixed in Subversion.  My mistake.  Please test it.  The
>> patch for unifying search won't help solve this problem.

now I get:

sh:grub> search -l ""
  hd0,7 hd0,1
sh:grub>


>>
>>> In real grub:
>>>
>>> ls -l
>>>
>>> hd0: Partition table
>>> Partition hd0,1: Filesystem cannot be accessed
>>> Device hd1: filesysetm cannot be accessed
>>> Device hd2: filesystem cannot be accessed
>>> Device fd0: Filesystem cannot be accessed
>>> error: no such disk

With the second-take patch I get the same result.

With real grub and the first and second-take patch I get:

search -l ""

hd1,5 hd1,3

>>
>> That means that grub_device_open() fails for all of them.  Something is
>> seriously wrong here.  Yet somehow the Linux kernel can be loaded.
> 
> Yes, provided I remove the search line I can boot.
> 
>>
>> One possibility is that some error condition happens when accessing
>> (hd0,1) and cannot be cleared.  Another possibility is a compiler bug.
>> Maybe we need more instances of NESTED_FUNC_ATTR.  What is the compile
>> version you are using to compile GRUB?
>>
> 
> gcc --version
> gcc.real (Debian 4.3.3-13) 4.3.3
> 
> If needed, I could try a different version of gcc:
> 
> /usr/bin/gcc-3.4  /usr/bin/gcc-4.2  /usr/bin/gcc-4.4
> /usr/bin/gcc-4.1  /usr/bin/gcc-4.3
> 
> 
> Regards,
> 
> Arthur.

Arthur.



