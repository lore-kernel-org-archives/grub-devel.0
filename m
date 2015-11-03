Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ztf4B-0001G4-8K
	for mharc-grub-devel@gnu.org; Tue, 03 Nov 2015 12:08:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ztf48-0001Fe-U1
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:08:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ztf44-0002ZO-Q0
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:08:12 -0500
Received: from mail-lf0-x232.google.com ([2a00:1450:4010:c07::232]:35438)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Ztf44-0002Z2-J1
	for grub-devel@gnu.org; Tue, 03 Nov 2015 12:08:08 -0500
Received: by lfbn126 with SMTP id n126so25671505lfb.2
	for <grub-devel@gnu.org>; Tue, 03 Nov 2015 09:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-type:content-transfer-encoding;
	bh=RCs3Gs8BqBh+YPppFjO0aCRF5noarFPFGJ7RhCT9hPQ=;
	b=wKRKD/rsfX4mnUr36lB5GxvjsGoMBvMSlqXiss/n6wsFnyVyNXMCkolXVrYSEzEcBI
	qtbo3RK/cXciOQB6EtWg0rvo1RHR1ute9M2iYse+MM8OAl05HejzHHl4KWKdtLa0Xh38
	fBG8I9gvAZEyGugoL+7Jodc50vVLhE4mzJv0bqWWty5DoOysr3ygyfWIDwrT9CBreAIM
	Z2wENFmosJ8Nn6c2rn/wVRrSHAObytsp+cDqQ+QYSmDNqMmlnX3l2LYJzpnDBga0R5s9
	P/cbBVU4cGpuVf7HRdelJVDSFhZoaq/QuxZeziPDGke9ti+m0jUhXWmbFNo+HVl3eJ1K
	eCng==
X-Received: by 10.112.166.102 with SMTP id zf6mr13606441lbb.124.1446570487749; 
	Tue, 03 Nov 2015 09:08:07 -0800 (PST)
Received: from [192.168.1.41] (ppp91-76-25-247.pppoe.mtu-net.ru.
	[91.76.25.247]) by smtp.gmail.com with ESMTPSA id
	n198sm1001932lfn.12.2015.11.03.09.08.06
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 03 Nov 2015 09:08:06 -0800 (PST)
Subject: Re: Dell Dimension 8300 reboots when grub2 cbfs module is loaded
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <56362757.3070801@gmail.com>
	<CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <5638E9F5.3030403@gmail.com>
Date: Tue, 3 Nov 2015 20:08:05 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <CAEaD8JOeDFNDo7-BpuN_TDJRybKhOyiymv4v_OUxGg4ykWo6vQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c07::232
Cc: coreboot <coreboot@coreboot.org>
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
X-List-Received-Date: Tue, 03 Nov 2015 17:08:14 -0000

03.11.2015 19:28, Vladimir 'phcoder' Serbinenko пишет:
> The code itself looks good but I'd like more details. Reading 0xffffffff
> shouldn't cause reboot. Why does it?

That I do not know nor do I have access to system in question myself. I 
sent user patch that modified validate_header to do each comparison as 
individual statement and did line by line debug print (fortunately it 
was possible to connect serial port and capture output) and the last 
line printed was immediately before the very first

head->magic == grub_cpu_to_be32_compile_time (CBFS_HEADER_MAGIC

I suppose reading *one* byte from 0xffffffff should not cause issues but 
here we are reading 4 bytes which are beyond 0xffffffff. Who knows what 
memory controller in this system does in this case.

> Le 1 nov. 2015 3:53 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a écrit :
>
>> I was debugging problem reported by user on Dell Dimension 8300 - it
>> rebooted when doing "ls -l". It turned out, the problem was triggered by
>> loading cbfs which probed for header. System has 2GB memory, and attempt to
>> read from address 0xffffffff caused instant reboot. 0xffffffff was returned
>> by read from non-existing address 0xfffffffc.
>>
>> The proof of concept patch below avoids it, but I wonder what the proper
>> fix is.
>>
>> diff --git a/grub-core/fs/cbfs.c b/grub-core/fs/cbfs.c
>> index a34eb88..a5a2fde 100644
>> --- a/grub-core/fs/cbfs.c
>> +++ b/grub-core/fs/cbfs.c
>> @@ -344,8 +344,9 @@ init_cbfsdisk (void)
>>
>>     ptr = *(grub_uint32_t *) 0xfffffffc;
>>     head = (struct cbfs_header *) (grub_addr_t) ptr;
>> +  grub_dprintf ("cbfs", "head=%p\n", head);
>>
>> -  if (!validate_head (head))
>> +  if (0xffffffff - ptr < sizeof (*head) || !validate_head (head))
>>       return;
>>
>>     cbfsdisk_size = ALIGN_UP (grub_be_to_cpu32 (head->romsize),
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


