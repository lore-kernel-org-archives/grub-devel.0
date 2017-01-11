Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cRMap-00028X-Ks
	for mharc-grub-devel@gnu.org; Wed, 11 Jan 2017 12:21:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36666)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cRMal-00025j-By
	for grub-devel@gnu.org; Wed, 11 Jan 2017 12:21:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1cRMak-0002ya-9V
	for grub-devel@gnu.org; Wed, 11 Jan 2017 12:21:43 -0500
Received: from mail-oi0-x242.google.com ([2607:f8b0:4003:c06::242]:34561)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1cRMak-0002y7-3v
	for grub-devel@gnu.org; Wed, 11 Jan 2017 12:21:42 -0500
Received: by mail-oi0-x242.google.com with SMTP id 3so75612711oih.1
	for <grub-devel@gnu.org>; Wed, 11 Jan 2017 09:21:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=8x9f/76K2OfnVJs2KKKuDwBa/MZlxu5U6GYjGCs20NE=;
	b=VfezBNuMY0vDWosZeQCk4LeBycpLMBPpmA5T6Ne+O6J7HxfPTJz0do7i3+Q/wGc6xa
	XjldgGcXjvknLSbany4ZIUZQa+WVpPWdyj+QvSGjqVzWKafMcv/3b9Dlwl4Q+YVWJ5XU
	GZ+R0vVYJ6HtYVzt51MN238G8+nWGbWKj6rK1661/LZixCFz3GiM4v2gmrZMffDhAUQs
	OWEXQSqbbmA9FHXP5wR63Fws1vct0iwEO8K1HTTUiTLnejonro0s0H8WfHBIIGw1mM4t
	VWYT9n3yG04koR/piDYbYk0PzOTWXWhPzCbPZam03XkPzFvDDBu7b2AOrIEavexcuILz
	XafA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=8x9f/76K2OfnVJs2KKKuDwBa/MZlxu5U6GYjGCs20NE=;
	b=TsI9k2rkhWGvwE2a/h1M2QKHegP0wjNcCBYWKDo12fm3CKlpMklGv5KwZiV3vCAQyg
	5EL+Pex1BOGHbIqu5bVFMQ2D8fpzeooEeN7neUuuJcORtiJKCpBjlzIZ8JJBa1LrFMEU
	5b82/QW5MXECAGo8EtJaHhhEDrUF7hjaFnFMH3HFiDFPHDVf+a26NSkN6z7F8gd/9IPG
	cRwdju98l4DUbCQmsPm6sRTzOycD8NRxn/x/NVThmumVyyT6N7XkoYg3wnn3BjjEVlQ7
	rSo42piSK10RzpMpgR/owZqDBP3cR3Q0OdRpyD2xTihyJTHMJeibl4bP0xVffDrysE3B
	IzlQ==
X-Gm-Message-State: AIkVDXI+P2qbKQ42r6ChI1aXe45n/ao2mIBvKMfJkhaRX4ZsGzEv6xtaCnk6tWCycChAHJa//4oUbFX4X6Wecg==
X-Received: by 10.202.84.143 with SMTP id i137mr4722656oib.202.1484155301031; 
	Wed, 11 Jan 2017 09:21:41 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.103.201 with HTTP; Wed, 11 Jan 2017 09:21:40 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:118b:94d3:f8b2:23a3]
In-Reply-To: <20161117200907.18342-1-robert@leblancnet.us>
References: <20161117200907.18342-1-robert@leblancnet.us>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Wed, 11 Jan 2017 10:21:40 -0700
Message-ID: <CAANLjFq9K1fJN5ufrfOyY3pbaeRPbShFz=HNTrVE-63zCXNuEw@mail.gmail.com>
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: Robert LeBlanc <robert@leblancnet.us>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::242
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
X-List-Received-Date: Wed, 11 Jan 2017 17:21:44 -0000

Can we get this fix merged in?

Thanks
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1


On Thu, Nov 17, 2016 at 1:09 PM, Robert LeBlanc <robert@leblancnet.us> wrote:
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
>  grub-core/disk/mdraid1x_linux.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/disk/mdraid1x_linux.c b/grub-core/disk/mdraid1x_linux.c
> index 7cc80d3..cc7350c 100644
> --- a/grub-core/disk/mdraid1x_linux.c
> +++ b/grub-core/disk/mdraid1x_linux.c
> @@ -148,7 +148,7 @@ grub_mdraid_detect (grub_disk_t disk,
>
>        if (grub_disk_read (disk, sector, 0, sizeof (struct grub_raid_super_1x),
>                           &sb))
> -       return NULL;
> +       continue;
>
>        if (sb.magic != grub_cpu_to_le32_compile_time (SB_MAGIC)
>           || grub_le_to_cpu64 (sb.super_offset) != sector)
> --
> 2.10.1
>

