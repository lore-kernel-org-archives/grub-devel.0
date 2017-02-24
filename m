Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1chJFL-0005Hn-9H
	for mharc-grub-devel@gnu.org; Fri, 24 Feb 2017 12:01:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55345)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1chJFJ-0005Ff-1a
	for grub-devel@gnu.org; Fri, 24 Feb 2017 12:01:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <robert@leblancnet.us>) id 1chJFH-0001q9-Uj
	for grub-devel@gnu.org; Fri, 24 Feb 2017 12:01:29 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:34040)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <robert@leblancnet.us>)
	id 1chJFH-0001ox-ND
	for grub-devel@gnu.org; Fri, 24 Feb 2017 12:01:27 -0500
Received: by mail-ot0-x244.google.com with SMTP id w44so2607165otw.1
	for <grub-devel@gnu.org>; Fri, 24 Feb 2017 09:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=leblancnet-us.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=jdCsE8eKiEQ48iQhd6A3DywhOdcTUeH3N591sIFJSEU=;
	b=0tcdAWrZdSxEbVYDZiqMJOpzgk03GpVOd3UHyPg4VHu/Hj7jwmuXXDVIHgtyTHVlqF
	QR1lZrttOowXmwmZItfVpppGaGdrCgzImjLq0oOYNYyJ4JngvfyWDfy7ZPzdaC6dd033
	Pe8V75blFakZ1ZO/ZP2oLsBELzr201uAfL9XvO0z2xlv0GckIAxrnKGOU3Wq7zGGvBop
	VwBFtOeimhsNf8HQDp4Nwf3ux5nlK4LmOkVsrNLuHYkftA/H0djxHGcsNu+6+Ewjwt2q
	UVcvKx4Y2gmAEhZ5Y4FT7hpf25itk8NL8adJx0uYGjk0OjsV7wQpNB7sgEQ0/AXXakDA
	ypZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=jdCsE8eKiEQ48iQhd6A3DywhOdcTUeH3N591sIFJSEU=;
	b=UpH13LDtf48oznQLT8RC3r2qxhqamvDwj/OYm7djswP7Vx4fKdcnQPJO3fvC1ebsLj
	/om+Mih2G9+6K/FwOKszy9r1duTUUzsfgAXY8rOqH8HklM6z1bOuj8nn5yqTB8GvZAeg
	LXYO+3IG7ImVOEGNPTCGYUm9UkbxELKIL+f45FIAgJbNlt4Q5pX1EfgoNyouDHXztyPO
	DKuoIFzyAwJzKZrMMgL3gtzt+5EiShhuUPCRKzDXtQXKNQhDw0eaaYCr38nwB9vPgopz
	c0jLRp4LT4quUwXuE+6VfesCQ4ebQuSg73ubDY3YxumyWWZ88hoPtIciynpi8oF02K8+
	gPuQ==
X-Gm-Message-State: AMke39kHWfncdUjzvmNx4+TBshnrxR/Wysbc9wgHbTdNO1juKleEs2zHkhjfGz8Pt13T88UszqioNiGz/X/Oiw==
X-Received: by 10.157.1.101 with SMTP id 92mr1887182otu.21.1487955684040; Fri,
	24 Feb 2017 09:01:24 -0800 (PST)
MIME-Version: 1.0
Received: by 10.182.134.8 with HTTP; Fri, 24 Feb 2017 09:01:23 -0800 (PST)
X-Originating-IP: [2604:ba00:2:1:7457:fdcb:33db:e79b]
In-Reply-To: <20170125220246.23651-1-robert@leblancnet.us>
References: <20170125220246.23651-1-robert@leblancnet.us>
From: Robert LeBlanc <robert@leblancnet.us>
Date: Fri, 24 Feb 2017 10:01:23 -0700
Message-ID: <CAANLjFoYJGqxa9RAcvQAWRNjvuQRXd6gKB=d1SMviF3zUK3LVw@mail.gmail.com>
Subject: Re: [PATCH v3] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Robert LeBlanc <robert@leblancnet.us>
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
X-List-Received-Date: Fri, 24 Feb 2017 17:01:30 -0000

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


Does this look okay? I'm not seeing this in patchworks to know what
the status is.

Thanks,
Robert LeBlanc
----------------
Robert LeBlanc
PGP Fingerprint 79A2 9CA4 6CC4 45DD A904  C70E E654 3BB2 FA62 B9F1

