Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwmjB-0006L3-7K
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 06:41:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42908)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwmj8-0006Kw-5M
	for grub-devel@gnu.org; Thu, 21 Feb 2019 06:41:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwmj6-0001fG-Tq
	for grub-devel@gnu.org; Thu, 21 Feb 2019 06:41:18 -0500
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:38192)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gwmj6-0001dk-LK
	for grub-devel@gnu.org; Thu, 21 Feb 2019 06:41:16 -0500
Received: by mail-wr1-x442.google.com with SMTP id v13so29645090wrw.5
	for <grub-devel@gnu.org>; Thu, 21 Feb 2019 03:41:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=qamWyf7ZRiSmT8kpqBR/XVCW/+YGEdTUoSV64ICFYtA=;
	b=GNddUATi4GC+bg7xDjb8aIVOQ1oUHGFTJuW1Tr6R6s4j99Pi3npZ2/GFGzgo4GqiAT
	l4WXLq/jrJXXf/Iyapgl4Ce+NxakFYzW043QUJL9QJ7k1ers54Td8p3Dkn8g6GQ/ovkC
	czp1O3Lleu/X0lUUjnAi/X/goE8Bes6X7XtmpLYyTB+EeDH8cGY5Jw2VUarb6ZZgmaWj
	Vq1B4cD+MyV4zW0KrXsxU5Rsrz4lUVEPQAvgfjRf8mzzGDRvVDXlKnsjcjEdbUwB4GOQ
	WzgWwj9f0kj5/bVL1t0KCa9rRrwk+PohgMfuHEIuXah2ThgrMuMQ/6OnYE9taKI5e50S
	tiFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=qamWyf7ZRiSmT8kpqBR/XVCW/+YGEdTUoSV64ICFYtA=;
	b=ZWwj1ZF/UIqjEe4JIOOmeNqvXDVF8q3KvX7jFkGhigTWcwIv4/3fGJm+svi0JWjEOC
	mOBM+aaJ0wdBfq0mARUcneM8cYcJzd9zurrqwzbs00cMf8yCXLVCfM7C0Txp8NI2rEni
	GOSPhu1fSFr4E6SbOQAPVAV0DIZ4f8KisGfKLvsv0unRat8zHT29xw2oQGC62JbRkN1c
	d8h3j9dV+ck0JLnxphtVtztJrNTiEpxCmQeq1jHnisqaeLOKGTAlVMxufRVWfOUE9vGD
	Ge+s2nVtZERyg6DCcOtlNSs3GO0NCF6MthCdpOGGUvFTOiNaLd4djn1HBLiM70YijzOg
	+vmg==
X-Gm-Message-State: AHQUAubidIYzbKUgHZRhZi+YEBT17K198qlq9nluuzdpWMt11+qvNIeN
	jwN+vcm2rO5tEWE7aT8CjI9aR1DKu+I=
X-Google-Smtp-Source: AHgI3IYEbplUolIWAtFuIgoQVKeZEgTPhSDJf53UKIjIL0HoLowov/RPElYS+quTxwYx+7MRqQzHgw==
X-Received: by 2002:adf:e304:: with SMTP id b4mr17715500wrj.123.1550749273325; 
	Thu, 21 Feb 2019 03:41:13 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id m4sm10119169wmi.3.2019.02.21.03.41.12
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 21 Feb 2019 03:41:12 -0800 (PST)
Date: Thu, 21 Feb 2019 11:41:10 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve McIntyre <93sam@debian.org>, Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
References: <20190211024234.6975-1-93sam@debian.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190211024234.6975-1-93sam@debian.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Thu, 21 Feb 2019 11:41:19 -0000

Hi Steve,

On Mon, Feb 11, 2019 at 02:42:34AM +0000, Steve McIntyre wrote:
> Much like on x86, we can work out if the system is running on top of
> EFI firmware. If so, return "arm-efi". If not, fall back to
> "arm-uboot" as previously.

Right, this clearly needs a fix.

> Heavily inspired by the existing code for x86.

Mmm. I would much prefer if we could break out the efi test in a
separate helper function. And clean it up while we're at it.

> Signed-off-by: Steve McIntyre <93sam@debian.org>
> ---
>  grub-core/osdep/basic/platform.c |  6 ++++++
>  grub-core/osdep/linux/platform.c | 24 ++++++++++++++++++++++++
>  include/grub/util/install.h      |  3 +++
>  util/grub-install.c              |  2 +-
>  4 files changed, 34 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/osdep/basic/platform.c b/grub-core/osdep/basic/platform.c
> index 4b5502aeb..a7dafd85a 100644
> --- a/grub-core/osdep/basic/platform.c
> +++ b/grub-core/osdep/basic/platform.c
> @@ -19,6 +19,12 @@
>  #include <grub/util/install.h>
>  
>  const char *
> +grub_install_get_default_arm_platform (void)
> +{
> +  return "arm-uboot";
> +}
> +
> +const char *
>  grub_install_get_default_x86_platform (void)
>  { 
>    return "i386-pc";
> diff --git a/grub-core/osdep/linux/platform.c b/grub-core/osdep/linux/platform.c
> index 775b6c031..a3f9e9d28 100644
> --- a/grub-core/osdep/linux/platform.c
> +++ b/grub-core/osdep/linux/platform.c
> @@ -98,6 +98,30 @@ read_platform_size (void)
>  }
>  
>  const char *
> +grub_install_get_default_arm_platform (void)
> +{
> +  /*
> +     On Linux, we need the efivars kernel modules.
> +     If no EFI is available this module just does nothing
> +     besides a small hello and if we detect efi we'll load it
> +     anyway later. So it should be safe to
> +     try to load it here.
> +   */
> +  grub_util_exec_redirect_all ((const char * []){ "modprobe", "efivars", NULL },
> +			       NULL, NULL, "/dev/null");

So, I guess this is a "safe" operation. But efivars isn't the
interface that should be used these days - efivarfs is.
The efivars library will always use efivarfs
(mounted on /sys/firmware/efi/efivars) in preference to efivars
(available through /sys/firmware/efi/vars).

Since it's safe, we may leave it in for someone running bleeding edge
grub on an ancient system, or just using a misconfigured kernel.
But the comment is misleading. I would suggest changing it to
something like:

  /*
      Linux uses efivarfs (mounted on /sys/firmware/efi/efivars)
      to access the EFI variable store.
      Some legacy systems may still use the deprecated efivars
      interface (accessed through /sys/firmware/efi/vars).
      Where both are present, libefivar will use the former in
      preference, so attempting to load efivars will not interfere
      with later operations.
  */

/
    Leif

> +  grub_util_info ("Looking for /sys/firmware/efi ..");
> +  if (is_not_empty_directory ("/sys/firmware/efi"))
> +    {
> +      grub_util_info ("...found");
> +      return "arm-efi";
> +    }
> +
> +  grub_util_info ("... not found");
> +  return "arm-uboot";
> +}
> +
> +const char *
>  grub_install_get_default_x86_platform (void)
>  { 
>    /*
> diff --git a/include/grub/util/install.h b/include/grub/util/install.h
> index af2bf65d7..80a51fcb1 100644
> --- a/include/grub/util/install.h
> +++ b/include/grub/util/install.h
> @@ -209,6 +209,9 @@ void
>  grub_install_create_envblk_file (const char *name);
>  
>  const char *
> +grub_install_get_default_arm_platform (void);
> +
> +const char *
>  grub_install_get_default_x86_platform (void);
>  
>  int
> diff --git a/util/grub-install.c b/util/grub-install.c
> index 4a0a66168..1d68cc5bb 100644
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
> 2.11.0
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

