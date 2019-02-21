Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwpu5-0001DF-Me
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 10:04:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55485)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwpty-00017G-Qk
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:04:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gwptx-000533-K0
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:04:42 -0500
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:45895)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gwptx-0004wJ-8A
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:04:41 -0500
Received: by mail-wr1-x444.google.com with SMTP id w17so30790571wrn.12
	for <grub-devel@gnu.org>; Thu, 21 Feb 2019 07:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=PGUrz1KtJaOaFCL1jdLRwpWY+EOyekrDITHjEC4DMF0=;
	b=Xz3au6+mwIjg4wpcmOySTI9Q5gy/pXn1ipDq8KDFSdSmvoqYoVJSQgNwRYgFrNBbvF
	OVzOnWkDP0paapjo48w/C2UrX/ycMzXYQNxUzcyj5FjP86ZlxjHJI/tzFNM9u0yq3h/q
	B7cVwLNH33oTAnrQNgq40OOm/5KA2LUvyu6G6tZGgaXzRqxx9Bz3tvemRTV+Wp4McKfn
	+li/IabAP6J5IrkbmEyzI56tFzeGCE4AYf0u0jVuucmrHeTbomX0p6BZbLQWO+lwculM
	pPGAnypCpOoIQC7/j86qF02WZY2TrFswDTzA9Dll/zEbPfmU4ZaewHtKL4atT/ZCNA//
	Njbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=PGUrz1KtJaOaFCL1jdLRwpWY+EOyekrDITHjEC4DMF0=;
	b=GWMpNzm9eKKUfZEikLq7UDVIuOn8LZT9JnwY9mzwqOykqLYOQue56N9Iwdj1Cybv9l
	nda62atyvuTTgHVPEsvuXlOVfnqY5SiXjUjgSc1t9dKviV0ETRaeNTxefetQWLgHYn2G
	f9L70KOQWJtgvByRbsYeSz9Emk0Q6QmWwARXsKW5+LhqA2AJBBPmJzYltWsUVNoCmKGq
	UD44+JWm1EpzaJ2wNhDzgqszDx8Dd2A/cwqgFBylMz5sw82TDeyaWU6JPBUlNXUwahvx
	NQubuNIz8TmJ/O1Ah7YHCysYJPlTa/BWcu0NA5YVP7gJYasngMTXo+YhBpn6w1RC+RHq
	m81g==
X-Gm-Message-State: AHQUAuaIgUPsEHIkMHqhKDBRKNMAK4KEKWKhGFZbI0XIyHTLGyhfWk1e
	8Ms4ZfGbVYMA0DIyqMT4PtIK+Q==
X-Google-Smtp-Source: AHgI3IYMdXqYmZ+yF1TSiKd9D4YGmCErI9Dlcdf+WmlYuYgJzQgE8aoVghRhpyS/2fTBNxIlD2Bepg==
X-Received: by 2002:a1c:6c12:: with SMTP id h18mr9995585wmc.131.1550761468958; 
	Thu, 21 Feb 2019 07:04:28 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id c8sm14279316wrx.6.2019.02.21.07.04.27
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 21 Feb 2019 07:04:28 -0800 (PST)
Date: Thu, 21 Feb 2019 15:04:26 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Steve McIntyre <93sam@debian.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
Message-ID: <20190221150426.kyjti5rezgvty56o@bivouac.eciton.net>
References: <20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<20190221144611.27440-1-93sam@debian.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190221144611.27440-1-93sam@debian.org>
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
X-List-Received-Date: Thu, 21 Feb 2019 15:04:49 -0000

On Thu, Feb 21, 2019 at 02:46:11PM +0000, Steve McIntyre wrote:
> Much like on x86, we can work out if the system is running on top of
> EFI firmware. If so, return "arm-efi". If not, fall back to
> "arm-uboot" as previously.
> 
> Split out the code to (maybe) load the efivar module and check for
> /sys/firmware/efi into a common helper routine is_efi_system()
> 
> Signed-off-by: Steve McIntyre <93sam@debian.org>

LGTM:
Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

> ---
>  grub-core/osdep/basic/platform.c |  6 ++++++
>  grub-core/osdep/linux/platform.c | 46 +++++++++++++++++++++++++++++++---------
>  include/grub/util/install.h      |  3 +++
>  util/grub-install.c              |  2 +-
>  4 files changed, 46 insertions(+), 11 deletions(-)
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
> index 775b6c031..5cb7bf923 100644
> --- a/grub-core/osdep/linux/platform.c
> +++ b/grub-core/osdep/linux/platform.c
> @@ -97,16 +97,19 @@ read_platform_size (void)
>    return ret;
>  }
>  
> -const char *
> -grub_install_get_default_x86_platform (void)
> -{ 
> +/* Are we running on an EFI-based system? */
> +static int
> +is_efi_system (void)
> +{
>    /*
> -     On Linux, we need the efivars kernel modules.
> -     If no EFI is available this module just does nothing
> -     besides a small hello and if we detect efi we'll load it
> -     anyway later. So it should be safe to
> -     try to load it here.
> -   */
> +     Linux uses efivarfs (mounted on /sys/firmware/efi/efivars)
> +     to access the EFI variable store.
> +     Some legacy systems may still use the deprecated efivars
> +     interface (accessed through /sys/firmware/efi/vars).
> +     Where both are present, libefivar will use the former in
> +     preference, so attempting to load efivars will not interfere
> +     with later operations.
> +  */
>    grub_util_exec_redirect_all ((const char * []){ "modprobe", "efivars", NULL },
>  			       NULL, NULL, "/dev/null");
>  
> @@ -114,13 +117,36 @@ grub_install_get_default_x86_platform (void)
>    if (is_not_empty_directory ("/sys/firmware/efi"))
>      {
>        grub_util_info ("...found");
> +      return 1;
> +    }
> +  else
> +    {
> +      grub_util_info ("... not found");
> +      return 0;
> +    }
> +}
> +
> +const char *
> +grub_install_get_default_arm_platform (void)
> +{
> +  if (is_efi_system())
> +    return "arm-efi";
> +  else
> +    return "arm-uboot";
> +}
> +
> +const char *
> +grub_install_get_default_x86_platform (void)
> +{ 
> +  if (is_efi_system())
> +    {
>        if (read_platform_size() == 64)
>  	return "x86_64-efi";
>        else
>  	return "i386-efi";
>      }
>  
> -  grub_util_info ("... not found. Looking for /proc/device-tree ..");
> +  grub_util_info ("Looking for /proc/device-tree ..");
>    if (is_not_empty_directory ("/proc/device-tree"))
>      {
>        grub_util_info ("...found");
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

