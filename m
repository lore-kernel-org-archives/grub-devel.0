Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q1s86-0007Hc-31
	for mharc-grub-devel@gnu.org; Wed, 24 May 2023 13:18:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q1s85-0007HJ-98
 for grub-devel@gnu.org; Wed, 24 May 2023 13:18:29 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1q1s83-0006AT-NG
 for grub-devel@gnu.org; Wed, 24 May 2023 13:18:29 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id C1F9963C6C
 for <grub-devel@gnu.org>; Wed, 24 May 2023 17:18:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31770C433EF
 for <grub-devel@gnu.org>; Wed, 24 May 2023 17:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1684948705;
 bh=8xwyPRVsCwSXRq1c8v53T25eshcTpqsXhS3fEuGHha0=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=mwstUvgT1vOxZ5QTXN+LLJRfmEbzvRLi3f5JMkZr4ng9Gh2aztXfy5WGsPVPDn4ne
 DxFd9E7PmHPfMSOTyg/BciPTOo/nj7Nyfg1zMptRX/wC4dVct/SLB+jNyI89Oe+qEZ
 SG/173GpY+lQEpLDqJ8YTuKkTHcEZW4FjSrTvWSpOrVQlSl8U7zGLCAOxbbdTFtNod
 VMN0pf136lfPVTX/Rmf7Izy8kakLCYL20Kd3NPAYYM0r7RqT3eON17+mhbl58WWxW/
 6+mQZ4Xw/qi/yWUw+PG494CoqIYTMaUtwmy6YVozjd3HwRoGKUXY4GhKu9Jgqc5Sq+
 Jx2EnfMrjtmtw==
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-4f00d41df22so58257e87.1
 for <grub-devel@gnu.org>; Wed, 24 May 2023 10:18:25 -0700 (PDT)
X-Gm-Message-State: AC+VfDw8u/aqMjp3KbdOOYJm/5dF7GD5sL//wCieeY13maKXUu9kcmHh
 eL4W3eS1sim7nrsqLt7osy86qC735IUhn6Luvz8=
X-Google-Smtp-Source: ACHHUZ5YhuqhpiGoqgu5MPVe9olS+aV1NYiJOIIywsfFSsCE1lPmW24uZwd6w3PvcCJwEzfcEdAI0zBlhnp3Q0mZzHQ=
X-Received: by 2002:a19:7518:0:b0:4d8:5de4:e3b4 with SMTP id
 y24-20020a197518000000b004d85de4e3b4mr52047lfe.1.1684948703197; Wed, 24 May
 2023 10:18:23 -0700 (PDT)
MIME-Version: 1.0
References: <20230524171529.974233-1-ardb@kernel.org>
In-Reply-To: <20230524171529.974233-1-ardb@kernel.org>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Wed, 24 May 2023 19:18:11 +0200
X-Gmail-Original-Message-ID: <CAMj1kXE+cyHs_cMOh0NmsJ2TwPWWO7RBWZrQKKDUcAaM1q_35w@mail.gmail.com>
Message-ID: <CAMj1kXE+cyHs_cMOh0NmsJ2TwPWWO7RBWZrQKKDUcAaM1q_35w@mail.gmail.com>
Subject: Re: [PATCH] efi: Handle NULL return value when getting loaded image
 protocol
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Wed, 24 May 2023 17:18:29 -0000

On Wed, 24 May 2023 at 19:15, Ard Biesheuvel <ardb@kernel.org> wrote:
>
> The EFI spec mandates that the handle produced by the LoadImage boot
> service has a LoadedImage protocol instance installed on it, but for
> robustness, we should still deal with a NULL return value from the
> helper routine that obtains this protocol pointer.
>
> If this happens, don't try to start the image but unload it and return
> an error.
>
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>  grub-core/loader/efi/linux.c | 6 ++++++
>  1 file changed, 6 insertions(+)
>
> diff --git a/grub-core/loader/efi/linux.c b/grub-core/loader/efi/linux.c
> index 90ad1a7b82a76066..b434c56ae67d665e 100644
> --- a/grub-core/loader/efi/linux.c
> +++ b/grub-core/loader/efi/linux.c
> @@ -214,6 +214,11 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
>
>    /* Convert command line to UCS-2 */
>    loaded_image = grub_efi_get_loaded_image (image_handle);
> +  if (loaded_image == NULL)
> +    {
> +      grub_error (GRUB_ERR_BAD_FIRMWARE, "missing loaded_image proto");
> +      goto unload;
> +    }
>    loaded_image->load_options_size = len =
>      (grub_strlen (args) + 1) * sizeof (grub_efi_char16_t);
>    loaded_image->load_options =
> @@ -228,6 +233,7 @@ grub_arch_efi_linux_boot_image (grub_addr_t addr, grub_size_t size, char *args)
>    grub_dprintf ("linux", "starting image %p\n", image_handle);
>    status = b->start_image (image_handle, 0, NULL);
>
> +unload:

Uhm this is slightly bogus - apologies. The free_pages call still
dereferences loaded_image

I'll send a v2 right away.

>    /* When successful, not reached */
>    b->unload_image (image_handle);
>    grub_efi_free_pages ((grub_addr_t) loaded_image->load_options,
> --
> 2.39.2
>

