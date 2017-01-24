Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW4oB-0001TT-Eu
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 12:23:03 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41892)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cW4o8-0001RS-Rl
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:23:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cW4o7-0007we-LT
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:23:00 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:34152)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cW4o7-0007vS-Eu
	for grub-devel@gnu.org; Tue, 24 Jan 2017 12:22:59 -0500
Received: by mail-ot0-x244.google.com with SMTP id 73so20355928otj.1
	for <grub-devel@gnu.org>; Tue, 24 Jan 2017 09:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=vQGfP/y9/latwifxspahYmqcZeyXsDxczXYqG6x9k9Q=;
	b=y8m78VDZYagcc3EDg6pYXGpUGb9/0r8gNoNhPQXNXWTghFimD/C0sNAqy8nNSSiT4W
	O8kD8/vI+NRDyNKmLpHExWjv/yRyJXd1YDPdDx8QhfurLWLp/Byyl3srniqhzS+Y0VTJ
	BvR/hrvQdJZmEMUquu7qMshSvVxOxK6FBhw0sYba7qR5ohrylfF+Dgt5p92JpT4VI5aW
	UIBp6ETTpsjbN6eE4D0mWrXvfhqUQ1WotuZb6DyPp52s8GW/d/in+YtvSkBo+tTUsENE
	/urV2QO4rH3RXeC1mKcTlbWW9U5rWwc/owWg6wP1nsA5STufBa0JFOLJrkmEBloKtiO0
	zXZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=vQGfP/y9/latwifxspahYmqcZeyXsDxczXYqG6x9k9Q=;
	b=SK0nKTHDknwANVKXagQ6t5L3uMmYUuaRop6MWDKbuSKeNoLWg4oRYf/Cd94N6Qp7ww
	K6LP6bi/WViaxAm79hicPYCG2LcGYpJHZzdTAGayirc5+Yx4HA5pP6ACOehvciYRe8Mm
	Q2DH++gXXCdOc1jSrUjVeefyUX1/30jWccorbvS0kJrWmmXFiibcX7JiNCfeJns6StYt
	X9+AyizWv4YgOIYSXPmlY+pC8neBjm0TFMiJB4VqdYHrTgbMOo48SJGpN++MIYfG4bzV
	PT5CxjKOdnba2Qa894r3G9DguR6tyd3fRbprmX3PYOo9opQT0kK/pg1py6wPhbDVPKT9
	twnQ==
X-Gm-Message-State: AIkVDXKyekjl4+XLfKrFrlHmFfQ6Mq7uZ09D/0/5rkrjRaOKA6mdT9fOk+Ropksh/0NHFz20xsStfM0g4PbkJQ==
X-Received: by 10.157.6.46 with SMTP id 43mr7170533otn.143.1485278577074; Tue,
	24 Jan 2017 09:22:57 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.128.199 with HTTP; Tue, 24 Jan 2017 09:22:56 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:a03f:bb66:ac09:5ed8]
In-Reply-To: <CAEaD8JMhg2aFcRyHcEvXTS2gXNLQqHZLwk3C92eB7UYGA7qiTQ@mail.gmail.com>
References: <20161117200907.18342-1-robert@leblancnet.us>
	<CAANLjFq9K1fJN5ufrfOyY3pbaeRPbShFz=HNTrVE-63zCXNuEw@mail.gmail.com>
	<CAEaD8JMhg2aFcRyHcEvXTS2gXNLQqHZLwk3C92eB7UYGA7qiTQ@mail.gmail.com>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Tue, 24 Jan 2017 10:22:56 -0700
Message-ID: <CAANLjFrz5awwYFGLNAdnG2_vaw=Znp6zWj0dg28zmsGG4onOdA@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c0f::244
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
X-List-Received-Date: Tue, 24 Jan 2017 17:23:02 -0000

OK, I'll rework the patch and resubmit it. Thanks for the feedback.
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Tue, Jan 24, 2017 at 2:57 AM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> This fix is buggy as you don't reset grub_errno on this path. Also you
> probably want to ignore only a single error type GRUB_ERR_OUT_OF_RANGE as
> others are likely still fatal.
>
> On Wed, 11 Jan 2017, 20:26 Robert LeBlanc <robert@leblancnet.us> wrote:
>>
>> Can we get this fix merged in?
>>
>> Thanks
>> ----------------
>> Robert LeBlanc
>> PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1
>>
>>
>> On Thu, Nov 17, 2016 at 1:09 PM, Robert LeBlanc <robert@leblancnet.us>
>> wrote:
>> > When a mdadm RAID array is on a drive larger than 2TB, the array is not
>> > able to be detected and as such even if the array has a partition that
>> > holds /boot under the 2TB limit, it is unable to boot the machine. This
>> > is caused by metadata 1.0 being tested first which allocates the
>> > superblock at the end of the device. When it tries to access the end of
>> > the device it throws an error and the code returns without trying to
>> > find the superblock at other locations (metadata 1.1 and 1.2). This
>> > patch changes the error to not be fatal and allow for the checking for
>> > the other metadata versions and allowing the machine to boot as long as
>> > /boot is under the 2TB BIOS limit. This won't cause issues with 1.0
>> > metadata because GRUB is able to read the partitions from the front of
>> > the drive/partition without having to determine the data offset, since
>> > the data for metadata 1.0 starts at sector 0.
>> >
>> > Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
>> > ---
>> >  grub-core/disk/mdraid1x_linux.c | 2 +-
>> >  1 file changed, 1 insertion(+), 1 deletion(-)
>> >
>> > diff --git a/grub-core/disk/mdraid1x_linux.c
>> > b/grub-core/disk/mdraid1x_linux.c
>> > index 7cc80d3..cc7350c 100644
>> > --- a/grub-core/disk/mdraid1x_linux.c
>> > +++ b/grub-core/disk/mdraid1x_linux.c
>> > @@ -148,7 +148,7 @@ grub_mdraid_detect (grub_disk_t disk,
>> >
>> >        if (grub_disk_read (disk, sector, 0, sizeof (struct
>> > grub_raid_super_1x),
>> >                           &sb))
>> > -       return NULL;
>> > +       continue;
>> >
>> >        if (sb.magic != grub_cpu_to_le32_compile_time (SB_MAGIC)
>> >           || grub_le_to_cpu64 (sb.super_offset) != sector)
>> > --
>> > 2.10.1
>> >
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel

