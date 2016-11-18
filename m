Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c7aax-0000Yi-Vl
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2016 23:16:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34855)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c7aav-0000XQ-Ma
	for grub-devel@gnu.org; Thu, 17 Nov 2016 23:16:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1c7aar-0002Zw-MH
	for grub-devel@gnu.org; Thu, 17 Nov 2016 23:16:09 -0500
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:34899)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <arvidjaar@gmail.com>) id 1c7aar-0002Zb-Et
	for grub-devel@gnu.org; Thu, 17 Nov 2016 23:16:05 -0500
Received: by mail-wm0-x241.google.com with SMTP id a20so2073471wme.2
	for <grub-devel@gnu.org>; Thu, 17 Nov 2016 20:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-transfer-encoding;
	bh=FgQVjZjjfzXqL0iYXwEs/EAzha8Ve32PWjm4Vwz1nbM=;
	b=TO/AE22/i+PT8JriW68PUXvbcOcdKdoOZ+yLbgnPBgoGpJ8Wpsvz14J/jjV400ctQX
	EXzIYeuIylbtiwZOeCzCywDC+XaXO48ftlMAxDU7IkFE1YcslPmNGZg8DkGR6c0uj7WO
	rxNoF+YdOi2LiLF7G1BQXnFoPTnrrHHCOMQOiVdgz+HNOTZ94eNUy5Ejoqsxp2xZicwF
	QD7AQo/U381ouxMHazNz4m06FpiVAGL0qd6vXbHlfvxZBlst+R0nxa1fEP8BGamaJEvj
	eKGZ6OxDURwU06FBVYmYrXyEJp60v4n8djINmHKpMUUtj/5ITbE8VXRd45/0DKwDHjwl
	uBkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=FgQVjZjjfzXqL0iYXwEs/EAzha8Ve32PWjm4Vwz1nbM=;
	b=EUI2D703Dii7a9oKnzdnOiNfeukqrKr7TMUljLhSxDIXTNF4PHQYetTa1qt+wLvkCh
	ldVSueJZnma37icF/NzfV5ec51YnCES9QRjkxEPRSmpfp5KESrJ7KHIDVCRFoAsvY9YS
	w10hd9fo+8JPvrawUN4M5cM0DljPTxQ6WV3KYV7RC87GhhbOy7AkqA89wNpyVXXKSlsR
	twZd63NSO4F+iy5aAJJA7rtvRmf6r9PFYhKPcYX3nrJlKzpDfP8AxHqfmOqF+yk53RaA
	uPDW8bu7Xt6Bcm6H02AuoQRssfuTBR6ZYuvk459V3VPZWZr3gLaV5YdkAp9mSAtHfaf8
	KvWw==
X-Gm-Message-State: ABUngvfapFolKmZn0KfQ3sCrN1H+n9sGRZcclRmsp5JMYmo+cv1AQNEWkCmXCTyWapdZzQ==
X-Received: by 10.25.18.90 with SMTP id h87mr1282521lfi.91.1479442563429;
	Thu, 17 Nov 2016 20:16:03 -0800 (PST)
Received: from [192.168.1.44] (ppp109-252-90-55.pppoe.spdop.ru.
	[109.252.90.55])
	by smtp.gmail.com with ESMTPSA id 33sm1627861lfy.44.2016.11.17.20.16.02
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 17 Nov 2016 20:16:02 -0800 (PST)
Subject: Re: [PATCH] disk/mdraid1x: Fix >2TB RAID detection with BIOS
To: The development of GNU GRUB <grub-devel@gnu.org>, robert@leblancnet.us
References: <20161117200907.18342-1-robert@leblancnet.us>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <d84c54f4-0199-37d9-15c2-4442aac9c89d@gmail.com>
Date: Fri, 18 Nov 2016 07:16:02 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
In-Reply-To: <20161117200907.18342-1-robert@leblancnet.us>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Fri, 18 Nov 2016 04:16:10 -0000

17.11.2016 23:09, Robert LeBlanc пишет:
> When a mdadm RAID array is on a drive larger than 2TB, the array is not
> able to be detected and as such even if the array has a partition that
> holds /boot under the 2TB limit, it is unable to boot the machine. This
> is caused by metadata 1.0 being tested first which allocates the
> superblock at the end of the device. When it tries to access the end of
> the device it throws an error and the code returns without trying to

Why read returns error here and how it is related to device size?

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
>  			  &sb))
> -	return NULL;
> +	continue;
>  
>        if (sb.magic != grub_cpu_to_le32_compile_time (SB_MAGIC)
>  	  || grub_le_to_cpu64 (sb.super_offset) != sector)
> 


