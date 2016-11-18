Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7nks-0001IB-AW
	for mharc-grub-devel@gnu.org; Fri, 18 Nov 2016 13:19:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57992)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c7nkq-0001Hz-8T
	for grub-devel@gnu.org; Fri, 18 Nov 2016 13:19:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1c7nkp-0005Wk-Cy
	for grub-devel@gnu.org; Fri, 18 Nov 2016 13:19:16 -0500
Received: from mail-oi0-x244.google.com ([2607:f8b0:4003:c06::244]:34789)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1c7nkp-0005Wb-6w
	for grub-devel@gnu.org; Fri, 18 Nov 2016 13:19:15 -0500
Received: by mail-oi0-x244.google.com with SMTP id z62so12299023oiz.1
	for <grub-devel@gnu.org>; Fri, 18 Nov 2016 10:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=wfL0FrxLJ5KOJFipN8UzMcvV8/X52OEcR/ShANBU2jU=;
	b=PaiqrXjhZbAQgur/AfT20iajI26A2BbIG1cJ6VVnFyW4Dr1uWw8yAK46scMepvKVI9
	h7nw3EoZnT7sVYRvmUwcU8l7xGXTNPzjqrHoq1wQq7NnyRxXnOwD9NR3EzBlljl74YCR
	ir49hRcVUy97M9TITbWnd7XeMPI4vIybxd2Lz4H9tZGI6lHyKgoYLe7bXGMpMqMbNRir
	GLdZmsV48EaaMegw9TMukT7KXmwzWjurU7SE74QE0kOuk40V/zcIqr97GCEZ7R2uitaZ
	KAOl+o4Om36EnEQHUT7QXgn1QWxwW/Mu+58x7YBh/vAUQknAtUlwRzAwvToy5VgUPc0Y
	DbZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=wfL0FrxLJ5KOJFipN8UzMcvV8/X52OEcR/ShANBU2jU=;
	b=UIJYPs/IU6V0gqjlvflWHvvGvIf2e5fpy1Fs/94MKnF5qecUS5cBPGzTrN2V+qssNp
	zuVo//BqDe3OiKlHOjiCj3m+srGi7j6IIXwOJgvxuycz1ayJZ6pWH2/Y0ABkKB/QRWqK
	d60ypU2jg0VdcxlO/c2VhUKvq88P+BQd0CeyJdwooGd+kBb2Un9bfj8xvDTVcrHVOycu
	ga4gBkEFJRE4JlEWNCdrxrT2NnLJ5ZwgwD3GNP0nGCY0BFTm0aGCdGD9xPX4O3Arqnin
	cyPByEMDWY85g1F4zUpltkRHIjv0m1HvZX/l9MBzCGZuKsobqQUxxNb3ibLWABiQbNx0
	WTFw==
X-Gm-Message-State: AKaTC00DLlMbUdOFy3MyNPOiC+Jp1qEwH0rBkc8eGUXKxcyrbhkWfd9QFpx8nTzZnNjtySLUFE6v40BM2BaTEw==
X-Received: by 10.157.33.24 with SMTP id i24mr675058otb.215.1479493154453;
	Fri, 18 Nov 2016 10:19:14 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.68.52 with HTTP; Fri, 18 Nov 2016 10:19:13 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:dca5:6141:120e:c852]
In-Reply-To: <d76994da-21f3-c2cb-b824-1041a1153e73@gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
	<CAANLjFp2L+8sHS5cDWT-wMb9wfqqit_qdEr82xvZHZaTiVoHRA@mail.gmail.com>
	<3d20e6ef-8c14-fea3-84a7-96b28c648fef@gmail.com>
	<CAANLjFpLuJVttcK+ZYr_6NS3KvH2=Vd1zbw06JBe_Z=TPc6DGQ@mail.gmail.com>
	<d76994da-21f3-c2cb-b824-1041a1153e73@gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Fri, 18 Nov 2016 11:19:13 -0700
Message-ID: <CAANLjFq9LTUDNU+cHofAgRmMovKg1bWusoXTogoatzXmW9JqDg@mail.gmail.com>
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
X-List-Received-Date: Fri, 18 Nov 2016 18:19:17 -0000

Do you want this with or without my patch?
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Fri, Nov 18, 2016 at 11:15 AM, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
> 18.11.2016 21:06, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> On Fri, Nov 18, 2016 at 10:31 AM, Andrei Borzenkov <arvidjaar@gmail.com>=
 wrote:
>>> 18.11.2016 19:49, Robert LeBlanc =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>> Based on debug info, GRUB is requesting to read the end of the drive
>>>> to read the mdadm 1.0 superblock and gets the following message:
>>>>
>>>> kern/disk.c:421: Read out of range: sector 0x27fffffc8 (attempt to
>>>> read or write outside of disk 'hd0').
>>>>
>>>
>>> Is MD RAID on whole disk or partition? What partition label - MBR or
>>> GPT? Could you post fdisk -l from Linux (if your fdisk does not support
>>> GPT, use "gdisk -l /dev/sdX")?
>>
>> # gdisk -l /dev/sda
>> GPT fdisk (gdisk) version 1.0.1
>>
>> Partition table scan:
>>  MBR: protective
>>  BSD: not present
>>  APM: not present
>>  GPT: present
>>
>> Found valid GPT with protective MBR; using GPT.
>> Disk /dev/sda: 10737418240 sectors, 5.0 TiB
>> Logical sector size: 512 bytes
>> Disk identifier (GUID): 939F7AAD-AADD-481D-8896-DA0B4033C70C
>> Partition table holds up to 128 entries
>> First usable sector is 2048, last usable sector is 10737418206
>> Partitions will be aligned on 2048-sector boundaries
>> Total free space is 0 sectors (0 bytes)
>>
>> Number  Start (sector)    End (sector)  Size       Code  Name
>>   1            2048            4095   1024.0 KiB  EF02
>>   2            4096     10737418206   5.0 TiB     FD00
>>
>> partition # is a mdadm RAID 1 member partitioned as follows...
>>
>> # sgdisk -l /dev/md123
>> # parted /dev/md123 print free
>> Model: Linux Software RAID Array (md)
>> Disk /dev/md123: 5497GB
>> Sector size (logical/physical): 512B/512B
>> Partition Table: gpt
>> Disk Flags:
>>
>> Number  Start   End     Size    File system     Name  Flags
>>        17.4kB  1049kB  1031kB  Free Space
>> 1      1049kB  2097kB  1049kB                        bios_grub
>> 2      2097kB  5371MB  5369MB  linux-swap(v1)
>> 3      5371MB  6371MB  1000MB  ext2
>> 4      6371MB  5497GB  5491GB  ext4
>>        5497GB  5497GB  966kB   Free Space
>>
>> /dev/sdb is partitioned identically to /dev/sda
>>
>
> OK, could you please also show "ls -l" in grub CLI; if you cannot
> capture serial console, attach screenshot(s). You may want to "set
> pager=3D1" so output does not scroll off screen.
>
>

