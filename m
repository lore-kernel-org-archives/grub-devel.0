Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRVOj-0008RI-IC
	for mharc-grub-devel@gnu.org; Fri, 26 Aug 2022 05:13:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1oRVOh-0008OO-R9
 for grub-devel@gnu.org; Fri, 26 Aug 2022 05:13:03 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:43560)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1oRVOf-0007il-DD
 for grub-devel@gnu.org; Fri, 26 Aug 2022 05:13:03 -0400
Received: from mail-io1-f72.google.com (mail-io1-f72.google.com
 [209.85.166.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 1E02C3F46C
 for <grub-devel@gnu.org>; Fri, 26 Aug 2022 09:12:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1661505176;
 bh=xX/gyEWJFixqx9QZHYmMfH36BoF9rGp0rF2MgAqy9cY=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Cc:Content-Type;
 b=cm+2XHfHvsFW64ayAxwyxBY2iQ9HMpBc1sCdAZkVrE06AWFxpPjtv1WrSN+j+B1cC
 6b0WBgPtnuEAWVFhhFj/nuevCy9XA1Wm6WkkhfB+CYCdhSZQdhP05fq8lDsbjGcfut
 yJ8ri9Y3LNjBFDKKQqgAk8/IZWmIffwmYZmtXA9rbXr0tRfQ41B5EmQx8uwpZcTLyB
 c8mjAEtV/Ej2Pr0ZRf5KdZMwtoKxyvriL0z41P5OVUXp9KchKOpNZkJpiFHCUoVZXC
 rkf5O3nmZEwi6njEzvm8DKCsyFbM+8tYhqE1IHoMXszLIRzNzguwT0ctcEg4VLaIXT
 aeTgRDTliSK2Q==
Received: by mail-io1-f72.google.com with SMTP id
 b16-20020a5d8950000000b006891a850acfso591943iot.19
 for <grub-devel@gnu.org>; Fri, 26 Aug 2022 02:12:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc;
 bh=xX/gyEWJFixqx9QZHYmMfH36BoF9rGp0rF2MgAqy9cY=;
 b=Ef6eb5vq5g3CmgZCSQnnpXo1mIkVYeyanjWT8zyT68TM0pd0+36c/RdOnX4ZBv1DpL
 ccR4AQat5X7sCZcY3Do2UjKqyejzaW8SO/zyOTgW43iVtWbS246eATr3gnce9jHEOLKA
 rrWDS3PVTV/kNt22mjPisVxI9I1z9fK+DC4KhJIURWKsKAFf5Gx6/jrMt4PYzFZhYO3I
 qcG+7nfu8lTmEJy9qaa5sVoa2U5N94T2BIHW25gDQGwGMvmdiL9b3Zo8mAfk6eKrDzId
 DZv7JxC/vL46xNF5nHy64JGh2RX3WE2iR6FHut0pQHnqbUB3JimTryWbZ9C/QdkoPaaf
 Podw==
X-Gm-Message-State: ACgBeo306K7KcIMR8fesuIMkhCOnHWloE1z3vQUIQGJ0gqpvdyEdif17
 N6rx9F2qgh/pyIqJN5B0sBN6lmOg0rZAnVNP2232INTZIcMoAl+3HNXvmhRziNIHaxAlv9txK+x
 jJkgnVqlvPwD8PR5Y6cAjhzf+tx53YQtd65GMUGeE0F/u
X-Received: by 2002:a02:c488:0:b0:349:d527:eb13 with SMTP id
 t8-20020a02c488000000b00349d527eb13mr3473827jam.86.1661505174556; 
 Fri, 26 Aug 2022 02:12:54 -0700 (PDT)
X-Google-Smtp-Source: AA6agR57MwMGNBv6Chs8xDCeMPXb9PJGlGZPs3GS6bMIxWGMjpvUsebgJCcVGBMXt7KTYBDwyhqC93WUE0E9ra+ZyWY=
X-Received: by 2002:a02:c488:0:b0:349:d527:eb13 with SMTP id
 t8-20020a02c488000000b00349d527eb13mr3473822jam.86.1661505174320; Fri, 26 Aug
 2022 02:12:54 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1661487848.git.development@efficientek.com>
 <eed74ee4b128b11d8b2b75c992f2efa0f2d6c3b0.1661487848.git.development@efficientek.com>
In-Reply-To: <eed74ee4b128b11d8b2b75c992f2efa0f2d6c3b0.1661487848.git.development@efficientek.com>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Fri, 26 Aug 2022 10:12:18 +0100
Message-ID: <CADWks+aujGdbU5BqYthLoNmjFDPqE-YwZsQkqHD_SiSusaD9NQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] efi/chainloader: Do not require a valid $root when
 chainloading
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Ard Biesheuvel <ardb@kernel.org>, 
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=dimitri.ledkov@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 26 Aug 2022 09:13:04 -0000

Hi,

This is interesting. I had to work around this same issue in loopback
to allow chainloading from loopback devices see
https://github.com/rhboot/grub2/commit/0e5cb733f3cb227293ea58397ea10891519095f0



On Fri, 26 Aug 2022 at 05:34, Glenn Washburn
<development@efficientek.com> wrote:
>
> The EFI chainloader checks that a device path can be created for the $root
> device before allowing chainloading to a given file. This is probably to
> ensure that the given file can be accessed and loaded by the firmware.
> However, since GRUB is loading the image itself, the firmware need not
> be able to access the file location of the image. So remove this check.
>
> Also, this fixes an issue where chainloading an image file on a location
> that is accessible by the firmware, eg. (hd0,1)/efi/boot.efi, would
> fail when root is a location inaccessible by the firmware, eg. memdisk.
>
> Use GRUB_EFI_BYTES_TO_PAGES() instead of donig the calculation explicitly.
>
> Add comment noting the section where the load options for the chainloaded
> EFI application is constructed.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/loader/efi/chainloader.c | 31 +++++++++++-------------------
>  1 file changed, 11 insertions(+), 20 deletions(-)
>
> diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi/chainloader.c
> index 7557eb269b..5aac3c59fd 100644
> --- a/grub-core/loader/efi/chainloader.c
> +++ b/grub-core/loader/efi/chainloader.c
> @@ -32,6 +32,7 @@
>  #include <grub/efi/api.h>
>  #include <grub/efi/efi.h>
>  #include <grub/efi/disk.h>
> +#include <grub/efi/memory.h>
>  #include <grub/command.h>
>  #include <grub/i18n.h>
>  #include <grub/net.h>
> @@ -239,11 +240,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
>    if (! file)
>      goto fail;
>
> -  /* Get the root device's device path.  */
> -  dev = grub_device_open (0);
> -  if (! dev)
> -    goto fail;
> -
> +  dev = file->device;
>    if (dev->disk)
>      dev_handle = grub_efidisk_get_device_handle (dev->disk);
>    else if (dev->net && dev->net->server)
> @@ -267,18 +264,15 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
>    if (dev_handle)
>      dp = grub_efi_get_device_path (dev_handle);
>
> -  if (! dp)
> +  if (dp != NULL)
>      {
> -      grub_error (GRUB_ERR_BAD_DEVICE, "not a valid root device");
> -      goto fail;
> -    }
> -
> -  file_path = make_file_path (dp, filename);
> -  if (! file_path)
> -    goto fail;
> +      file_path = make_file_path (dp, filename);
> +      if (file_path == NULL)
> +       goto fail;
>
> -  grub_printf ("file path: ");
> -  grub_efi_print_device_path (file_path);
> +      grub_printf ("file path: ");
> +      grub_efi_print_device_path (file_path);
> +    }
>
>    size = grub_file_size (file);
>    if (!size)
> @@ -287,7 +281,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
>                   filename);
>        goto fail;
>      }
> -  pages = (((grub_efi_uintn_t) size + ((1 << 12) - 1)) >> 12);
> +  pages = (grub_efi_uintn_t) GRUB_EFI_BYTES_TO_PAGES (size);
>
>    status = efi_call_4 (b->allocate_pages, GRUB_EFI_ALLOCATE_ANY_PAGES,
>                               GRUB_EFI_LOADER_CODE,
> @@ -370,6 +364,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
>      }
>    loaded_image->device_handle = dev_handle;
>
> +  /* Build load options with arguments from chainloader command line. */
>    if (argc > 1)
>      {
>        int i, len;
> @@ -400,7 +395,6 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
>      }
>
>    grub_file_close (file);
> -  grub_device_close (dev);
>
>    /* We're finished with the source image buffer and file path now. */
>    efi_call_2 (b->free_pages, address, pages);
> @@ -411,9 +405,6 @@ grub_cmd_chainloader (grub_command_t cmd __attribute__ ((unused)),
>
>   fail:
>
> -  if (dev)
> -    grub_device_close (dev);
> -
>    if (file)
>      grub_file_close (file);
>
> --
> 2.34.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



-- 
okurrr,

Dimitri

