Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cosCo-00019R-9v
	for mharc-grub-devel@gnu.org; Fri, 17 Mar 2017 09:46:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60795)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cosCl-00018v-Ed
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:46:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1cosCk-000302-0d
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:46:07 -0400
Received: from mail-qt0-x231.google.com ([2607:f8b0:400d:c0d::231]:36171)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1cosCj-0002yt-OJ
	for grub-devel@gnu.org; Fri, 17 Mar 2017 09:46:05 -0400
Received: by mail-qt0-x231.google.com with SMTP id r45so62694399qte.3
	for <grub-devel@gnu.org>; Fri, 17 Mar 2017 06:46:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=zhJ7zcacfSxTLM4RHNIOvAm+5NkqS+9gTliytZwALDM=;
	b=qRtenje0gYpmu8KsDzhWL3ianmMlU2VTJndnciddAfmdWNKCRBBKbJenqjImQe0JyC
	lFRm9DuGEdusxxtrFRnGiyjRdYZRx+us+fs5/BleCsey+7MfFySKQupg0V30grwi4wPY
	tpUUhJCl/Wi1qPleWm3Wxgb5u84EkNNx5PXDzZSML/rtZlodgCDf8rYqosl7Wd6BSEV1
	C2zqgulfzI9/70MAfRrjIXtx09CCAUjq3BtG4eloSOYinV7fxyK1jmop7a5077hAszKp
	KC+7vjbW8fGPQy0fpbSUT9d6Z4nmbcCzIS00vYlaolsDFkjrGFy37+Ne2Hl3IoHbpeBp
	cFWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=zhJ7zcacfSxTLM4RHNIOvAm+5NkqS+9gTliytZwALDM=;
	b=oCX1N+iIZHJ5Etiq0S9EPKbBsABXKP75iTqm7jgT9pSSUq/49Y33T0+7fhH6UwFbOB
	+zJ/uae5kGd33yV126iLM96qeiLA2UtSvd0Tqa9w5FbPa9oPfts7L77atFRWsFXvM+9I
	qsje3stc2B2oem2lLkYqj62PD6L/DJoQHYoKa0XWqiyt66hVrFNamIu5Hrz7OdsJpiVx
	SNmysjuhqQ91G6DLLTE3Eei5xdZfzl8tcqkPo1qYlf9Yprc+9ZM5ZSNFUG9fqeV9JZXV
	3LJrCjymCKIIljNFey41lw2cY88cENSqIkqheh4o9xi7nJ1m7RXFGXM71rYqfrQju7O/
	bg1w==
X-Gm-Message-State: AFeK/H2Q635u3xjeipdF/iBxzjIFca54NaniUX9wTXj2PIzDLWciXoHCOgwol3XEKN5yDqgF8zwJSvBEAjEZqQ==
X-Received: by 10.200.49.129 with SMTP id h1mr13433343qte.277.1489758364805;
	Fri, 17 Mar 2017 06:46:04 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.200.41.131 with HTTP; Fri, 17 Mar 2017 06:46:04 -0700 (PDT)
In-Reply-To: <CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
References: <CAOifn+3JbejQo8i0-tBv2yrpy3DD1Y3hAxqLsed1WpHB+_2f9A@mail.gmail.com>
	<CAEaD8JNXAbrPxBVOfTY_f49L5ZmpFVP9N4oqF29j_1wM0=4+KA@mail.gmail.com>
	<CAOifn+3Q-89ZgVpU2kYoss3f1jvQ4_yE_1bLSqs3mJpLNVrYDw@mail.gmail.com>
	<CAEaD8JMus+jtMZmpc1zwjt-EeTOfQpdkyFXwR4bM0_YWRzk6nA@mail.gmail.com>
	<CAOifn+0nZHmqv1J03kw_SV6iBuYEj=vKMuwW8WbT6x1XADPnFA@mail.gmail.com>
	<CAEaD8JNh9KX53NsWixVYbQD-2DXbmEB6dnjBf34585NpF_nSGg@mail.gmail.com>
	<CAOifn+3VAAcYjRK-H7MrEMaG7Vnuas=JzR7CCaCYTBZpN9usYA@mail.gmail.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Date: Fri, 17 Mar 2017 16:46:04 +0300
Message-ID: <CAA91j0UpL5386K=PxxLvL5n9QLfjKLtdTa1YiiaT0-QSHxdRhQ@mail.gmail.com>
Subject: Re: cbfsdisk not found
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400d:c0d::231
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
X-List-Received-Date: Fri, 17 Mar 2017 13:46:08 -0000

On Fri, Mar 17, 2017 at 4:24 PM, Gailu Singh <gailu96@gmail.com> wrote:
> @Vladimir
> I do not have serial console (board has memory mapped uart not support in
> grub) to capture memory details. Also on graphics console I can not give
> commands from usb keyboard to  dump memory because USB port on board are 3.0
> and USB 3.0 is not supported in Grub. Any other thing I could try?
>
> @Andrei
> What is the expected address supposed to be printed for successful
> identification of CBFS.
>

GRUB reads 4 bytes at offset 0xffffffc0. All ones likely means that
this address simply is not valid.

According to https://github.com/mrnuke/coreboot/blob/master/documentation/cbfs.txt,
"A pointer to the location of the header will be located at offset -4
from the end of the ROM. This translates to address 0xFFFFFFFC on a
normal x86 system." Any chance ROM is mapped somewhere else in your
case?

> I am building coreboot image myself and stitching with other intel firmware
> as documented by Intel.
>
> On Fri, Mar 17, 2017 at 12:45 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
>>
>>
>>
>> On Thu, Mar 16, 2017, 22:30 Gailu Singh <gailu96@gmail.com> wrote:
>>>
>>> Please find coreboot image attached. Zipped it to reduce size
>>
>> This image is actually fine and is read correctly by fstest. Apparently
>> for some reason reading image at the end of 4GiB doesn't work. Can you try
>> dumping last 8M before 4G mark from /dev/mem ?
>>>
>>>
>>> On Fri, Mar 17, 2017 at 1:19 AM, Vladimir 'phcoder' Serbinenko
>>> <phcoder@gmail.com> wrote:
>>>>
>>>>
>>>>
>>>> On Thu, Mar 16, 2017, 12:43 Gailu Singh <gailu96@gmail.com> wrote:
>>>>>
>>>>> >>Try insmod cbfs
>>>>>
>>>>>
>>>>> Trieed, it does not help. BTW cbfs is already included in my grub elf
>>>>> image so I don't think I need to do insmod.
>>>>>
>>>>> ./grub-mkstandalone --grub-mkimage=./grub-mkimage -O i386-coreboot -o
>>>>> default_payload.elf --modules='ls ahci pata ehci uhci ohci usb_keyboard
>>>>> usbms part_msdos ext2 fat at_keyboard part_gpt usbserial_usbdebug cbfs'
>>>>> --install-modules='linux search configfile normal cbtime cbls memrw iorw
>>>>> minicmd lsmmap lspci halt reboot hexdump pcidump regexp setpci lsacpi chain
>>>>> test serial multiboot cbmemc linux16 gzio echo help syslinuxcfg xnu affs afs
>>>>> bfs btrfs cbfs cpio cpio_be exfat ext2 fat hfs hfsplus iso9660 jfs minix
>>>>> minix2 minix2_be minix3 minix3_be minix_be newc nilfs2 ntfs odc procfs
>>>>> reiserfs romfs sfs squash4 tar udf ufs1 ufs1_be ufs2 xfs zfs password_pbkdf2
>>>>> ' --fonts= --themes= --locales= -d grub-core/
>>>>> /boot/grub/grub.cfg=./coreboot.cfg
>>>>>
>>>>> This must be something else. AFAIK memdisk itself resides in CBFS,
>>>>> Strangely ls comman shows memdisk but not cbfsdisk
>>>>
>>>> Please share your coreboot image.
>>>>>
>>>>>
>>>>>
>>>>> On Fri, Mar 17, 2017 at 12:52 AM, Vladimir 'phcoder' Serbinenko
>>>>> <phcoder@gmail.com> wrote:
>>>>>>
>>>>>>
>>>>>>
>>>>>> On Thu, Mar 16, 2017, 12:18 Gailu Singh <gailu96@gmail.com> wrote:
>>>>>>>
>>>>>>> Hi Experts,
>>>>>>>
>>>>>>> I am using grub2 with coreboot and configured with
>>>>>>> --with-platform=coreboot.
>>>>>>>
>>>>>>> I am able to load grub2 from coreboot. However when I run ls command,
>>>>>>> I do not see cbfsdisk. ls only shows
>>>>>>>
>>>>>>> (memdisk) (ahci0) (ahci0,msdos1) (ahci0,msdos2)
>>>>>>>
>>>>>>> I have added file in the cbfs as follows and need to access it but
>>>>>>> when I try (cbfsdisk)/myfile I get error disk 'cbfsdisk' not found.
>>>>>>>
>>>>>>> build/util/cbfstool/cbfstool build/coreboot.rom add -f myfile -n
>>>>>>> myfile -t raw
>>>>>>>
>>>>>>> Any idea how to access myfile on cbfsdisk?
>>>>>>
>>>>>> Try insmod cbfs
>>>>>>>
>>>>>>>
>>>>>>> Thanks.
>>>>>>> _______________________________________________
>>>>>>> Grub-devel mailing list
>>>>>>> Grub-devel@gnu.org
>>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>
>>>>>>
>>>>>> _______________________________________________
>>>>>> Grub-devel mailing list
>>>>>> Grub-devel@gnu.org
>>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>>>
>>>>>
>>>>> _______________________________________________
>>>>> Grub-devel mailing list
>>>>> Grub-devel@gnu.org
>>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>>
>>>> _______________________________________________
>>>> Grub-devel mailing list
>>>> Grub-devel@gnu.org
>>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>>>
>>>
>>> _______________________________________________
>>> Grub-devel mailing list
>>> Grub-devel@gnu.org
>>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

