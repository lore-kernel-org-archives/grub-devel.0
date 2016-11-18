Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7nY8-0004cT-CC
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2016 13:06:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55591)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c7nY6-0004cM-Eo
	for grub-devel@gnu.org; Fri, 18 Nov 2016 13:06:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c7nY2-0002A6-6w
	for grub-devel@gnu.org; Fri, 18 Nov 2016 13:06:06 -0500
Received: from mail-oi0-x244.google.com ([2607:f8b0:4003:c06::244]:33367)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1c7nY1-00029w-W9
	for grub-devel@gnu.org; Fri, 18 Nov 2016 13:06:02 -0500
Received: by mail-oi0-x244.google.com with SMTP id f201so8482638oib.0
	for <grub-devel@gnu.org>; Fri, 18 Nov 2016 10:06:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=E4R5PMlnov9CfYYjD3y42ULnee/63qIRstyxVAq0X1Q=;
	b=AVI8lI806i4T5YFN2LJ2r08jU1zSwZc4fBjDdzIaD/hLT/Hd9AgbKgVkZ9RhXl4Jpf
	IU3pohIwzLMVLgjbURqneORS4pabNm3c7uX28pb/vxnvRabImsZul3xEi8jiNWuHCLHi
	Whi/oUE5+g3y438zCvDsx5n3hz7iJA3Tnwc29K+tltunOcrV9kcrGiKgz1bUvst1o4mA
	AzW6fTDZAn1/u51Y2oiBD3LPQt8o7D/aWfTjKUJdvn8Pg7MSWTAi1BFEB+Vp3iY0c2DS
	xVRAOZ44vML016KgIykMem2C5rf71DqwfoTn/SnjodRuqqrb/d96mG7gTN1Ymy2BWMkz
	X+2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=E4R5PMlnov9CfYYjD3y42ULnee/63qIRstyxVAq0X1Q=;
	b=R9vhItAgApMgUO6sLrV5jZOkBqN0LdP0OlhvQBa8eZhAHLxksXvcsqbtk/FsKOhiHG
	9sBy0TwQBn9VB+PejTEHJSIAn981AlCRoiaEFjK/OYiwdJkECkvY5bpkdyRMeC/lSQqZ
	9Qa8CFFHtsXAuDPac8CI0UyEkRWPb8+OWRNr07qToillK0dGvsFS7r0N/vqT6xukr/eL
	Bg8z9GvUi4HCJKTb27i/7llpUxOgTUgPqax4t1xyLX9TZY2EWuSyn5b/M5IvyKuQngr1
	Z02M5F9vZX1SqkWa7YC7tMD/Rz4D0Z1+z4+ErvOJFWiRwAN5wQtC7E/M49TCcBB7yEva
	ku3g==
X-Gm-Message-State: AKaTC01Z+e0EdVx5+f+5RZ84dygJPQyc59/nWQld/LaI+2dX+iCIF7Ev4MM/LOCf9BVvRMfUn9/Xgoe89hkWuQ==
X-Received: by 10.157.44.38 with SMTP id f35mr661948otb.192.1479492360984;
	Fri, 18 Nov 2016 10:06:00 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.68.52 with HTTP; Fri, 18 Nov 2016 10:06:00 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:dca5:6141:120e:c852]
In-Reply-To: <3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
	<CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
	<3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Fri, 18 Nov 2016 11:06:00 -0700
Message-ID: <CAANLjFpLuJVttcK+ZYr_6NS3KvH2=Vd1zbw06JBe_Z=TPc6DGQ@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::244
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
X-List-Received-Date: Fri, 18 Nov 2016 18:06:07 -0000

On Fri, Nov 18, 2016 at 10:31 AM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> 18.11.2016 19:49, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Based on debug info, GRUB is requesting to read the end of the drive
>> to read the mdadm 1.0 superblock and gets the following message:
>>
>> kern/disk.c:421: Read out of range: sector 0x27fffffc8 (attempt to
>> read or write outside of disk 'hd0').
>>
>
> Is MD RAID on whole disk or partition? What partition label - MBR or
> GPT? Could you post fdisk -l from Linux (if your fdisk does not support
> GPT, use "gdisk -l /dev/sdX")?

# gdisk -l /dev/sda
GPT fdisk (gdisk) version 1.0.1

Partition table scan:
 MBR: protective
 BSD: not present
 APM: not present
 GPT: present

Found valid GPT with protective MBR; using GPT.
Disk /dev/sda: 10737418240 sectors, 5.0 TiB
Logical sector size: 512 bytes
Disk identifier (GUID): 939F7AAD-AADD-481D-8896-DA0B4033C70C
Partition table holds up to 128 entries
First usable sector is 2048, last usable sector is 10737418206
Partitions will be aligned on 2048-sector boundaries
Total free space is 0 sectors (0 bytes)

Number  Start (sector)    End (sector)  Size       Code  Name
  1            2048            4095   1024.0 KiB  EF02
  2            4096     10737418206   5.0 TiB     FD00

partition # is a mdadm RAID 1 member partitioned as follows...

# sgdisk -l /dev/md123
# parted /dev/md123 print free
Model: Linux Software RAID Array (md)
Disk /dev/md123: 5497GB
Sector size (logical/physical): 512B/512B
Partition Table: gpt
Disk Flags:

Number  Start   End     Size    File system     Name  Flags
       17.4kB  1049kB  1031kB  Free Space
1      1049kB  2097kB  1049kB                        bios_grub
2      2097kB  5371MB  5369MB  linux-swap(v1)
3      5371MB  6371MB  1000MB  ext2
4      6371MB  5497GB  5491GB  ext4
       5497GB  5497GB  966kB   Free Space

/dev/sdb is partitioned identically to /dev/sda

>
>> My understanding is that BIOS can only access 2TB of disk so this
>> makes sense. This patch turns this error from fatal in detecting mdadm
>> RAID arrays into a non-critical error so that other versions of
>> metadata can still be checked. Where I was running into the problem
>> was that we have a 5TB disk with mdadm metadata version 1.2 and we
>> could not get the md/0 to show up in GRUB because after the error, it
>> never tried to check the other mdadm metadata versions. Once this
>> patch was in place, the md/0 showed up and we were able to boot the
>> box because /boot on the mdadm RAID was below the 2TB BIOS limit.
>>
>> mdadm metadata 1.0 superblock is located 8-12KB from the end of the disk
>> mdadm metadata 1.1 superblock is located at sector 0 of the disk/partiti=
on
>> mdadm metadata 1.2 superblock is located at sector 8 of the disk/partiti=
on
>>
>> The loop was
>> for i=3D0; i<3; i++{
>>   check for the metadata
>>   if error {
>>     return NULL
>>   }
>>   return superblock info
>> }
>>
>> So if an error occurs when checking one type of metadata, it does not
>> try the other types to see if they exist. This patch fixes that.
>>
>> I hope that clears things up, let me know if you have additional questio=
ns.
>> ----------------
>> Robert LeBlanc
>> PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1
>>
>>
>> On Thu, Nov 17, 2016 at 9:16 PM, Andrei Borzenkov <arvidjaar@gmail.com> =
wrote:
>>> 17.11.2016 23:09, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>> When a mdadm RAID array is on a drive larger than 2TB, the array is no=
t
>>>> able to be detected and as such even if the array has a partition that
>>>> holds /boot under the 2TB limit, it is unable to boot the machine. Thi=
s
>>>> is caused by metadata 1.0 being tested first which allocates the
>>>> superblock at the end of the device. When it tries to access the end o=
f
>>>> the device it throws an error and the code returns without trying to
>>>
>>> Why read returns error here and how it is related to device size?
>>>
>>>> find the superblock at other locations (metadata 1.1 and 1.2). This
>>>> patch changes the error to not be fatal and allow for the checking for
>>>> the other metadata versions and allowing the machine to boot as long a=
s
>>>> /boot is under the 2TB BIOS limit. This won't cause issues with 1.0
>>>> metadata because GRUB is able to read the partitions from the front of
>>>> the drive/partition without having to determine the data offset, since
>>>> the data for metadata 1.0 starts at sector 0.
>>>>
>>>> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
>>>> ---
>>>>  grub-core/disk/mdraid1x_linux.c | 2 +-
>>>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>>>
>>>> diff --git a/grub-core/disk/mdraid1x_linux.c b/grub-core/disk/mdraid1x=
_linux.c
>>>> index 7cc80d3..cc7350c 100644
>>>> --- a/grub-core/disk/mdraid1x_linux.c
>>>> +++ b/grub-core/disk/mdraid1x_linux.c
>>>> @@ -148,7 +148,7 @@ grub_mdraid_detect (grub_disk_t disk,
>>>>
>>>>        if (grub_disk_read (disk, sector, 0, sizeof (struct grub_raid_s=
uper_1x),
>>>>                         &sb))
>>>> -     return NULL;
>>>> +     continue;
>>>>
>>>>        if (sb.magic !=3D grub_cpu_to_le32_compile_time (SB_MAGIC)
>>>>         || grub_le_to_cpu64 (sb.super_offset) !=3D sector)
>>>>
>>>
>

----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

