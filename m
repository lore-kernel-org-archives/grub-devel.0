Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VmMEy-0006e0-0R
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2013 06:28:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1VmMEq-0006WL-9R
	for grub-devel@gnu.org; Fri, 29 Nov 2013 06:28:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1VmMEk-0003PH-0I
	for grub-devel@gnu.org; Fri, 29 Nov 2013 06:28:00 -0500
Received: from mail-bk0-f54.google.com ([209.85.214.54]:62198)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fabio.fantoni@m2r.biz>) id 1VmMEj-0003PC-N6
	for grub-devel@gnu.org; Fri, 29 Nov 2013 06:27:53 -0500
Received: by mail-bk0-f54.google.com with SMTP id v16so4319822bkz.27
	for <grub-devel@gnu.org>; Fri, 29 Nov 2013 03:27:52 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:message-id:date:from:user-agent:mime-version:to
	:cc:subject:references:in-reply-to:content-type
	:content-transfer-encoding;
	bh=exh4Jjo++kqrW06FN5zRXtGwKC7upJdhYTUSTVIQDXU=;
	b=fxeZFWHSm578bEm7HwScq7XzVLvGdFeo+t0RZQaW/HOEHD3s7NmNun53stjicUGKEL
	iMJTzc3l4Ztaad8OWsq3QMmL6T7t/1OEyFM9YKgfPbZNQnBpDt/UfUeOVRwt+vcu8qWj
	4D3CuRNAzWp0q5ZXqaHhQbwPd++kx6ZZtpkiVPcxkmoImWFaSRmi9FMpHOrHK01Q3SOn
	e4t3olhXEr6O1JGSNXxA5bSITu3mQJniL6LKbdU1IXKK/XQIWqTaxC6Fqb0urIN75UtD
	xbOlH4cv5QXSPPp94PM8H9SEywwfPY0kCaoJ6Z5VpWimRdkqb64G4YMtHvlptQT+f5ZV
	SuJQ==
X-Gm-Message-State: ALoCoQlAFzzKxxfGvw72xuJqDURT/VPUdAkt0fHZB91MCNDvquNkXZVD/+3j1K3rDkFMvLMhtv28
X-Received: by 10.204.162.7 with SMTP id t7mr260948bkx.84.1385724472706;
	Fri, 29 Nov 2013 03:27:52 -0800 (PST)
Received: from [192.168.1.26] (ip-73-126.sn2.eutelia.it. [83.211.73.126])
	by mx.google.com with ESMTPSA id a4sm63189235bko.11.2013.11.29.03.27.51
	for <multiple recipients>
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Fri, 29 Nov 2013 03:27:52 -0800 (PST)
Message-ID: <52987A43.9070806@m2r.biz>
Date: Fri, 29 Nov 2013 12:28:03 +0100
From: Fabio Fantoni <fabio.fantoni@m2r.biz>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:24.0) Gecko/20100101 Thunderbird/24.1.1
MIME-Version: 1.0
To: =?UTF-8?B?VmxhZGltaXIgJ8+GLWNvZGVyL3BoY29kZXInIFNlcmJpbmVua28=?=
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] pvgrub2 is merged
References: <527EA084.6000706@gmail.com>	<20131110084753.540b0107@opensuse.site>	<alpine.DEB.2.00.1311131848160.27356@procyon.dur.ac.uk>	<5283DD8F.5080103@gmail.com>	<alpine.DEB.2.00.1311141213350.11266@procyon.dur.ac.uk>	<alpine.DEB.2.00.1311141657530.28334@procyon.dur.ac.uk>	<52850918.1040406@gmail.com>	<alpine.DEB.2.00.1311141835430.28334@procyon.dur.ac.uk>	<52851D28.1090905@gmail.com>	<52851D77.6060203@gmail.com>	<alpine.DEB.2.00.1311142058000.23922@procyon.dur.ac.uk>	<5285440B.2040301@gmail.com>	<5293733B.3090604@m2r.biz>	<alpine.DEB.2.00.1311251913210.16022@procyon.dur.ac.uk>	<5294E157.90708@m2r.biz>	<20131126221221.3fe316e3@opensuse.site>	<5295D867.9050306@m2r.biz>	<5295DCA0.2010805@gmail.com>	<529616EA.4000504@m2r.biz>	<529617B7.2020507@gmail.com>	<52961CD5.1040009@m2r.biz>
	<20131127213552.3120f5e5@opensuse.site>
	<52973FF8.7040502@m2r.biz> <52974D98.3090608@gmail.com>
	<5297508C.40607@m2r.biz>
In-Reply-To: <5297508C.40607@m2r.biz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.214.54
Cc: Andrey Borzenkov <arvidjaar@gmail.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	M A Young <m.a.young@durham.ac.uk>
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
X-List-Received-Date: Fri, 29 Nov 2013 11:28:06 -0000

Il 28/11/2013 15:17, Fabio Fantoni ha scritto:
> Il 28/11/2013 15:05, Vladimir 'φ-coder/phcoder' Serbinenko ha scritto:
>> On 28.11.2013 14:07, Fabio Fantoni wrote:
>>> Il 27/11/2013 18:35, Andrey Borzenkov ha scritto:
>>>> В Wed, 27 Nov 2013 17:24:53 +0100
>>>> Fabio Fantoni <fabio.fantoni@m2r.biz> пишет:
>>>>
>>>>> Il 27/11/2013 17:03, Vladimir 'φ-coder/phcoder' Serbinenko ha 
>>>>> scritto:
>>>>>> On 27.11.2013 16:59, Fabio Fantoni wrote:
>>>>>>> Il 27/11/2013 12:50, Vladimir 'φ-coder/phcoder' Serbinenko ha 
>>>>>>> scritto:
>>>>>>>> That pretty much explains what happened: you don't have any
>>>>>>>> /boot/grub2/grub.cfg and when looking for /boot/grub/grub.cfg GRUB
>>>>>>>> found
>>>>>>>> its own memdisk and fell into recursion. I'm not sure what should
>>>>>>>> be the
>>>>>>>> proper way to solve this recursion.
>>>> Yes, it was a bit naive on my side. Recursion in principle can be
>>>> stopped by using global variable, but search is limited to the first
>>>> match only anyway, so I guess it is not worth it.
>>>>
>>>>>>> Anyone know how to exclude memdisk from the search please?
>>>> Please look in grub2 sources at docs/osdetect.cfg. It implements
>>>> advanced run-time detection of possible bootable files from
>>>> various operating systems. It boils down to loop across all devices,
>>>> and of course you can either limit device names (like looking for hd*
>>>> only) or explicitly exclude known ones (like memdisk).
>>>>
>>>>> Is it possible to specify a different default grub.cfg path 
>>>>> (different
>>>>> from all other distributions) changing this command:
>>>>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -o pvgrub2.xen -O
>>>>> x86_64-xen -d grub-core/ boot/grub/grub.cfg
>>>>> Is it hardcoded as /boot/grub/grub.cfg for grub memdisk or can be 
>>>>> set?
>>>>>
>>>> Not really. Currently the situation is
>>>>
>>>> - grub-mkstandalone hardcodes $prefix as (memdisk)/boot/grub
>>>> - after launch grub unconditionally starts "normal" module if at all
>>>>     possible
>>>> - normal module always tries to load and execute $prefix/grub.cfg 
>>>> if no
>>>>     explicit configuration file name is given as argument
>>>>
>>>> But I think that using osdetect.cfg or something based on this idea
>>>> won't require changing defaults at all.
>>> Thanks for your reply.
>>>
>>> I did this script that is working about finding and include the 
>>> grub.cfg
>>> of pv domUs with many cases:
>>>
>>> cat > boot/grub/grub.cfg <<EOF
>>> insmod lvm
>>> insmod ext2
>>> insmod part_msdos
>>> insmod part_gpt
>>> insmod btrfs
>>>
>>> insmod regexp
>>> for dev in (*); do
>>>      # $device: parenthesis removed from $dev
>>>      regexp -s device '\((.*)\)' $dev
>>>      set root=$device
>>>      for file in /boot/vmlinuz-* /boot/linux-*; do
>>>          if test -f $file; then
>>>              set saved_root=$root
>>>          fi
>>>      done
>>> done
>>> set root=$saved_root
>>>
>>> if test -f /boot/grub2/grub.cfg ; then
>>>      configfile /boot/grub2/grub.cfg
>>> elif test -f /boot/grub/grub.cfg ; then
>>>      configfile /boot/grub/grub.cfg
>>> fi
>>> EOF
>>>
>>> @xen developer: Are there other modules to insert for other partitions
>>> or file systems, other grub cfg path for other distributions or other
>>> kernel type to search that support xen pv domUs?
>>> I think is good do and post complete pvgrub2 cfg that support all pv 
>>> domUs.
>>>
>>> @xen and grub developer: I'm still unable to boot any entry of Sid pv
>>> domU using official kernel:
>>> xl -vvv create -c /etc/xen/sid.cfg
>>> ...
>>> Caricamento Linux 3.11-1-amd64...
>>> Caricamento ramdisk iniziale...
>>> xc: debug: hypercall buffer: total allocations:247 total releases:247
>>> xc: debug: hypercall buffer: current allocations:0 maximum 
>>> allocations:4
>>> xc: debug: hypercall buffer: cache current size:4
>>> xc: debug: hypercall buffer: cache hits:236 misses:4 toobig:7
>>>
>>> Any ideas?
>>>
>> Ah I forgot: you need to "insmod xzio" since debian ones are compressed.
>>> If you need more tests/informations tell me and I'll post them.
>>>
>>> Thanks for any reply.
>>>
>>
>
> Thanks for reply, in the meantime I rebuilt updated grub2 from git 
> (commit    b67422d33de8eee83700db534a45b2ac5e5ed67a)  and there is a 
> regression from build of some days ago (I don't remember the exact 
> commit, probably was of 24 or 25 november).
> Fails on script I posted on previous mail showing some errors:
>> kern/dl.c:619: module name: test
>> kern/dl.c:620: init function: 0x3f5abdd4
>> error: two arguments expected.
>> commands/wildcard.c:164: Regexp is ^vmlinuz-.*$
>> commands/wildcard.c:164: Regexp is ^linux-.*$
>> error: two arguments expected.
>> commands/wildcard.c:164: Regexp is ^vmlinuz-.*$
>> commands/wildcard.c:164: Regexp is ^linux-.*$
>> error: two arguments expected.
>> commands/wildcard.c:164: Regexp is ^vmlinuz-.*$
>> commands/wildcard.c:164: Regexp is ^linux-.*$
>
> Full log with debug on attachment.
>

I updated git to commit 69ca97c820a623f85baf2db1627e19bef9c24e44 and the 
regression persist.

About Sid boot adding "insmod xzio" not solve the problem.
Can you give me details of your working cases?

Thanks for any reply and sorry for my bad english.

