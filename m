Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7mMZ-00069t-Cl
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2016 11:50:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51129)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c7mMU-00067c-Oj
	for grub-devel@gnu.org; Fri, 18 Nov 2016 11:50:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c7mMT-0008Fc-NW
	for grub-devel@gnu.org; Fri, 18 Nov 2016 11:50:02 -0500
Received: from mail-oi0-x244.google.com ([2607:f8b0:4003:c06::244]:32881)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1c7mMT-0008FO-Hv
	for grub-devel@gnu.org; Fri, 18 Nov 2016 11:50:01 -0500
Received: by mail-oi0-x244.google.com with SMTP id f201so8048542oib.0
	for <grub-devel@gnu.org>; Fri, 18 Nov 2016 08:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=OCSzdUniVxkAkdrCFlELZH+5DcRdIEl7qameWJ9W4GE=;
	b=knaiqKFjIuuenLdCgc9t+y0ceHH3HTSbE5cQfNJ81Rea8oqiW0LciKQD/DB61ouoIV
	KOSx4zXsTpVJ8UgpgyM869ELY/NCxIsDD9LTyszXxqqPEu+hDfD44wKDp73LLoOQzc6Y
	cWi25NvsiLQEGaI385rXj5Gcw6Uov6AEZSsZ1YON2DpQq8HPtq5irfrfnOHeUzvfFo78
	TWwJbEKoWkjOU+eTMaV646shoJ81Gg/LC+qfI+1AeUPX4oJaY/8c50lFIrMxlo8nISef
	6QOLfS7GP2czetNSm5ezgCRH+4VhprnrY1RtY4vklj99p7MKKqtk1BGZsKGQ8DAhaJW1
	glXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=OCSzdUniVxkAkdrCFlELZH+5DcRdIEl7qameWJ9W4GE=;
	b=NfDTk5zfhQuAg7LbDiAr3b2+MaDbRs6koAS2XJxGJNoO1Z8wwl2AwWRqLnkrW9wm2U
	u42mk7V8/68f72Ghg+1j318+0aQaF9iTgWC2GnoV2k+Gk+0r5cMx3esNqQBVBU24F7+y
	jI5vwttEFZaF5Y4e9JYKM1UEpqsEi3VOLr+TAe72oQdXN5yfDqEum5phKo1jESMmXE3A
	53Qv5+nggQtgjKB17313wHCYsMtee6EX4UOu3HQL8ZWyxlgHh0XTtY5i29WTlZfqnIgq
	ucOMAr335nQCZ510n1dpJRqAQv3CTx4gBntCX8LYDyWQ92C0p6P+XUwVchk3G/3mIWXq
	lYVQ==
X-Gm-Message-State: AKaTC00CjJAcnEeCFgLiikOkU/VbZDmSJFWmpGWcyvT23o/KBpnO1a/LM1vpKbLkfm106J761/4BW8sOxkTm4g==
X-Received: by 10.202.217.132 with SMTP id q126mr445236oig.162.1479487799423; 
	Fri, 18 Nov 2016 08:49:59 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.68.52 with HTTP; Fri, 18 Nov 2016 08:49:59 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:dca5:6141:120e:c852]
In-Reply-To: <d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Fri, 18 Nov 2016 09:49:59 -0700
Message-ID: <CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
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
X-List-Received-Date: Fri, 18 Nov 2016 16:50:05 -0000

Based on debug info, GRUB is requesting to read the end of the drive
to read the mdadm 1.0 superblock and gets the following message:

kern/disk.c:421: Read out of range: sector 0x27fffffc8 (attempt to
read or write outside of disk 'hd0').

My understanding is that BIOS can only access 2TB of disk so this
makes sense. This patch turns this error from fatal in detecting mdadm
RAID arrays into a non-critical error so that other versions of
metadata can still be checked. Where I was running into the problem
was that we have a 5TB disk with mdadm metadata version 1.2 and we
could not get the md/0 to show up in GRUB because after the error, it
never tried to check the other mdadm metadata versions. Once this
patch was in place, the md/0 showed up and we were able to boot the
box because /boot on the mdadm RAID was below the 2TB BIOS limit.

mdadm metadata 1.0 superblock is located 8-12KB from the end of the disk
mdadm metadata 1.1 superblock is located at sector 0 of the disk/partition
mdadm metadata 1.2 superblock is located at sector 8 of the disk/partition

The loop was
for i=3D0; i<3; i++{
  check for the metadata
  if error {
    return NULL
  }
  return superblock info
}

So if an error occurs when checking one type of metadata, it does not
try the other types to see if they exist. This patch fixes that.

I hope that clears things up, let me know if you have additional questions.
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Thu, Nov 17, 2016 at 9:16 PM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 17.11.2016 23:09, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> When a mdadm RAID array is on a drive larger than 2TB, the array is not
>> able to be detected and as such even if the array has a partition that
>> holds /boot under the 2TB limit, it is unable to boot the machine. This
>> is caused by metadata 1.0 being tested first which allocates the
>> superblock at the end of the device. When it tries to access the end of
>> the device it throws an error and the code returns without trying to
>
> Why read returns error here and how it is related to device size?
>
>> find the superblock at other locations (metadata 1.1 and 1.2). This
>> patch changes the error to not be fatal and allow for the checking for
>> the other metadata versions and allowing the machine to boot as long as
>> /boot is under the 2TB BIOS limit. This won't cause issues with 1.0
>> metadata because GRUB is able to read the partitions from the front of
>> the drive/partition without having to determine the data offset, since
>> the data for metadata 1.0 starts at sector 0.
>>
>> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
>> ---
>>  grub-core/disk/mdraid1x_linux.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/grub-core/disk/mdraid1x_linux.c b/grub-core/disk/mdraid1x_l=
inux.c
>> index 7cc80d3..cc7350c 100644
>> --- a/grub-core/disk/mdraid1x_linux.c
>> +++ b/grub-core/disk/mdraid1x_linux.c
>> @@ -148,7 +148,7 @@ grub_mdraid_detect (grub_disk_t disk,
>>
>>        if (grub_disk_read (disk, sector, 0, sizeof (struct grub_raid_sup=
er_1x),
>>                         &sb))
>> -     return NULL;
>> +     continue;
>>
>>        if (sb.magic !=3D grub_cpu_to_le32_compile_time (SB_MAGIC)
>>         || grub_le_to_cpu64 (sb.super_offset) !=3D sector)
>>
>

