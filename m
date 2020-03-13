Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCjqO-0005Yg-Ig
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 08:55:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60778)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <leif@nuviainc.com>) id 1jCjqL-0005XK-Hl
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:55:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif@nuviainc.com>) id 1jCjqK-0001MJ-7l
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:55:13 -0400
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:41528)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif@nuviainc.com>) id 1jCjqJ-0001IN-MG
 for grub-devel@gnu.org; Fri, 13 Mar 2020 08:55:12 -0400
Received: by mail-wr1-x441.google.com with SMTP id s14so11964620wrt.8
 for <grub-devel@gnu.org>; Fri, 13 Mar 2020 05:55:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nuviainc-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=0+YsX+o473T2NSxDjg19EzXDhc/M0UTineQK4sWEohs=;
 b=zo6+dP0OkiFbYurJHR3nG6yVpbm3QHju2K8nDbkvsboPc2AUcGrxKjepwq6GgitpGS
 AIjyciCvge1zqIOL6T0U3tObQqb1GTzPaTfUQunXqVHWHPnWqAhPC6oarzJiaF17VXKQ
 PiIw3TcO+LSYOp2AAn7kR6I83son2eH/wmY/sE70pFdl8ZA1HCi+LrxIV+1WSpzXO972
 5ADKSV4Mh7X0u7ebZym858p0xAon29pAcTqkwObDfxxwLvDclVS+Ucsmebg0fBJ1AYd7
 3ftIyhwti1aBPAGuV5kvd8EMtPoiT9nyqJLvHhF3cGYiTmIcTwyt0i9z5OUwgSLbLyU7
 rP4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=0+YsX+o473T2NSxDjg19EzXDhc/M0UTineQK4sWEohs=;
 b=U1k2GH3cJx3192bUt4GTHURI+SEqjEXviVpwvdVnmpmcaPV57BqYs6wNyy8Wv81Iw+
 oGVcDSR6JAgiPtdckJPiPLDJxMOBguSmMq/HwreKrnjdaGrTHxvE2tCTj1b+jsk0+8sp
 yo43XxpOo0/UpQEcaocYHauQT8aWDc4yeZitq91CzYJjxTZa2fyBFlBPTJwh4yxxAATR
 LkK59K1biwjTPJ2PIKMb7h0Xl8agp1kTRt98hc0mKN/EjiKiZTliGJA/roUWmqsDHluh
 ROFVfQPcHX9Wyh8CPZwConGE1Obl7BwrGQ+HXnSt/1mnJ9VZtRyVZmSSTEGNgppCZuQ9
 yDXQ==
X-Gm-Message-State: ANhLgQ2Cmk7Ni6l675Fi+ULl5RzxMAK3du60d+ZwZdebHEkUHdLsolxD
 KTpRNyKhdEP/Ozl2Dm1XBtALag==
X-Google-Smtp-Source: ADFU+vthE5fCx4q0odJfvL72atubx/ParF0E7oY61waRrb6Fc0mMmDbeWNzG6CWleKkGdLje2WSyIw==
X-Received: by 2002:a05:6000:1008:: with SMTP id
 a8mr12176991wrx.8.1584104110364; 
 Fri, 13 Mar 2020 05:55:10 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id g12sm5140784wrm.87.2020.03.13.05.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Mar 2020 05:55:09 -0700 (PDT)
Date: Fri, 13 Mar 2020 12:55:08 +0000
From: Leif Lindholm <leif@nuviainc.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>, agraf@csgraf.de,
 pjones@redhat.com, mjg59@google.com, phcoder@gmail.com,
 Milan Broz <gmazyland@gmail.com>
Subject: Re: [PATCH v3 1/5] efi: Always try to allocate heap size of 1.6GB
Message-ID: <20200313125508.GO23627@bivouac.eciton.net>
References: <cover.1583866610.git.ps@pks.im>
 <c783f34d70e8ac236ed8b29d3a31967c64b79a0e.1583866610.git.ps@pks.im>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c783f34d70e8ac236ed8b29d3a31967c64b79a0e.1583866610.git.ps@pks.im>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::441
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Mar 2020 12:55:15 -0000

On Tue, Mar 10, 2020 at 19:58:28 +0100, Patrick Steinhardt wrote:
> By default, GRUB will allocate a quarter of the pages it got available
> in the EFI subsystem. On many current systems, this will amount to
> roughly 800MB of RAM assuming an address space of 32 bits. This is
> plenty for most use cases, but it doesn't suffice when using full disk
> encryption with a key derival function based on Argon2.
> 
> Besides the usual iteration count known from PBKDF2, Argon2 introduces
> two additional parameters "memory" and "parallelism". While the latter
> doesn't really matter to us, the memory parameter is quite interesting.
> If encrypting a partition with LUKS2 using Argon2 as KDF, then
> cryptsetup will default to a memory parameter of 1GB. Meaning we need to
> allocate a buffer of 1GB in size in order to be able to derive the key,
> which definitely won't squeeze into the limit of 800MB.
> 
> To prepare for Argon2, this commit reworks the memory allocation
> algorithm for EFI platforms. Instead of trying to allocate a quarter of
> memory available, let's instead introduce a constant target amount of
> bytes that we try to allocate. The target is set to the previous value
> of MAX_HEAP_SIZE, which amounts to 1.6GB and thus sufficiently high to
> accomodate for both Argon2 as well as other functionality. The value is
> then clamped to at most half of available memory but at least 100MB.

Thanks for this, but it doesn't fully resolve my concerns.
Comments below.

> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  grub-core/kern/efi/mm.c | 21 +++++++++++----------
>  1 file changed, 11 insertions(+), 10 deletions(-)
> 
> diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
> index b02fab1b1..367a726c6 100644
> --- a/grub-core/kern/efi/mm.c
> +++ b/grub-core/kern/efi/mm.c
> @@ -39,8 +39,8 @@
>  #define MEMORY_MAP_SIZE	0x3000
>  
>  /* The minimum and maximum heap size for GRUB itself.  */
> -#define MIN_HEAP_SIZE	0x100000
> -#define MAX_HEAP_SIZE	(1600 * 0x100000)
> +#define MIN_HEAP_PAGES		BYTES_TO_PAGES(       0x100000)
> +#define TARGET_HEAP_PAGES	BYTES_TO_PAGES(1600 * 0x100000)
>  
>  static void *finish_mmap_buf = 0;
>  static grub_efi_uintn_t finish_mmap_size = 0;
> @@ -559,7 +559,7 @@ grub_efi_mm_init (void)
>    grub_efi_uintn_t map_size;
>    grub_efi_uintn_t desc_size;
>    grub_efi_uint64_t total_pages;
> -  grub_efi_uint64_t required_pages;
> +  grub_efi_uint64_t target_heap_pages;
>    int mm_status;
>  
>    /* Prepare a memory region to store two memory maps.  */
> @@ -599,14 +599,15 @@ grub_efi_mm_init (void)
>    filtered_memory_map_end = filter_memory_map (memory_map, filtered_memory_map,
>  					       desc_size, memory_map_end);
>  
> -  /* By default, request a quarter of the available memory.  */
> +  /* By default, request TARGET_HEAP_PAGES pages. If that exceeds half of meory
> +   * available, clamp it, but request at least MIN_HEAP_PAGES. */
>    total_pages = get_total_pages (filtered_memory_map, desc_size,
>  				 filtered_memory_map_end);
> -  required_pages = (total_pages >> 2);
> -  if (required_pages < BYTES_TO_PAGES (MIN_HEAP_SIZE))
> -    required_pages = BYTES_TO_PAGES (MIN_HEAP_SIZE);
> -  else if (required_pages > BYTES_TO_PAGES (MAX_HEAP_SIZE))
> -    required_pages = BYTES_TO_PAGES (MAX_HEAP_SIZE);
> +  target_heap_pages = TARGET_HEAP_PAGES;
> +  if (target_heap_pages > (total_pages / 2))
> +    target_heap_pages = total_pages / 2;

If we can't get the amount we *need* for the new functionality, we
*still* go ahead and unconditionally reserve 50% of RAM?

I think a change this substantial, that is likely to break some
existing installations, needs to be conditionalised.

My idea was something along the lines of (pseudocode - coding style,
macro use and naming may or may not be suitable):

  target_heap_pages = MIN_HEAP_PAGES;
#ifdef GRUB_LUKS2_ARGON2_ENABLED
  target_heap_pages += GRUB_LUKS2_ARGON2_PAGES;
#endif

and then

  if (target_heap_pages > (total_pages >> 2)
    target_heap_pages = total_pages >> 2;

and then possibly

  if (target_heap_pages > MAX_HEAP_PAGES)
    target_heap_pages = MAX_HEAP_PAGES;


This for something simplistic with low risk, as we're so near release.

(Yes, this may mean we want to increase MIN_HEAP_PAGES, or add
some other intermediate #define as well.)

After 2.06 release I think I would like to look into the possibility
of something runtime-controllable, like having modules requesting
expansion of available heap space at load time.

Regards,

Leif

> +  if (target_heap_pages < MIN_HEAP_PAGES)
> +    target_heap_pages = MIN_HEAP_PAGES;
>  
>    /* Sort the filtered descriptors, so that GRUB can allocate pages
>       from smaller regions.  */
> @@ -614,7 +615,7 @@ grub_efi_mm_init (void)
>  
>    /* Allocate memory regions for GRUB's memory management.  */
>    add_memory_regions (filtered_memory_map, desc_size,
> -		      filtered_memory_map_end, required_pages);
> +		      filtered_memory_map_end, target_heap_pages);
>  
>  #if 0
>    /* For debug.  */
> -- 
> 2.25.1
> 

