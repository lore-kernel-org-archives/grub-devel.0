Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cawpA-0007Et-4x
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2017 22:52:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33421)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cawp8-0007En-3M
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:52:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cawp7-00027g-3c
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:52:10 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:34634)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cawp6-000274-TX
	for grub-devel@gnu.org; Mon, 06 Feb 2017 22:52:09 -0500
Received: by mail-ot0-x244.google.com with SMTP id 73so12795226otj.1
	for <grub-devel@gnu.org>; Mon, 06 Feb 2017 19:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=RuSXQsaFr+kJrgganM2G/hsg/58AoswxvcJsT419w50=;
	b=TxgMnuoIY3odoStKolSCUahTBbtbANJvnY7QjxMAeE9bqNS+ep2x1P/OqjXQXSLF8V
	vx/huqN3Y7wn32AtU5P2uG4mo/RCleBYmfblqNLE2GG3b7uJdxvBULQ/i8QLgSN9qKNJ
	NzvYJ15Ygi9hb0iNqVXQmQrTGmJTt1WJLiEyrz/0icvSsesZOvXnHxhE6fdiaKH9wYYm
	rTe8xufGyDh1YdjS+YHLmKF9A1B74AqE0nOVHASq7DPvXnmTGTwY5HI5gofgWP1NnhPK
	L6UIbG8HrvUX/5rOCxx3Q/SllxKgZtorRGGUE95x/Fwy9yYW2SaVKIS52aSZfBOoCD4n
	xUPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=RuSXQsaFr+kJrgganM2G/hsg/58AoswxvcJsT419w50=;
	b=P9325PNW6BxOXcwILpjIv+/Nf9UgKfRiyzH8HRnm8dqtsQltj4jyz+l8I8IflTVyLq
	8JHGdqFfal/8/xU6FY0vhCNqsYbEjzDA+j8exkVsOhHpmRACHICWE2J2SkiiXvMA6mWz
	qDnGI8PJgYf6aqpv2yRI5cB/m2xE49QtvPvPiCjG776/fv8WqClnZkFiai/vCNRxrvHy
	C/6lbs5eJdH2bhQ0GL5d3yXtpgHvZNPqJ3POQFIZMjF0F1yhQxaXXXME7uuczN4XlG22
	LY4ZjvUkEz/oFKGVCDb4a1/7x6+cLj5FsSc3U4Upul8JXOlgMZCD4mPAgsIkAJSD/jtF
	EPnw==
X-Gm-Message-State: AIkVDXKFvSXEWJHdvWZ/dpFZ6A+e2WhOZ95gm/R3cALovXU39VpgEErBRCMF/tFhGwBm7+FueBn8US2xC2Uxbg==
X-Received: by 10.157.56.27 with SMTP id i27mr7488732otc.160.1486439526287;
	Mon, 06 Feb 2017 19:52:06 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.128.199 with HTTP; Mon, 6 Feb 2017 19:52:05 -0800 (PST)
X-Originating-IP: [2001:470:40ba:21:3ac4:8ae4:383f:9873]
In-Reply-To: <20170125220246.23651-1-robert@leblancnet.us>
References: <20170125220246.23651-1-robert@leblancnet.us>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Mon, 6 Feb 2017 20:52:05 -0700
Message-ID: <CAANLjFrOBgXNMk221apDmg16QGgzT1C=vdv0Ymmb+dOYzY41ng@mail.gmail.com>
Subject: Re: [PATCH v3] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Robert LeBlanc <robert@leblancnet.us>,
	"Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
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
X-List-Received-Date: Tue, 07 Feb 2017 03:52:11 -0000

On Wed, Jan 25, 2017 at 3:02 PM, Robert LeBlanc <robert@leblancnet.us> wrote:
> Changes in v3:
>   - Fix to return if not out of range instead of breaking out of the
>     loop.
>
> Changes in v2:
>   - Only continue checking for other metadata versions if we get an out
>     of range error and reset grub_errno if we continue.
>
> When a mdadm RAID array is on a drive larger than 2TB, the array is not
> able to be detected and as such even if the array has a partition that
> holds /boot under the 2TB limit, it is unable to boot the machine. This
> is caused by metadata 1.0 being tested first which allocates the
> superblock at the end of the device. When it tries to access the end of
> the device it throws an error and the code returns without trying to
> find the superblock at other locations (metadata 1.1 and 1.2). This
> patch changes the error to not be fatal and allow for the checking for
> the other metadata versions and allowing the machine to boot as long as
> /boot is under the 2TB BIOS limit. This won't cause issues with 1.0
> metadata because GRUB is able to read the partitions from the front of
> the drive/partition without having to determine the data offset, since
> the data for metadata 1.0 starts at sector 0.
>
> Signed-off-by: Robert LeBlanc <robert@leblancnet.us>
> ---
>  grub-core/disk/mdraid1x_linux.c | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/disk/mdraid1x_linux.c b/grub-core/disk/mdraid1x_linux.c
> index 7cc80d3df..f0aeb6829 100644
> --- a/grub-core/disk/mdraid1x_linux.c
> +++ b/grub-core/disk/mdraid1x_linux.c
> @@ -148,7 +148,17 @@ grub_mdraid_detect (grub_disk_t disk,
>
>        if (grub_disk_read (disk, sector, 0, sizeof (struct grub_raid_super_1x),
>                           &sb))
> -       return NULL;
> +       {
> +         if (grub_errno == GRUB_ERR_OUT_OF_RANGE)
> +           {
> +             grub_errno = GRUB_ERR_NONE;
> +             continue;
> +           }
> +          else
> +           {
> +             return NULL;
> +           }
> +       }
>
>        if (sb.magic != grub_cpu_to_le32_compile_time (SB_MAGIC)
>           || grub_le_to_cpu64 (sb.super_offset) != sector)
> --
> 2.11.0
>

Vladimir,

Does this patch resolve your concerns?
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

