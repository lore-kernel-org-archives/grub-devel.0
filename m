Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1coiYY-0006qc-HT
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 23:27:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1coiYS-0006jk-6q
	for grub-devel@gnu.org; Thu, 16 Mar 2017 23:27:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1coiYN-0002dN-Ai
	for grub-devel@gnu.org; Thu, 16 Mar 2017 23:27:52 -0400
Received: from mail-lf0-x236.google.com ([2a00:1450:4010:c07::236]:33704)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1coiYN-0002cp-2q
	for grub-devel@gnu.org; Thu, 16 Mar 2017 23:27:47 -0400
Received: by mail-lf0-x236.google.com with SMTP id a6so28042414lfa.0
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 20:27:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=4n6ofKR4UAhkci6Y8fg7Ner2MRRyf3xzj97QuDMSENk=;
	b=noFCB5EwTvYzGjMIn8zmKnmENFquqpdcdUty/COLXvsmz4cPEIvVV+eIib4vi3U6D7
	KFmxVKFBs8RXyidYCY9qSw+XMBG5FDghLrF4iLTpbl8yaSM0NfSCs0jB/Ia5hXYnFVwe
	OnGQhoJws1JKAlj70Ozlf8Cth1F5e3VcBn65BgCoKBibHrt6rHJQAK2vAu+V4tSbnQpe
	yrqgEWrF2GZMfgwn7bdwdt3fYHNO0EWY23KfwsScjZ+eqPTpN8Fv/YKAfd4vRRB35WcE
	7TvhlwfmA1P1uCVWYjWksQGVKFddksc3G6JNsguGTbMcFLJFyO8KGg1+t3eVt67QgMz2
	9eZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=4n6ofKR4UAhkci6Y8fg7Ner2MRRyf3xzj97QuDMSENk=;
	b=jC920okSPqocU7ULDbuUsj+X87D7rjaNqU3P7WEGk6+ao2y+hmK1JTQbZqJGFfTctm
	aYYWJNDzP/F4UHraVsUuVeQcaG6W5IsZpOl+6GjwUL/lK8kBt9b80L6r69OzZhFttSGn
	zLN4HpyD5OGWTNMzBXfe3DP6MokY0/kz6m0H/a+bJefG4bJZfyhqw6f70oboQlp4vauu
	LkumV2DTiW2zNJohtkBAXb8ii4yBSfVFcJTx/F1045kRxmpq+U9VUCMQUi2/rfWqlxOS
	SX/iPXpTpVpCbQwmKDvIieRHcRpZqIRemmMdifw+NS2uW+5v/GOXG5rKDinBJX/PlbDo
	vxgg==
X-Gm-Message-State: AFeK/H0gQH1gLJho592Ju14axAvVFBpEkcoE51BbqY71HLLOtSFTZr7HgVGWjY1UWWSURA==
X-Received: by 10.46.14.1 with SMTP id 1mr4181706ljo.60.1489721265228;
	Thu, 16 Mar 2017 20:27:45 -0700 (PDT)
Received: from [192.168.1.6] (ppp109-252-90-38.pppoe.spdop.ru. [109.252.90.38])
	by smtp.gmail.com with ESMTPSA id g4sm1237213lji.35.2017.03.16.20.27.44
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 16 Mar 2017 20:27:44 -0700 (PDT)
Subject: Re: cbfsdisk not found
To: grub-devel@gnu.org
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <46048ffe-91ee-0768-d629-f7093d8ab930@gmail.com>
Date: Fri, 17 Mar 2017 06:27:43 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c07::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 17 Mar 2017 03:27:56 -0000

16.03.2017 22:43, Gailu Singh пишет:
>>> Try insmod cbfs
> 
>>
> Trieed, it does not help. BTW cbfs is already included in my grub elf image
> so I don't think I need to do insmod.
> 
> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
> default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
> --install-modules='linux search configfile normal cbtime cbls memrw iorw
> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs
> afs bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs
> minix minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc
> procfs reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs
> password_pbkdf2 ' --fonts= --themes= --locales= -d grub-core/
> /boot/grub/grub.cfg=./coreboot.cfg
> 
> This must be something else. AFAIK memdisk itself resides in CBFS,
> Strangely ls comman shows memdisk but not cbfsdisk
> 

This implies that cbfs address fails validation. Do not include cbfs in
image, boot and run

set debug=cbfs
insmod cbfs

What address it prints?

> 
> On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> 
>>
>>
>> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>>
>>> Hi Experts,
>>>
>>> I am using grub2 with coreboot and configured with --with-platform=coreboot.
>>>
>>>
>>> I am able to load grub2 from coreboot. However when I run ls command, I
>>> do not see cbfsdisk. ls only shows
>>>
>>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>>>
>>> I have added file in the cbfs as follows and need to access it but when I
>>> try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
>>>
>>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n myfile
>>> -t raw
>>>
>>> Any idea how to access myfile on cbfsdisk?
>>>
>> Try insmod cbfs
>>
>>>
>>> Thanks.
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
>>
>>
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 


