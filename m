Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VpxjG-0002CA-Im
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 05:06:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50325)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1Vpxj7-0002Bm-V3
	for grub-devel@gnu.org; Mon, 09 Dec 2013 05:06:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1Vpxj1-0005qd-HI
	for grub-devel@gnu.org; Mon, 09 Dec 2013 05:06:09 -0500
Received: from mail-bk0-f46.google.com ([209.85.214.46]:64406)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1Vpxj1-0005qV-3Y
	for grub-devel@gnu.org; Mon, 09 Dec 2013 05:06:03 -0500
Received: by mail-bk0-f46.google.com with SMTP id u15so1279496bkz.33
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 02:06:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type;
	bh=jGC05KgXeW55awUS2VMMvxCbvEdSM3IsUXqiWSPEW+M=;
	b=kGtSXzieXjrtGBzEfb6sxxYvlf4+fYPU5boXeCcUVOTQjuXmdbxVtUkE51UqKXWQLC
	xhxS9EMrS/M2zY4FUFgZCYVi275jMcluwHu8CvRdORrRB/FO6FYRSQEab2S30xqvtJcd
	veFChXJDsvva+J5zTbUsTxA0qD67ISkTYmHS6+vUZi7x7uHBH6hzKdYsA99bJKDjHaQX
	W0n3EL9pgC5+uheZc/3KHiFQ/DJnTdJtnJtcE6pFaGQGF5SVu1jeyRpJXIvPdheuerik
	Qb7BDaSci0/khizgpGMvrH5TotS7GVq+0aQVPl0Pxd8B/ff26s6Emy61TX5rIXaiY8bC
	ZTzg==
X-Gm-Message-State: ALoCoQmmLHk5rmfPRWpZDS57I1X+3NTzS2NTIUMjGJFvjE6S1ndyspfGi/q4EswKQRXGn6uQ1Y9a
X-Received: by 10.205.96.197 with SMTP id ch5mr313522bkc.144.1386583560928;
	Mon, 09 Dec 2013 02:06:00 -0800 (PST)
Received: from [192.168.1.23] (ip-73-126.sn2.eutelia.it. [83.211.73.126])
	by mx.google.com with ESMTPSA id l5sm8147774bko.7.2013.12.09.02.05.58
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 09 Dec 2013 02:05:59 -0800 (PST)
Message-ID: <52A5961A.2010608@m2r.biz>
Date: Mon, 09 Dec 2013 11:06:18 +0100
From: Fabio Fantoni <fabio.fantoni@m2r.biz>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz> <52987A43.9070806@m2r.biz>
	<52987D7F.3050006@gmail.com> <52988F86.6050008@m2r.biz>
	<529DB2F1.4080509@m2r.biz> <529DB363.7080003@gmail.com>
	<529DBED9.80105@m2r.biz> <529DC07E.8000201@gmail.com>
	<529DE3FD.90002@m2r.biz> <529DF9D5.2060301@gmail.com>
	<529E03FB.90603@m2r.biz> <52A1B0CB.3000705@m2r.biz>
	<52A1B5E8.5090709@gmail.com> <52A1E2CD.9030002@m2r.biz>
	<52A1E56E.3070105@gmail.com> <52A1EBAB.5090006@m2r.biz>
	<52A2F341.9010606@gmail.com>
In-Reply-To: <52A2F341.9010606@gmail.com>
Content-Type: multipart/mixed; boundary="------------060804090401090207040608"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.46
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Mon, 09 Dec 2013 10:06:16 -0000

This is a multi-part message in MIME format.
--------------060804090401090207040608
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Il 07/12/2013 11:06, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
> On 06.12.2013 16:22, Fabio Fantoni wrote:
>> Il 06/12/2013 15:55, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
>>> On 06.12.2013 15:44, Fabio Fantoni wrote:
>>>> Il 06/12/2013 12:32, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
>>>>> On 06.12.2013 12:11, Fabio Fantoni wrote:
>>>>>> Il 03/12/2013 17:16, Fabio Fantoni ha scritto:
>>>>>>> Il 03/12/2013 16:33, Vladimir 'φ-coder/phcoder' Serbinenko ha
>>>>>>> scritto:
>>>>>>>> On 03.12.2013 15:00, Fabio Fantoni wrote:
>>>>>>>>> Il 03/12/2013 12:29, Vladimir 'φ-coder/phcoder' Serbinenko ha
>>>>>>>>> scritto:
>>>>>>>>>> On 03.12.2013 12:22, Fabio Fantoni wrote:
>>>>>>>>>>> Il 03/12/2013 11:33, Vladimir 'φ-coder/phcoder' Serbinenko ha
>>>>>>>>>>> scritto:
>>>>>>>>>>>> On 03.12.2013 11:31, Fabio Fantoni wrote:
>>>>>>>>>>>>> If you need more tests/informations tell me and I'll post them.
>>>>>>>>>>>> I've already asked you for exact kernel that I can download (and
>>>>>>>>>>>> SHA512
>>>>>>>>>>>> to check it's the same one) and got only vague response
>>>>>>>>>>>>
>>>>>>>>>>> Thanks for reply.
>>>>>>>>>>> The actual kernel used is from this package:
>>>>>>>>>>> http://packages.debian.org/sid/linux-image-3.11-2-amd64
>>>>>>>>>>>
>>>>>>>>>>> I already checked kernel's files integrity with md5 (using the
>>>>>>>>>>> debian
>>>>>>>>>>> package's md5sums file and is correct).
>>>>>>>>>>> Same domU with pygrub with manual and minimal grub.cfg
>>>>>>>>>>> configuration and
>>>>>>>>>>> it boots correctly, but with pvgrub2 and grub.cfg created
>>>>>>>>>>> automatically
>>>>>>>>>>> (see attachment of previous mail) it doesn't boot.
>>>>>>>>>>>
>>>>>>>>>> With HEAD:
>>>>>>>>>> phcoder@debian:12:21:06:~/compile/bt/x86_64-xen$ ar x
>>>>>>>>>> ~/downloads/linux-image-3.11-2-amd64_3.11.8-1_amd64.deb
>>>>>>>>>> phcoder@debian:12:23:29:~/compile/bt/x86_64-xen$ tar --xz -xf
>>>>>>>>>> data.tar.xz
>>>>>>>>>> phcoder@debian:12:28:36:~/compile/bt/x86_64-xen$ sha512sum
>>>>>>>>>> boot/vmlinuz-3.11-2-amd64
>>>>>>>>>> 002bc39cfc0191614ec380a44993d20691e1dc8791a8c6f3a163777ef6fb733243d3da48760b2eedfc3ab9b8bd7b8fe2d473cdd3a91eb3d855eb4f3db9f7b6df
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>>       boot/vmlinuz-3.11-2-amd64
>>>>>>>>>> phcoder@debian:12:23:38:~/compile/bt/x86_64-xen$
>>>>>>>>>> ./grub-mkstandalone
>>>>>>>>>> --grub-mkimage=./grub-mkimage -o grub.xen -O x86_64-xen -d
>>>>>>>>>> grub-core/
>>>>>>>>>> boot/vmlinuz-3.11-2-amd64
>>>>>>>>>>
>>>>>>>>>>                                   GNU GRUB  version 2.00
>>>>>>>>>>
>>>>>>>>>>         Minimal BASH-like line editing is supported. For the first
>>>>>>>>>> word, TAB
>>>>>>>>>>         lists possible command completions. Anywhere else TAB lists
>>>>>>>>>> possible
>>>>>>>>>>         device or file completions.
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>> grub> insmod xzio
>>>>>>>>>> grub> linux /boot/vmlinuz-3.11-2-amd64
>>>>>>>>>> grub> boot
>>>>>>>>>> [    0.000000] Initializing cgroup subsys cpuset
>>>>>>>>>> [    0.000000] Initializing cgroup subsys cpu
>>>>>>>>>> [    0.000000] Initializing cgroup subsys cpuacct
>>>>>>>>>>
>>>>>>>>>> I've uploaded my grub.xen to
>>>>>>>>>> http://download-mirror.savannah.gnu.org/releases/grub/phcoder/grub.xen.xz
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>>
>>>>>>>>>>> Thanks for any reply.
>>>>>>>>>>>
>>>>>>>>> Thanks for your reply.
>>>>>>>>> I tried with your build and gave me:
>>>>>>>>>
>>>>>>>>> Caricamento Linux 3.11-2-amd64...
>>>>>>>>> errore: not xen image.
>>>>>>>>> Caricamento ramdisk iniziale...
>>>>>>>>> errore: ? necessario caricare il kernel prima.
>>>>>>>>>
>>>>>>>>> I also rebuilt pvgrub2 from clean directory, full logs of
>>>>>>>>> configure,
>>>>>>>>> make and xl create on attachment.
>>>>>>>>> Also in this case domU destroys on kernel and initrd loading.
>>>>>>>>> I not understand what are my errors and/or forgetfulness.
>>>>>>>>>
>>>>>>>> $ sha512sum /boot/vmlinuz-3.11-2-amd64
>>>>>>> sha512sum /mnt/tmp/boot/vmlinuz-3.11-2-amd64
>>>>>>> 002bc39cfc0191614ec380a44993d20691e1dc8791a8c6f3a163777ef6fb733243d3da48760b2eedfc3ab9b8bd7b8fe2d473cdd3a91eb3d855eb4f3db9f7b6df
>>>>>>>
>>>>>>>
>>>>>>> /mnt/tmp/boot/vmlinuz-3.11-2-amd64
>>>>>>>
>>>>>>>> Did you try with kernel embed in GRUB?
>>>>>>> I tried with ./grub-mkstandalone --grub-mkimage=./grub-mkimage -o
>>>>>>> pvgrub2.xen -O x86_64-xen -d grub-core/
>>>>>>> /mnt/tmp/boot/vmlinuz-3.11-2-amd64
>>>>>>> Probably I did something wrong or missed about this test.
>>>>>>> On xl create it arrives to grub console, so I tried to set root and
>>>>>>> include the grub.cfg of domU but gave nothing, only new console line.
>>>>>>> Can you give me more details to do a complete and correct test?
>>>>>>>
>>>>>>>> Did you try root/linux/initrd/boot sequence manually?
>>>>>>> I presume you mean to do insmod, set root and all other command
>>>>>>> manually without using grub.cfg, could you confirm that or give me an
>>>>>>> exact howto?
>>>>>>>
>>>>>> I tried manually sequence instead of do it with grub.cfg (I hope to
>>>>>> did
>>>>>> it correctly):
>>>>>>
>>>>>> ...
>>>>>> grub> insmod part_msdos
>>>>>> grub> insmod xzio
>>>>>> grub> insmod ext2
>>>>>> grub> insmod gzio
>>>>>> grub> set root=(xen/xvda,msdos1)
>>>>>> grub> linux /boot/vmlinuz-3.11-2-amd64
>>>>>> root=UUID=3ab55964-09d1-4853-be38-661b56a14 ro console=tty0 debug
>>>>>> grub> initrd /boot/initrd.img-3.11-2-amd64
>>>>>> grub> boot
>>>>>> xc: debug: hypercall buffer: total allocations:237 total releases:237
>>>>>> xc: debug: hypercall buffer: current allocations:0 maximum
>>>>>> allocations:4
>>>>>> xc: debug: hypercall buffer: cache current size:4
>>>>>> xc: debug: hypercall buffer: cache hits:226 misses:4 toobig:7
>>>>>>
>>>>>> unfortunately the result is the same :(
>>>>>>
>>>>> Hm, that is different from previous. Previously you spoke about "not a
>>>>> xen image" message. I'd remove console=tty0 and also try without
>>>>> initrd.
>>>> Without console and initrd:
>>>>
>>>> ...
>>>> grub> insmod part_msdos
>>>> grub> insmod xzio
>>>> grub> insmod ext2
>>>> grub> insmod gzio
>>>> grub> set root=(xen/xvda,msdos1)
>>>> grub> linux /boot/vmlinuz-3.11-2-amd64
>>>> root=UUID=3ab55964-09d1-4853-be38-661b5a476a14 ro debug
>>>> grub> boot
>>>> xc: debug: hypercall buffer: total allocations:247 total releases:247
>>>> xc: debug: hypercall buffer: current allocations:0 maximum allocations:4
>>>> xc: debug: hypercall buffer: cache current size:4
>>>> xc: debug: hypercall buffer: cache hits:236 misses:4 toobig:7
>>>>
>>> Which xen version is it? I tried only with 4.3
>>>
>> I always use xen-unstable (4.4) for pvgrub2 tests.
>> My actual build is on upstream commit
>> 4b07b3cbf29f66da6090d52e75b5fdae592c6441
>> Could you check with xen-unstable? (now on freeze and near to first 4.4 rc)
>>
> Can't tell I get far on this one. I installed xen from git but when I
> attempt to execute any command with xl it just hangs.

Did you try also -vvv?
If it show any debug messages please post them and add also xen-devel to 
cc in that case.
Can you also post details about your dom0?

> Is there anything in your xl dmesg
> Meanwhile I implemented vfb/vkbd in phcoder/vfb branch.

I tried vfb branch:
git log
commit acc3ea93f59727bdac47b1fef4eef24380161847
Author: Vladimir Serbinenko <phcoder@gmail.com>
Date:   Sat Dec 7 12:46:59 2013 +0100

     Fix compilation error

I installed missed unifont package and compiled grub.

xl -vvv create -c does not show any grub line and crashes.
I attached xl -vvv create -c output and xl dmesg with calltrace inside.

If you need more informations and/or tests tell me and I'll post them.

Thanks for any reply.


--------------060804090401090207040608
Content-Type: text/plain; charset=windows-1252;
 name="pvgrub2-xl-dmesg.txt"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="pvgrub2-xl-dmesg.txt"

KFhFTikgZDI6djA6IHVuaGFuZGxlZCBwYWdlIGZhdWx0IChlYz0wMDEwKQ0KKFhFTikgUGFn
ZXRhYmxlIHdhbGsgZnJvbSAwMDAwMDAwMGRlYWRiZjIyOg0KKFhFTikgIEw0WzB4MDAwXSA9
IDAwMDAwMDAyM2U2NDAwMjcgMDAwMDAwMDAwMDAzZmRmYQ0KKFhFTikgIEwzWzB4MDAzXSA9
IDAwMDAwMDAwMDAwMDAwMDAgZmZmZmZmZmZmZmZmZmZmZg0KKFhFTikgZG9tYWluX2NyYXNo
X3N5bmMgY2FsbGVkIGZyb20gZW50cnkuUzogZmF1bHQgYXQgZmZmZjgyZDA4MDIyOGQ3MCBj
cmVhdGVfYm91bmNlX2ZyYW1lKzB4MTMzLzB4MTQzDQooWEVOKSBEb21haW4gMiAodmNwdSMw
KSBjcmFzaGVkIG9uIGNwdSM0Og0KKFhFTikgLS0tLVsgWGVuLTQuNC11bnN0YWJsZSAgeDg2
XzY0ICBkZWJ1Zz15ICBOb3QgdGFpbnRlZCBdLS0tLQ0KKFhFTikgQ1BVOiAgICA0DQooWEVO
KSBSSVA6ICAgIGUwMzM6WzwwMDAwMDAwMGRlYWRiZjIyPl0NCihYRU4pIFJGTEFHUzogMDAw
MDAwMDAwMDAwMDIxNiAgIEVNOiAxICAgQ09OVEVYVDogcHYgZ3Vlc3QNCihYRU4pIHJheDog
MDAwMDAwMDAwMDAwMDAwMCAgIHJieDogMDAwMDAwMDAwMDAwMDA0YSAgIHJjeDogMDAwMDAw
MDAwMzAwMDAyYQ0KKFhFTikgcmR4OiAwMDAwMDAwMGRlYWRiZWVmICAgcnNpOiAwMDAwMDAw
MGRlYWRiZWVmICAgcmRpOiAwMDAwMDAwMGRlYWRiZjIyDQooWEVOKSByYnA6IDAwMDAwMDAw
MDAwMTMwZjQgICByc3A6IDAwMDAwMDAwMDA0MWI5ODAgICByODogIDAwMDAwMDAwM2ZiZDZh
NDANCihYRU4pIHI5OiAgMDAwMDAwMDAzZmJkNjg4MCAgIHIxMDogMDAwMDAwMDAwMDAwMDAw
NyAgIHIxMTogMDAwMDAwMDAwMDAwMDI0Ng0KKFhFTikgcjEyOiAwMDAwMDAwMDNlZTExY2Ew
ICAgcjEzOiAwMDAwMDAwMDNmMmRlYWMyICAgcjE0OiAwMDAwMDAwMDNmYzBlNGUwDQooWEVO
KSByMTU6IDAwMDAwMDAwMDAwMDMwMDAgICBjcjA6IDAwMDAwMDAwODAwNTAwM2IgICBjcjQ6
IDAwMDAwMDAwMDAwMDI2ZjANCihYRU4pIGNyMzogMDAwMDAwMDIzZTY0MTAwMCAgIGNyMjog
MDAwMDAwMDBkZWFkYmYyMg0KKFhFTikgZHM6IDAwMDAgICBlczogMDAwMCAgIGZzOiAwMDAw
ICAgZ3M6IDAwMDAgICBzczogZTAyYiAgIGNzOiBlMDMzDQooWEVOKSBHdWVzdCBzdGFjayB0
cmFjZSBmcm9tIHJzcD0wMDAwMDAwMDAwNDFiOTgwOg0KKFhFTikgICAgMDAwMDAwMDAwMzAw
MDAyYSAwMDAwMDAwMDAwMDAwMjQ2IDAwMDAwMDAwMDAwMDAwMTAgMDAwMDAwMDBkZWFkYmYy
Mg0KKFhFTikgICAgMDAwMDAwMDEwMDAwZTAzMCAwMDAwMDAwMDAwMDEwMDE2IDAwMDAwMDAw
MDA0MWI5YzggMDAwMDAwMDAwMDAwZTAyYg0KKFhFTikgICAgMDAwMDAwMDAwMDAwMzAwMCAw
MDAwMDAwMDNmMmRkYThkIDAwMDAwMDAwMDAwMDAwMDAgMDAwMDAwMDAwMDAwMDAwMA0KKFhF
TikgICAgMDAwMDAwMDAwMDAwMmZmZiBmZmZmZmZmZjgyZmZmMDAwIDAwMDAwMDAwM2ZiZWFm
YTAgMDAwMDAwMDAwMDQyYjdiOA0KKFhFTikgICAgMDAwMDAwMDAzZmJlYWY0MCAwMDAwMDAw
MDNmYmUwZTQwIDAwMDAwMDAwMDAwMWUwMDAgMDAwMDAwMDAwMDAwMDAxZQ0KKFhFTikgICAg
MDAwMDAwMDAwMmNhMjAwMCAwMDAwMDAwMDAyYTk5MDAwIDAwMDAwMDAwMDAwMDAwMDAgMDAw
MDAwMDAwMDAwMzAwMA0KKFhFTikgICAgMDAwMDAwMDAwMmNhMDAwMCAwMDAwMDAwMDNmMDM5
YmI2IGZmZmZmZmZmODJjOTkwMDAgMDAwMDAwMDAwMDAwMmM5Yw0KKFhFTikgICAgMDAwMDAw
MDAwMDAwMDAxZSAwMDAwMDAwMDAyYTk5MDAwIGZmZmZmZmZmODJkYmEwMDAgZmZmZmZmZmY4
MThiYjFlMA0KKFhFTikgICAgMDAwMDAwMDAwMDAwMmM5YyAwMDAwMDAwMDAyYzk5MDAwIDAw
MDAwMDAwMDAwMWUwMDAgMDAwMDAwMDAwMDAwMzAwMA0KKFhFTikgICAgMDAwMDAwMDAwMDAw
MDAxOCAwMDAwMDAwMDAwNDFiYWQ4IDAwMDAwMDAxMmY2NDYyNmIgMDAwMDAwMDAzZmJlYWZh
MA0KKFhFTikgICAgMDAwMDAwMDAwMDAwMDAxOCAwMDAwMDAwMDAwMDAwMDAxIDAwMDAwMDAw
MDAwMDAwMDEgMDAwMDAwMDAwMDAwMDAwMQ0KKFhFTikgICAgMDAwMDAwMDAwMDAwMDAwMCAw
MDAwMDAwMDAwMDAwMDAwIDAwMDAwMDAwMDAwMDAxZmUgMDAwMDAwMDAwMDAwMDFmZg0KKFhF
TikgICAgZmZmZmZmZmY4MmM5OTAwMCAwMDAwMDAwMDAwMDAyYzljIDAwMDAwMDAwMDAwMDAw
MWUgMDAwMDAwMDAwMmE5OTAwMA0KKFhFTikgICAgZmZmZmZmZmY4MmRiYTAwMCBmZmZmZmZm
ZjgxOGJiMWUwIDAwMDAwMDAzMjZjMjIwMDEgMDAwMDAwMDAwMDAwMmM5YQ0KKFhFTikgICAg
MDAwMDAwMDMyNmMyMzAwMSAwMDAwMDAwMDAwMDAyYzliIDAwMDAwMDAzMjc3YTAwMDEgMDAw
MDAwMDAwMDAzZmZmZQ0KKFhFTikgICAgMDAwMDAwMDMyNzc5ZjAwMSAwMDAwMDAwMDAwMDNm
ZmZmIDAwMDAwMDAwMDAwMDAwMDEgMDAwMDAwMDAwMDAwMDAwMA0KKFhFTikgICAgMDAwMDAw
MDAwMDAwMDAwMCAwMDAwMDAwMDAwMDAwMDAwIDAwMDAwMDAwMDAwMDAwMDAgMDAwMDAwMDAw
MDAwMDAwMA0KKFhFTikgICAgMDAwMDAwMDAzZjVjNTEwMCAwMDAwMDAwMDAwMDAyNmJhIDAw
MDAwMDAwMDAwMDAwMDAgMDAwMDAwMDAwMDAwMDAwMQ0KKFhFTikgICAgMDAwMDAwMDAzZjNh
MWI2MCAwMDAwMDAwMDNmM2Q4Y2Q5IDAwMDAwMDAwMDAwMThjMzAgMDAwMDAwMDAzZjVjNTBh
MA0KKFhFTikgICAgMDAwMDAwMDAwMDAwMDAzNCAwMDAwMDAwMTAwMDAwMDAxIDAwMDAwMDAw
M2Y1YzUxMjAgMDAwMDAwMDAzZjNhMWI2MA==
--------------060804090401090207040608
Content-Type: text/plain; charset=windows-1252;
 name="pvgrub2-xl-create.log"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="pvgrub2-xl-create.log"

eGwgLXZ2diBjcmVhdGUgLWMgL2V0Yy94ZW4vc2lkLmNmZw0KUGFyc2luZyBjb25maWcgZnJv
bSAvZXRjL3hlbi9zaWQuY2ZnDQpsaWJ4bDogZGVidWc6IGxpYnhsX2NyZWF0ZS5jOjEzMzk6
ZG9fZG9tYWluX2NyZWF0ZTogYW8gMHg4MGMxZDA6IGNyZWF0ZTogaG93PShuaWwpIGNhbGxi
YWNrPShuaWwpIHBvbGxlcj0weDgwYzBhMA0KbGlieGw6IGRlYnVnOiBsaWJ4bF9kZXZpY2Uu
YzoyNTE6bGlieGxfX2RldmljZV9kaXNrX3NldF9iYWNrZW5kOiBEaXNrIHZkZXY9eHZkYSBz
cGVjLmJhY2tlbmQ9dW5rbm93bg0KbGlieGw6IGRlYnVnOiBsaWJ4bF9kZXZpY2UuYzoxOTc6
ZGlza190cnlfYmFja2VuZDogRGlzayB2ZGV2PXh2ZGEsIGJhY2tlbmQgcGh5IHVuc3VpdGFi
bGUgYXMgcGh5cyBwYXRoIG5vdCBhIGJsb2NrIGRldmljZQ0KbGlieGw6IGRlYnVnOiBsaWJ4
bF9kZXZpY2UuYzoyODY6bGlieGxfX2RldmljZV9kaXNrX3NldF9iYWNrZW5kOiBEaXNrIHZk
ZXY9eHZkYSwgdXNpbmcgYmFja2VuZCBxZGlzaw0KbGlieGw6IGRlYnVnOiBsaWJ4bF9jcmVh
dGUuYzo3ODM6aW5pdGlhdGVfZG9tYWluX2NyZWF0ZTogcnVubmluZyBib290bG9hZGVyDQps
aWJ4bDogZGVidWc6IGxpYnhsX2Jvb3Rsb2FkZXIuYzozMjc6bGlieGxfX2Jvb3Rsb2FkZXJf
cnVuOiBubyBib290bG9hZGVyIGNvbmZpZ3VyZWQsIHVzaW5nIHVzZXIgc3VwcGxpZWQga2Vy
bmVsDQpsaWJ4bDogZGVidWc6IGxpYnhsX2V2ZW50LmM6NjA3OmxpYnhsX19ldl94c3dhdGNo
X2RlcmVnaXN0ZXI6IHdhdGNoIHc9MHg4MGM1Nzg6IGRlcmVnaXN0ZXIgdW5yZWdpc3RlcmVk
DQpsaWJ4bDogZGVidWc6IGxpYnhsX251bWEuYzo0NzU6bGlieGxfX2dldF9udW1hX2NhbmRp
ZGF0ZTogTmV3IGJlc3QgTlVNQSBwbGFjZW1lbnQgY2FuZGlkYXRlIGZvdW5kOiBucl9ub2Rl
cz0xLCBucl9jcHVzPTgsIG5yX3ZjcHVzPTEwLCBmcmVlX21lbWtiPTEwMDY2DQpsaWJ4bDog
ZGV0YWlsOiBsaWJ4bF9kb20uYzoxOTU6bnVtYV9wbGFjZV9kb21haW46IE5VTUEgcGxhY2Vt
ZW50IGNhbmRpZGF0ZSB3aXRoIDEgbm9kZXMsIDggY3B1cyBhbmQgMTAwNjYgS0IgZnJlZSBz
ZWxlY3RlZA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fYWxsb2NhdGU6IGNtZGxp
bmU9IiIsIGZlYXR1cmVzPSIobnVsbCkiDQpsaWJ4bDogZGVidWc6IGxpYnhsX2RvbS5jOjM1
MzpsaWJ4bF9fYnVpbGRfcHY6IHB2IGtlcm5lbCBtYXBwZWQgMCBwYXRoIC9tbnQvdm0vcHZn
cnViMi9ncnViL3B2Z3J1YjIueGVuDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9r
ZXJuZWxfZmlsZTogZmlsZW5hbWU9Ii9tbnQvdm0vcHZncnViMi9ncnViL3B2Z3J1YjIueGVu
Ig0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fbWFsbG9jX2ZpbGVtYXAgICAgOiAy
MDc0IGtCDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9ib290X3hlbl9pbml0OiB2
ZXIgNC40LCBjYXBzIHhlbi0zLjAteDg2XzY0IHhlbi0zLjAteDg2XzMycCBodm0tMy4wLXg4
Nl8zMiBodm0tMy4wLXg4Nl8zMnAgaHZtLTMuMC14ODZfNjQgDQpkb21haW5idWlsZGVyOiBk
ZXRhaWw6IHhjX2RvbV9wYXJzZV9pbWFnZTogY2FsbGVkDQpkb21haW5idWlsZGVyOiBkZXRh
aWw6IHhjX2RvbV9maW5kX2xvYWRlcjogdHJ5aW5nIG11bHRpYm9vdC1iaW5hcnkgbG9hZGVy
IC4uLiANCmRvbWFpbmJ1aWxkZXI6IGRldGFpbDogbG9hZGVyIHByb2JlIGZhaWxlZA0KZG9t
YWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fZmluZF9sb2FkZXI6IHRyeWluZyBMaW51eCBi
ekltYWdlIGxvYWRlciAuLi4gDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9wcm9i
ZV9iemltYWdlX2tlcm5lbDoga2VybmVsIGlzIG5vdCBhIGJ6SW1hZ2UNCmRvbWFpbmJ1aWxk
ZXI6IGRldGFpbDogbG9hZGVyIHByb2JlIGZhaWxlZA0KZG9tYWluYnVpbGRlcjogZGV0YWls
OiB4Y19kb21fZmluZF9sb2FkZXI6IHRyeWluZyBFTEYtZ2VuZXJpYyBsb2FkZXIgLi4uIA0K
ZG9tYWluYnVpbGRlcjogZGV0YWlsOiBsb2FkZXIgcHJvYmUgT0sNCnhjOiBkZXRhaWw6IGVs
Zl9wYXJzZV9iaW5hcnk6IHBoZHI6IHBhZGRyPTB4MCBtZW1zej0weDQyYjdiOA0KeGM6IGRl
dGFpbDogZWxmX3BhcnNlX2JpbmFyeTogcGhkcjogcGFkZHI9MHg0MmI3YjggbWVtc3o9MHgx
ZWE3MDANCnhjOiBkZXRhaWw6IGVsZl9wYXJzZV9iaW5hcnk6IG1lbW9yeTogMHgwIC0+IDB4
NjE1ZWI4DQp4YzogZGV0YWlsOiBlbGZfeGVuX3BhcnNlX25vdGU6IEdVRVNUX09TID0gIkdS
VUIiDQp4YzogZGV0YWlsOiBlbGZfeGVuX3BhcnNlX25vdGU6IExPQURFUiA9ICJnZW5lcmlj
Ig0KeGM6IGRldGFpbDogZWxmX3hlbl9wYXJzZV9ub3RlOiBYRU5fVkVSU0lPTiA9ICJ4ZW4t
My4wIg0KeGM6IGRldGFpbDogZWxmX3hlbl9wYXJzZV9ub3RlOiBFTlRSWSA9IDB4MA0KeGM6
IGRldGFpbDogZWxmX3hlbl9wYXJzZV9ub3RlOiBWSVJUX0JBU0UgPSAweDANCnhjOiBkZXRh
aWw6IGVsZl94ZW5fYWRkcl9jYWxjX2NoZWNrOiBFTEZfUEFERFJfT0ZGU0VUIHVuc2V0LCB1
c2luZyAweDANCnhjOiBkZXRhaWw6IGVsZl94ZW5fYWRkcl9jYWxjX2NoZWNrOiBhZGRyZXNz
ZXM6DQp4YzogZGV0YWlsOiAgICAgdmlydF9iYXNlICAgICAgICA9IDB4MA0KeGM6IGRldGFp
bDogICAgIGVsZl9wYWRkcl9vZmZzZXQgPSAweDANCnhjOiBkZXRhaWw6ICAgICB2aXJ0X29m
ZnNldCAgICAgID0gMHgwDQp4YzogZGV0YWlsOiAgICAgdmlydF9rc3RhcnQgICAgICA9IDB4
MA0KeGM6IGRldGFpbDogICAgIHZpcnRfa2VuZCAgICAgICAgPSAweDYxNWViOA0KeGM6IGRl
dGFpbDogICAgIHZpcnRfZW50cnkgICAgICAgPSAweDANCnhjOiBkZXRhaWw6ICAgICBwMm1f
YmFzZSAgICAgICAgID0gMHhmZmZmZmZmZmZmZmZmZmZmDQpkb21haW5idWlsZGVyOiBkZXRh
aWw6IHhjX2RvbV9wYXJzZV9lbGZfa2VybmVsOiB4ZW4tMy4wLXg4Nl82NDogMHgwIC0+IDB4
NjE1ZWI4DQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9tZW1faW5pdDogbWVtIDEw
MjQgTUIsIHBhZ2VzIDB4NDAwMDAgcGFnZXMsIDRrIGVhY2gNCmRvbWFpbmJ1aWxkZXI6IGRl
dGFpbDogeGNfZG9tX21lbV9pbml0OiAweDQwMDAwIHBhZ2VzDQpkb21haW5idWlsZGVyOiBk
ZXRhaWw6IHhjX2RvbV9ib290X21lbV9pbml0OiBjYWxsZWQNCmRvbWFpbmJ1aWxkZXI6IGRl
dGFpbDogeDg2X2NvbXBhdDogZ3Vlc3QgeGVuLTMuMC14ODZfNjQsIGFkZHJlc3Mgc2l6ZSA2
NA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fbWFsbG9jICAgICAgICAgICAgOiAy
MDQ4IGtCDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9idWlsZF9pbWFnZTogY2Fs
bGVkDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9hbGxvY19zZWdtZW50OiAgIGtl
cm5lbCAgICAgICA6IDB4MCAtPiAweDYxNjAwMCAgKHBmbiAweDAgKyAweDYxNiBwYWdlcykN
CmRvbWFpbmJ1aWxkZXI6IGRldGFpbDogeGNfZG9tX3Bmbl90b19wdHJfcmV0Y291bnQ6IGRv
bVUgbWFwcGluZzogcGZuIDB4MCsweDYxNiBhdCAweDdmMTEwMzgzNTAwMA0KeGM6IGRldGFp
bDogZWxmX2xvYWRfYmluYXJ5OiBwaGRyIDAgYXQgMHg3ZjExMDM4MzUwMDAgLT4gMHg3ZjEx
MDM4NTAxMWYNCnhjOiBkZXRhaWw6IGVsZl9sb2FkX2JpbmFyeTogcGhkciAyIGF0IDB4N2Yx
MTAzYzYwN2I4IC0+IDB4N2YxMTAzZTRhZWI4DQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhj
X2RvbV9hbGxvY19zZWdtZW50OiAgIHBoeXMybWFjaCAgICA6IDB4NjE2MDAwIC0+IDB4ODE2
MDAwICAocGZuIDB4NjE2ICsgMHgyMDAgcGFnZXMpDQpkb21haW5idWlsZGVyOiBkZXRhaWw6
IHhjX2RvbV9wZm5fdG9fcHRyX3JldGNvdW50OiBkb21VIG1hcHBpbmc6IHBmbiAweDYxNisw
eDIwMCBhdCAweDdmMTEwMzYzNTAwMA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21f
YWxsb2NfcGFnZSAgIDogICBzdGFydCBpbmZvICAgOiAweDgxNjAwMCAocGZuIDB4ODE2KQ0K
ZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fYWxsb2NfcGFnZSAgIDogICB4ZW5zdG9y
ZSAgICAgOiAweDgxNzAwMCAocGZuIDB4ODE3KQ0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4
Y19kb21fYWxsb2NfcGFnZSAgIDogICBjb25zb2xlICAgICAgOiAweDgxODAwMCAocGZuIDB4
ODE4KQ0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiBucl9wYWdlX3RhYmxlczogMHgwMDAwZmZm
ZmZmZmZmZmZmLzQ4OiAweDAwMDAwMDAwMDAwMDAwMDAgLT4gMHgwMDAwZmZmZmZmZmZmZmZm
LCAxIHRhYmxlKHMpDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IG5yX3BhZ2VfdGFibGVzOiAw
eDAwMDAwMDdmZmZmZmZmZmYvMzk6IDB4MDAwMDAwMDAwMDAwMDAwMCAtPiAweDAwMDAwMDdm
ZmZmZmZmZmYsIDEgdGFibGUocykNCmRvbWFpbmJ1aWxkZXI6IGRldGFpbDogbnJfcGFnZV90
YWJsZXM6IDB4MDAwMDAwMDAzZmZmZmZmZi8zMDogMHgwMDAwMDAwMDAwMDAwMDAwIC0+IDB4
MDAwMDAwMDAzZmZmZmZmZiwgMSB0YWJsZShzKQ0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiBu
cl9wYWdlX3RhYmxlczogMHgwMDAwMDAwMDAwMWZmZmZmLzIxOiAweDAwMDAwMDAwMDAwMDAw
MDAgLT4gMHgwMDAwMDAwMDAwYmZmZmZmLCA2IHRhYmxlKHMpDQpkb21haW5idWlsZGVyOiBk
ZXRhaWw6IHhjX2RvbV9hbGxvY19zZWdtZW50OiAgIHBhZ2UgdGFibGVzICA6IDB4ODE5MDAw
IC0+IDB4ODIyMDAwICAocGZuIDB4ODE5ICsgMHg5IHBhZ2VzKQ0KZG9tYWluYnVpbGRlcjog
ZGV0YWlsOiB4Y19kb21fcGZuX3RvX3B0cl9yZXRjb3VudDogZG9tVSBtYXBwaW5nOiBwZm4g
MHg4MTkrMHg5IGF0IDB4N2YxMTAzNjJjMDAwDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhj
X2RvbV9hbGxvY19wYWdlICAgOiAgIGJvb3Qgc3RhY2sgICA6IDB4ODIyMDAwIChwZm4gMHg4
MjIpDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9idWlsZF9pbWFnZSAgOiB2aXJ0
X2FsbG9jX2VuZCA6IDB4ODIzMDAwDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHhjX2RvbV9i
dWlsZF9pbWFnZSAgOiB2aXJ0X3BndGFiX2VuZCA6IDB4YzAwMDAwDQpkb21haW5idWlsZGVy
OiBkZXRhaWw6IHhjX2RvbV9ib290X2ltYWdlOiBjYWxsZWQNCmRvbWFpbmJ1aWxkZXI6IGRl
dGFpbDogYXJjaF9zZXR1cF9ib290ZWFybHk6IGRvaW5nIG5vdGhpbmcNCmRvbWFpbmJ1aWxk
ZXI6IGRldGFpbDogeGNfZG9tX2NvbXBhdF9jaGVjazogc3VwcG9ydGVkIGd1ZXN0IHR5cGU6
IHhlbi0zLjAteDg2XzY0IDw9IG1hdGNoZXMNCmRvbWFpbmJ1aWxkZXI6IGRldGFpbDogeGNf
ZG9tX2NvbXBhdF9jaGVjazogc3VwcG9ydGVkIGd1ZXN0IHR5cGU6IHhlbi0zLjAteDg2XzMy
cA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fY29tcGF0X2NoZWNrOiBzdXBwb3J0
ZWQgZ3Vlc3QgdHlwZTogaHZtLTMuMC14ODZfMzINCmRvbWFpbmJ1aWxkZXI6IGRldGFpbDog
eGNfZG9tX2NvbXBhdF9jaGVjazogc3VwcG9ydGVkIGd1ZXN0IHR5cGU6IGh2bS0zLjAteDg2
XzMycA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fY29tcGF0X2NoZWNrOiBzdXBw
b3J0ZWQgZ3Vlc3QgdHlwZTogaHZtLTMuMC14ODZfNjQNCmRvbWFpbmJ1aWxkZXI6IGRldGFp
bDogeGNfZG9tX3VwZGF0ZV9ndWVzdF9wMm06IGRzdCA2NGJpdCwgcGFnZXMgMHg0MDAwMA0K
ZG9tYWluYnVpbGRlcjogZGV0YWlsOiBjbGVhcl9wYWdlOiBwZm4gMHg4MTgsIG1mbiAweDMy
NmMyMg0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiBjbGVhcl9wYWdlOiBwZm4gMHg4MTcsIG1m
biAweDMyNmMyMw0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fcGZuX3RvX3B0cl9y
ZXRjb3VudDogZG9tVSBtYXBwaW5nOiBwZm4gMHg4MTYrMHgxIGF0IDB4N2YxMTA2NTQ0MDAw
DQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHN0YXJ0X2luZm9feDg2XzY0OiBjYWxsZWQNCmRv
bWFpbmJ1aWxkZXI6IGRldGFpbDogZG9tYWluIGJ1aWxkZXIgbWVtb3J5IGZvb3RwcmludA0K
ZG9tYWluYnVpbGRlcjogZGV0YWlsOiAgICBhbGxvY2F0ZWQNCmRvbWFpbmJ1aWxkZXI6IGRl
dGFpbDogICAgICAgbWFsbG9jICAgICAgICAgICAgIDogMjA5OSBrQg0KZG9tYWluYnVpbGRl
cjogZGV0YWlsOiAgICAgICBhbm9uIG1tYXAgICAgICAgICAgOiAwIGJ5dGVzDQpkb21haW5i
dWlsZGVyOiBkZXRhaWw6ICAgIG1hcHBlZA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiAgICAg
ICBmaWxlIG1tYXAgICAgICAgICAgOiAyMDc0IGtCDQpkb21haW5idWlsZGVyOiBkZXRhaWw6
ICAgICAgIGRvbVUgbW1hcCAgICAgICAgICA6IDgzMjAga0INCmRvbWFpbmJ1aWxkZXI6IGRl
dGFpbDogYXJjaF9zZXR1cF9ib290bGF0ZTogc2hhcmVkX2luZm86IHBmbiAweDAsIG1mbiAw
eGJlZjcxDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHNoYXJlZF9pbmZvX3g4Nl82NDogY2Fs
bGVkDQpkb21haW5idWlsZGVyOiBkZXRhaWw6IHZjcHVfeDg2XzY0OiBjYWxsZWQNCmRvbWFp
bmJ1aWxkZXI6IGRldGFpbDogdmNwdV94ODZfNjQ6IGNyMzogcGZuIDB4ODE5IG1mbiAweDMy
NmMyMQ0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiBsYXVuY2hfdm06IGNhbGxlZCwgY3R4dD0w
eDdmMTEwMzYyYTAwNA0KZG9tYWluYnVpbGRlcjogZGV0YWlsOiB4Y19kb21fcmVsZWFzZTog
Y2FsbGVkDQpsaWJ4bDogZGVidWc6IGxpYnhsX2RldmljZS5jOjI1MTpsaWJ4bF9fZGV2aWNl
X2Rpc2tfc2V0X2JhY2tlbmQ6IERpc2sgdmRldj14dmRhIHNwZWMuYmFja2VuZD1xZGlzaw0K
bGlieGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjYwNzpsaWJ4bF9fZXZfeHN3YXRjaF9kZXJl
Z2lzdGVyOiB3YXRjaCB3PTB4ODBkNmQwOiBkZXJlZ2lzdGVyIHVucmVnaXN0ZXJlZA0KbGli
eGw6IGRlYnVnOiBsaWJ4bF9kbS5jOjEzMTY6bGlieGxfX3NwYXduX2xvY2FsX2RtOiBTcGF3
bmluZyBkZXZpY2UtbW9kZWwgL3Vzci9saWIveGVuL2Jpbi9xZW11LXN5c3RlbS1pMzg2IHdp
dGggYXJndW1lbnRzOg0KbGlieGw6IGRlYnVnOiBsaWJ4bF9kbS5jOjEzMTg6bGlieGxfX3Nw
YXduX2xvY2FsX2RtOiAgIC91c3IvbGliL3hlbi9iaW4vcWVtdS1zeXN0ZW0taTM4Ng0KbGli
eGw6IGRlYnVnOiBsaWJ4bF9kbS5jOjEzMTg6bGlieGxfX3NwYXduX2xvY2FsX2RtOiAgIC14
ZW4tZG9taWQNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZG0uYzoxMzE4OmxpYnhsX19zcGF3bl9s
b2NhbF9kbTogICAyDQpsaWJ4bDogZGVidWc6IGxpYnhsX2RtLmM6MTMxODpsaWJ4bF9fc3Bh
d25fbG9jYWxfZG06ICAgLWNoYXJkZXYNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZG0uYzoxMzE4
OmxpYnhsX19zcGF3bl9sb2NhbF9kbTogICBzb2NrZXQsaWQ9bGlieGwtY21kLHBhdGg9L3Zh
ci9ydW4veGVuL3FtcC1saWJ4bC0yLHNlcnZlcixub3dhaXQNCmxpYnhsOiBkZWJ1ZzogbGli
eGxfZG0uYzoxMzE4OmxpYnhsX19zcGF3bl9sb2NhbF9kbTogICAtbW9uDQpsaWJ4bDogZGVi
dWc6IGxpYnhsX2RtLmM6MTMxODpsaWJ4bF9fc3Bhd25fbG9jYWxfZG06ICAgY2hhcmRldj1s
aWJ4bC1jbWQsbW9kZT1jb250cm9sDQpsaWJ4bDogZGVidWc6IGxpYnhsX2RtLmM6MTMxODps
aWJ4bF9fc3Bhd25fbG9jYWxfZG06ICAgLW5vZGVmYXVsdHMNCmxpYnhsOiBkZWJ1ZzogbGli
eGxfZG0uYzoxMzE4OmxpYnhsX19zcGF3bl9sb2NhbF9kbTogICAteGVuLWF0dGFjaA0KbGli
eGw6IGRlYnVnOiBsaWJ4bF9kbS5jOjEzMTg6bGlieGxfX3NwYXduX2xvY2FsX2RtOiAgIC1u
YW1lDQpsaWJ4bDogZGVidWc6IGxpYnhsX2RtLmM6MTMxODpsaWJ4bF9fc3Bhd25fbG9jYWxf
ZG06ICAgc2lkDQpsaWJ4bDogZGVidWc6IGxpYnhsX2RtLmM6MTMxODpsaWJ4bF9fc3Bhd25f
bG9jYWxfZG06ICAgLXZuYw0KbGlieGw6IGRlYnVnOiBsaWJ4bF9kbS5jOjEzMTg6bGlieGxf
X3NwYXduX2xvY2FsX2RtOiAgIDAuMC4wLjA6MCx0bz05OQ0KbGlieGw6IGRlYnVnOiBsaWJ4
bF9kbS5jOjEzMTg6bGlieGxfX3NwYXduX2xvY2FsX2RtOiAgIC1rDQpsaWJ4bDogZGVidWc6
IGxpYnhsX2RtLmM6MTMxODpsaWJ4bF9fc3Bhd25fbG9jYWxfZG06ICAgaXQNCmxpYnhsOiBk
ZWJ1ZzogbGlieGxfZG0uYzoxMzE4OmxpYnhsX19zcGF3bl9sb2NhbF9kbTogICAtbWFjaGlu
ZQ0KbGlieGw6IGRlYnVnOiBsaWJ4bF9kbS5jOjEzMTg6bGlieGxfX3NwYXduX2xvY2FsX2Rt
OiAgIHhlbnB2DQpsaWJ4bDogZGVidWc6IGxpYnhsX2RtLmM6MTMxODpsaWJ4bF9fc3Bhd25f
bG9jYWxfZG06ICAgLW0NCmxpYnhsOiBkZWJ1ZzogbGlieGxfZG0uYzoxMzE4OmxpYnhsX19z
cGF3bl9sb2NhbF9kbTogICAxMDI1DQpsaWJ4bDogZGVidWc6IGxpYnhsX2V2ZW50LmM6NTU5
OmxpYnhsX19ldl94c3dhdGNoX3JlZ2lzdGVyOiB3YXRjaCB3PTB4ODBjN2IwIHdwYXRoPS9s
b2NhbC9kb21haW4vMC9kZXZpY2UtbW9kZWwvMi9zdGF0ZSB0b2tlbj0zLzA6IHJlZ2lzdGVy
IHNsb3RudW09Mw0KbGlieGw6IGRlYnVnOiBsaWJ4bF9jcmVhdGUuYzoxMzUzOmRvX2RvbWFp
bl9jcmVhdGU6IGFvIDB4ODBjMWQwOiBpbnByb2dyZXNzOiBwb2xsZXI9MHg4MGMwYTAsIGZs
YWdzPWkNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZXZlbnQuYzo1MDM6d2F0Y2hmZF9jYWxsYmFj
azogd2F0Y2ggdz0weDgwYzdiMCB3cGF0aD0vbG9jYWwvZG9tYWluLzAvZGV2aWNlLW1vZGVs
LzIvc3RhdGUgdG9rZW49My8wOiBldmVudCBlcGF0aD0vbG9jYWwvZG9tYWluLzAvZGV2aWNl
LW1vZGVsLzIvc3RhdGUNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZXZlbnQuYzo1MDM6d2F0Y2hm
ZF9jYWxsYmFjazogd2F0Y2ggdz0weDgwYzdiMCB3cGF0aD0vbG9jYWwvZG9tYWluLzAvZGV2
aWNlLW1vZGVsLzIvc3RhdGUgdG9rZW49My8wOiBldmVudCBlcGF0aD0vbG9jYWwvZG9tYWlu
LzAvZGV2aWNlLW1vZGVsLzIvc3RhdGUNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZXZlbnQuYzo1
OTU6bGlieGxfX2V2X3hzd2F0Y2hfZGVyZWdpc3Rlcjogd2F0Y2ggdz0weDgwYzdiMCB3cGF0
aD0vbG9jYWwvZG9tYWluLzAvZGV2aWNlLW1vZGVsLzIvc3RhdGUgdG9rZW49My8wOiBkZXJl
Z2lzdGVyIHNsb3RudW09Mw0KbGlieGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjYwNzpsaWJ4
bF9fZXZfeHN3YXRjaF9kZXJlZ2lzdGVyOiB3YXRjaCB3PTB4ODBjN2IwOiBkZXJlZ2lzdGVy
IHVucmVnaXN0ZXJlZA0KbGlieGw6IGRlYnVnOiBsaWJ4bF9xbXAuYzo2OTc6bGlieGxfX3Ft
cF9pbml0aWFsaXplOiBjb25uZWN0ZWQgdG8gL3Zhci9ydW4veGVuL3FtcC1saWJ4bC0yDQps
aWJ4bDogZGVidWc6IGxpYnhsX3FtcC5jOjI5NzpxbXBfaGFuZGxlX3Jlc3BvbnNlOiBtZXNz
YWdlIHR5cGU6IHFtcA0KbGlieGw6IGRlYnVnOiBsaWJ4bF9xbXAuYzo1NDc6cW1wX3NlbmRf
cHJlcGFyZTogbmV4dCBxbXAgY29tbWFuZDogJ3sNCiAgICAiZXhlY3V0ZSI6ICJxbXBfY2Fw
YWJpbGl0aWVzIiwNCiAgICAiaWQiOiAxDQp9DQonDQpsaWJ4bDogZGVidWc6IGxpYnhsX3Ft
cC5jOjI5NzpxbXBfaGFuZGxlX3Jlc3BvbnNlOiBtZXNzYWdlIHR5cGU6IHJldHVybg0KbGli
eGw6IGRlYnVnOiBsaWJ4bF9xbXAuYzo1NDc6cW1wX3NlbmRfcHJlcGFyZTogbmV4dCBxbXAg
Y29tbWFuZDogJ3sNCiAgICAiZXhlY3V0ZSI6ICJxdWVyeS1jaGFyZGV2IiwNCiAgICAiaWQi
OiAyDQp9DQonDQpsaWJ4bDogZGVidWc6IGxpYnhsX3FtcC5jOjI5NzpxbXBfaGFuZGxlX3Jl
c3BvbnNlOiBtZXNzYWdlIHR5cGU6IHJldHVybg0KbGlieGw6IGRlYnVnOiBsaWJ4bF9xbXAu
Yzo1NDc6cW1wX3NlbmRfcHJlcGFyZTogbmV4dCBxbXAgY29tbWFuZDogJ3sNCiAgICAiZXhl
Y3V0ZSI6ICJxdWVyeS12bmMiLA0KICAgICJpZCI6IDMNCn0NCicNCmxpYnhsOiBkZWJ1Zzog
bGlieGxfcW1wLmM6Mjk3OnFtcF9oYW5kbGVfcmVzcG9uc2U6IG1lc3NhZ2UgdHlwZTogcmV0
dXJuDQpsaWJ4bDogZGVidWc6IGxpYnhsX2V2ZW50LmM6NTU5OmxpYnhsX19ldl94c3dhdGNo
X3JlZ2lzdGVyOiB3YXRjaCB3PTB4ODBmNmM4IHdwYXRoPS9sb2NhbC9kb21haW4vMC9iYWNr
ZW5kL3ZpZi8yLzAvc3RhdGUgdG9rZW49My8xOiByZWdpc3RlciBzbG90bnVtPTMNCmxpYnhs
OiBkZWJ1ZzogbGlieGxfZXZlbnQuYzo1MDM6d2F0Y2hmZF9jYWxsYmFjazogd2F0Y2ggdz0w
eDgwZjZjOCB3cGF0aD0vbG9jYWwvZG9tYWluLzAvYmFja2VuZC92aWYvMi8wL3N0YXRlIHRv
a2VuPTMvMTogZXZlbnQgZXBhdGg9L2xvY2FsL2RvbWFpbi8wL2JhY2tlbmQvdmlmLzIvMC9z
dGF0ZQ0KbGlieGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjY0NjpkZXZzdGF0ZV93YXRjaF9j
YWxsYmFjazogYmFja2VuZCAvbG9jYWwvZG9tYWluLzAvYmFja2VuZC92aWYvMi8wL3N0YXRl
IHdhbnRlZCBzdGF0ZSAyIHN0aWxsIHdhaXRpbmcgc3RhdGUgMQ0KbGlieGw6IGRlYnVnOiBs
aWJ4bF9ldmVudC5jOjUwMzp3YXRjaGZkX2NhbGxiYWNrOiB3YXRjaCB3PTB4ODBmNmM4IHdw
YXRoPS9sb2NhbC9kb21haW4vMC9iYWNrZW5kL3ZpZi8yLzAvc3RhdGUgdG9rZW49My8xOiBl
dmVudCBlcGF0aD0vbG9jYWwvZG9tYWluLzAvYmFja2VuZC92aWYvMi8wL3N0YXRlDQpsaWJ4
bDogZGVidWc6IGxpYnhsX2V2ZW50LmM6NjQyOmRldnN0YXRlX3dhdGNoX2NhbGxiYWNrOiBi
YWNrZW5kIC9sb2NhbC9kb21haW4vMC9iYWNrZW5kL3ZpZi8yLzAvc3RhdGUgd2FudGVkIHN0
YXRlIDIgb2sNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZXZlbnQuYzo1OTU6bGlieGxfX2V2X3hz
d2F0Y2hfZGVyZWdpc3Rlcjogd2F0Y2ggdz0weDgwZjZjOCB3cGF0aD0vbG9jYWwvZG9tYWlu
LzAvYmFja2VuZC92aWYvMi8wL3N0YXRlIHRva2VuPTMvMTogZGVyZWdpc3RlciBzbG90bnVt
PTMNCmxpYnhsOiBkZWJ1ZzogbGlieGxfZXZlbnQuYzo2MDc6bGlieGxfX2V2X3hzd2F0Y2hf
ZGVyZWdpc3Rlcjogd2F0Y2ggdz0weDgwZjZjODogZGVyZWdpc3RlciB1bnJlZ2lzdGVyZWQN
CmxpYnhsOiBkZWJ1ZzogbGlieGxfZGV2aWNlLmM6MTAyMjpkZXZpY2VfaG90cGx1ZzogY2Fs
bGluZyBob3RwbHVnIHNjcmlwdDogL2V0Yy94ZW4vc2NyaXB0cy92aWYtYnJpZGdlIG9ubGlu
ZQ0KbGlieGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjYwNzpsaWJ4bF9fZXZfeHN3YXRjaF9k
ZXJlZ2lzdGVyOiB3YXRjaCB3PTB4ODBmNzUwOiBkZXJlZ2lzdGVyIHVucmVnaXN0ZXJlZA0K
bGlieGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjYwNzpsaWJ4bF9fZXZfeHN3YXRjaF9kZXJl
Z2lzdGVyOiB3YXRjaCB3PTB4ODBmNzUwOiBkZXJlZ2lzdGVyIHVucmVnaXN0ZXJlZA0KbGli
eGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjE3NDA6bGlieGxfX2FvX3Byb2dyZXNzX3JlcG9y
dDogYW8gMHg4MGMxZDA6IHByb2dyZXNzIHJlcG9ydDogY2FsbGJhY2sgcXVldWVkIGFvcD0w
eDgwZTJjMA0KbGlieGw6IGRlYnVnOiBsaWJ4bF9ldmVudC5jOjE1NjA6bGlieGxfX2FvX2Nv
bXBsZXRlOiBhbyAweDgwYzFkMDogY29tcGxldGUsIHJjPTANCmxpYnhsOiBkZWJ1ZzogbGli
eGxfZXZlbnQuYzoxMTQ3OmVnY19ydW5fY2FsbGJhY2tzOiBhbyAweDgwYzFkMDogcHJvZ3Jl
c3MgcmVwb3J0OiBjYWxsYmFjayBhb3A9MHg4MGUyYzANCmxpYnhsOiBkZWJ1ZzogbGlieGxf
ZXZlbnQuYzoxNTMyOmxpYnhsX19hb19fZGVzdHJveTogYW8gMHg4MGMxZDA6IGRlc3Ryb3kN
CnhjOiBkZWJ1ZzogaHlwZXJjYWxsIGJ1ZmZlcjogdG90YWwgYWxsb2NhdGlvbnM6MjM3IHRv
dGFsIHJlbGVhc2VzOjIzNw0KeGM6IGRlYnVnOiBoeXBlcmNhbGwgYnVmZmVyOiBjdXJyZW50
IGFsbG9jYXRpb25zOjAgbWF4aW11bSBhbGxvY2F0aW9uczo0DQp4YzogZGVidWc6IGh5cGVy
Y2FsbCBidWZmZXI6IGNhY2hlIGN1cnJlbnQgc2l6ZTo0DQp4YzogZGVidWc6IGh5cGVyY2Fs
bCBidWZmZXI6IGNhY2hlIGhpdHM6MjI2IG1pc3Nlczo0IHRvb2JpZzo3
--------------060804090401090207040608--

