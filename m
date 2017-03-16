Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1coba2-0000zS-9l
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2017 16:01:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44198)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1coba0-0000z0-6X
	for grub-devel@gnu.org; Thu, 16 Mar 2017 16:01:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cobZz-0002FY-42
	for grub-devel@gnu.org; Thu, 16 Mar 2017 16:01:00 -0400
Received: from mail-ot0-x242.google.com ([2607:f8b0:4003:c0f::242]:35920)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cobZy-0002F6-Sj
	for grub-devel@gnu.org; Thu, 16 Mar 2017 16:00:59 -0400
Received: by mail-ot0-x242.google.com with SMTP id i1so9482900ota.3
	for <grub-devel@gnu.org>; Thu, 16 Mar 2017 13:00:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=J3XhWItuWpe4O1bi4b4BrDHj2gHtECKKIRDsqpi7Dqo=;
	b=HvqanwEBngMRkmTYwh7uXBkMs+wDxD3V73TPZDAbq44/bxYEzL8j3qeu0L9EtGgkjb
	4UjJ/ipmcC860D0Xl0JRq8FUWh0f3ENoFahqj7k03G3RTNvlahsYRLyEi3tZcEzg8MaF
	OhmZPDEs7uSWAuZVkOHpS91vxP4D5N5Q5GvoCdB4+Psh3KSxIe2zq1/vcMhC4Zi47tIJ
	eJQTB8u9Fzm+lvhd5+wwxXy3oWqQRFzR1PnQxNG3DomqHSX0IL5CRxhZEKv3k1ZQedfN
	+hJR4sb57Bmr0/qcXaWc1i3EMV+JF9fN6J+yVQzQFJNtGd5CdK6lBH8IDWhQEL56I5Ka
	uisw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=J3XhWItuWpe4O1bi4b4BrDHj2gHtECKKIRDsqpi7Dqo=;
	b=Ib0B2L0cZ+W0R2PGO7g+QsZ3HXwnlRnG2dBe5vgzbLGsG0HasUbgXn40KXzzUot1BC
	w7hW51+M0l+CwSIJacz1f384NPIxhIHlAEsoA+S/CrISpUgsz7MkgaZoMrp7q+gX9zmO
	oE1izVEuWJbFLw6hAt40oqY9Ie4uJ0+17Y+zSm7mgcDxhL4jNjWh+Pmxf9+pmaR+PTgQ
	DT+4Arq0fe8l2h6MzQYsKWZ7/fi3DYufI2OFnBCSLp7mhA264RXcXsxrkN+aIn3TWkWw
	28zBNv+SFcO9nHXiu4f/s+3/KKgwmR4pTp5bY2O+4Ka7lYAwn7n0ZzVHmcbx3kL1HTKJ
	46bg==
X-Gm-Message-State: AFeK/H2+NHBYIP4Vl3DwYrslU5ZxnkaFOiIsjz3orUDbXmhU8XA7Ci+MfGzd45yNlbzcEOJjdIwnNFXQI5pP9Q==
X-Received: by 10.202.86.82 with SMTP id k79mr5186162oib.150.1489694457239;
	Thu, 16 Mar 2017 13:00:57 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.182.129.16 with HTTP; Thu, 16 Mar 2017 13:00:56 -0700 (PDT)
X-Originating-IP: [2604:ba00:2:1:fcf1:b16e:4ac1:3fc6]
In-Reply-To: <CAANLjFoYJGqxa9RAcvQAWRNjvuQRXd6gKB=d1SMviF3zUK3LVw@mail.gmail.com>
References: <20170125220246.23651-1-robert@leblancnet.us>
	<CAANLjFoYJGqxa9RAcvQAWRNjvuQRXd6gKB=d1SMviF3zUK3LVw@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Thu, 16 Mar 2017 14:00:56 -0600
Message-ID: <CAANLjFrT6-3Pqmar6+D6_2Omx8zstVX1DTnXxT5qOpLOfLijvg@mail.gmail.com>
Subject: Re: [PATCH v3] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Robert LeBlanc <robert@leblancnet.us>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::242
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
X-List-Received-Date: Thu, 16 Mar 2017 20:01:01 -0000

ping
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Fri, Feb 24, 2017 at 10:01 AM, Robert LeBlanc <robert@leblancnet.us> wrote:
> On Wed, Jan 25, 2017 at 3:02 PM, Robert LeBlanc <robert@leblancnet.us> wrote:
>> Changes in v3:
>>   - Fix to return if not out of range instead of breaking out of the
>>     loop.
>>
>> Changes in v2:
>>   - Only continue checking for other metadata versions if we get an out
>>     of range error and reset grub_errno if we continue.
>>
>> When a mdadm RAID array is on a drive larger than 2TB, the array is not
>> able to be detected and as such even if the array has a partition that
>> holds /boot under the 2TB limit, it is unable to boot the machine. This
>> is caused by metadata 1.0 being tested first which allocates the
>> superblock at the end of the device. When it tries to access the end of
>> the device it throws an error and the code returns without trying to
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
>>  grub-core/disk/mdraid1x_linux.c | 12 +++++++++++-
>>  1 file changed, 11 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/disk/mdraid1x_linux.c b/grub-core/disk/mdraid1x_linux.c
>> index 7cc80d3df..f0aeb6829 100644
>> --- a/grub-core/disk/mdraid1x_linux.c
>> +++ b/grub-core/disk/mdraid1x_linux.c
>> @@ -148,7 +148,17 @@ grub_mdraid_detect (grub_disk_t disk,
>>
>>        if (grub_disk_read (disk, sector, 0, sizeof (struct grub_raid_super_1x),
>>                           &sb))
>> -       return NULL;
>> +       {
>> +         if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
>> +           {
>> +             grub_errno = GRUB_ERR_NONE;
>> +             continue;
>> +           }
>> +          else
>> +           {
>> +             return NULL;
>> +           }
>> +       }
>>
>>        if (sb.magic != grub_cpu_to_le32_compile_time (SB_MAGIC)
>>           || grub_le_to_cpu64 (sb.super_offset) != sector)
>
>
> Does this look okay? I'm not seeing this in patchworks to know what
> the status is.
>
> Thanks,
> Robert LeBlanc
> ----------------
> Robert LeBlanc
> PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

