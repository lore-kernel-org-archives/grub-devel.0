Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g344R-0006Bb-61
	for mharc-grub-devel@gnu.org; Thu, 20 Sep 2018 14:52:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35347)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1g344P-0006BE-5x
	for grub-devel@gnu.org; Thu, 20 Sep 2018 14:52:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1g344N-00064y-Q2
	for grub-devel@gnu.org; Thu, 20 Sep 2018 14:52:57 -0400
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:40689)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1g344N-0005va-3c
	for grub-devel@gnu.org; Thu, 20 Sep 2018 14:52:55 -0400
Received: by mail-wr1-x444.google.com with SMTP id y8-v6so6800490wrh.7
	for <grub-devel@gnu.org>; Thu, 20 Sep 2018 11:52:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=592QEhAPWJECuhWXkOD0nB37bzYJ7GuaqBP/mLFbjPA=;
	b=Lf8A+V2us7CQeOeYop+cO8lJw64gP0L8dSUW9L+lSkvdRlkSGFY+qhJi6Xo2HOXDG3
	t/VG1h3RV/rDzedw/eNmzg70llHL40yLM1BowkhGIxJibSteJ7eO6HK0ACmJ4AP1Hobx
	NoZOL/6C1sF4L2p4kq9gxYuul7KpEvQE7HCYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=592QEhAPWJECuhWXkOD0nB37bzYJ7GuaqBP/mLFbjPA=;
	b=j1kbl8hOaD1A2UWy/ez7Pko+0CTmIGscfC1vghhukGcVfEo/1yxdWNobCHGivr9jMY
	BgxrdB5ysnOB1Nos1UPPiQbPRlJvCsHvuCjefa/KM5DV4io2wQvZH5HMFdrtz6/mYGcB
	Qv6Uj+oMccOsg5fn53/pKpqzyp/bulTikjUH6RVWNr4O0/Tv9RxFySPtWBCGdSJiYmK7
	bfHJPEG+grfdy3t/15UlqOmZOuUq3pHdpdSlK2Pa248Ya558dcQweBjEpmxYUXj9m6i2
	8448WvAyv0AhvOIv4FwRZQkD7ix6fXDqAqgq1bmojHorbWKM0zuWHs0gc0PWxykjfx6m
	9Y9g==
X-Gm-Message-State: APzg51BC+gw8RyN0n4cTMH2agpU4d8XLSueuA4YjjFEt6lQ0KGe4yJFt
	FNrz5m4rLfirggs2sKpQvIvAZQ==
X-Google-Smtp-Source: ANB0VdYB4BP2BUACs0+ZUU1VmHLzhE9gOyHjnrZU2gOOxFGj+YTHMBWn9y8RZnpyEiWZtJToyC8IIg==
X-Received: by 2002:adf:80ea:: with SMTP id
	97-v6mr33059887wrl.57.1537469572819; 
	Thu, 20 Sep 2018 11:52:52 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	n11-v6sm29935848wra.26.2018.09.20.11.52.51
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 20 Sep 2018 11:52:51 -0700 (PDT)
Date: Thu, 20 Sep 2018 19:52:49 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: dann frazier <dann.frazier@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [RFC][PATCH 2/2] arm: grub-install: Default to arm-efi target in
	EFI-based QEMU virt models
Message-ID: <20180920185249.pkhbjus4zq6dkbbw@bivouac.eciton.net>
References: <20180828193348.31676-1-dann.frazier@canonical.com>
	<20180828193348.31676-3-dann.frazier@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180828193348.31676-3-dann.frazier@canonical.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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
X-List-Received-Date: Thu, 20 Sep 2018 18:52:58 -0000

On Tue, Aug 28, 2018 at 01:33:48PM -0600, dann frazier wrote:
> From: dann frazier <dannf.frazier@canonical.com>
> 
> We currently default to the arm-uboot target in grub-install,
> but arm-efi should be used for some systems with UEFI firmware, such as
> Tianocore/EDK2-based QEMU models. We could change the default to arm-efi
> anytime we successfully probe for an EFI runtime. However, that would
> apparently do the wrong thing on U-Boot implementations that implement the
> UEFI spec, such as those compliant with the upcoming Embedded Base Boot
> Requirements specification, as they are not required to support
> SetVariable() in runtime services.
> 
> For now, whitelist QEMU linux/virt models with runtime EFI support,
> but otherwise continue to default to the arm-uboot target.

I don't think this is correct. (And I'm probably the one who gave you
the wrong impression - sorry!)

A U-Boot that implements (even part of) the UEFI specification SHOULD[1]
use uboot-efi. It may well be that some things will not work as
expected on these platforms, but EBBR will define how to detect the
missing functionality and operating systems will need to work around
it according to defined behaviour.

[1] rfc2119 definition.

I expect simply flipping the default to arm-efi _will_ make sense at
some point after EBBR-compliant U-Boot becomes more widespread.

/
    Leif

> Signed-off-by: dann frazier <dann.frazier@canonical.com>
> ---
>  grub-core/osdep/basic/platform.c   |  6 +++++
>  grub-core/osdep/linux/platform.c   | 37 ++++++++++++++++++++++++++++++
>  grub-core/osdep/windows/platform.c |  6 +++++
>  include/grub/util/install.h        |  3 +++
>  util/grub-install.c                |  2 +-
>  5 files changed, 53 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/osdep/basic/platform.c b/grub-core/osdep/basic/platform.c
> index 4b5502aeb..a7dafd85a 100644
> --- a/grub-core/osdep/basic/platform.c
> +++ b/grub-core/osdep/basic/platform.c
> @@ -18,6 +18,12 @@
>  
>  #include <grub/util/install.h>
>  
> +const char *
> +grub_install_get_default_arm_platform (void)
> +{
> +  return "arm-uboot";
> +}
> +
>  const char *
>  grub_install_get_default_x86_platform (void)
>  { 
> diff --git a/grub-core/osdep/linux/platform.c b/grub-core/osdep/linux/platform.c
> index d278c299b..835aa4856 100644
> --- a/grub-core/osdep/linux/platform.c
> +++ b/grub-core/osdep/linux/platform.c
> @@ -121,6 +121,43 @@ is_efi (void)
>    return 0;
>  }
>  
> +static int
> +is_virt (void)
> +{
> +  FILE *fp;
> +  char *buf = NULL;
> +  int ret = 0;
> +  size_t len = 0;
> +  const char qemu_virt[] = "linux,dummy-virt";
> +
> +  fp = grub_util_fopen ("/sys/firmware/devicetree/base/compatible", "r");
> +  if (fp == NULL)
> +    return 0;
> +
> +  if (getline (&buf, &len, fp) == -1)
> +    {
> +      fclose (fp);
> +      return 0;
> +    }
> +
> +  if (strncmp (buf, qemu_virt, len) == 0)
> +    ret = 1;
> +
> +  free (buf);
> +  fclose (fp);
> +
> +  return ret;
> +}
> +
> +const char *
> +grub_install_get_default_arm_platform (void)
> +{
> +  if (is_efi() && is_virt())
> +      return "arm-efi";
> +
> +  return "arm-uboot";
> +}
> +
>  const char *
>  grub_install_get_default_x86_platform (void)
>  {
> diff --git a/grub-core/osdep/windows/platform.c b/grub-core/osdep/windows/platform.c
> index 58b322887..2dabd1758 100644
> --- a/grub-core/osdep/windows/platform.c
> +++ b/grub-core/osdep/windows/platform.c
> @@ -116,6 +116,12 @@ is_efi (void)
>    return platform == PLAT_EFI;
>  }
>  
> +const char *
> +grub_install_get_default_arm_platform (void)
> +{
> +  return "arm-uboot";
> +}
> +
>  const char *
>  grub_install_get_default_x86_platform (void)
>  { 
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index 0dba8b67f..212ada422 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -207,6 +207,9 @@ grub_util_get_target_dirname (const struct grub_install_image_target_desc *t);
>  void
>  grub_install_create_envblk_file (const char *name);
>  
> +const char *
> +grub_install_get_default_arm_platform (void);
> +
>  const char *
>  grub_install_get_default_x86_platform (void);
>  
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 78d0138cb..81bbec778 100644
> --- a/util/grub-install.c
> +++ b/util/grub-install.c
> @@ -319,7 +319,7 @@ get_default_platform (void)
>  #elif defined (__ia64__)
>     return "ia64-efi";
>  #elif defined (__arm__)
> -   return "arm-uboot";
> +   return grub_install_get_default_arm_platform ();
>  #elif defined (__aarch64__)
>     return "arm64-efi";
>  #elif defined (__amd64__) || defined (__x86_64__) || defined (__i386__)
> -- 
> 2.18.0
> 

