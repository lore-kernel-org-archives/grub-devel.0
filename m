Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1of0jd-0003TZ-Iy
	for mharc-grub-devel@gnu.org; Sun, 02 Oct 2022 11:18:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48166)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1of0jc-0003TQ-4q
 for grub-devel@gnu.org; Sun, 02 Oct 2022 11:18:28 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:40757)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1of0jX-0004kM-Ua
 for grub-devel@gnu.org; Sun, 02 Oct 2022 11:18:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1664723901;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=k90IvXrvOwrmdjfgK6Jis4dvsR5U+AlQPdSuSK5h86k=;
 b=ZgE5RQBMQNjrVKVYqKkDDhKAeh2/ug9kZdurK/q7b+OwPkWXmC200UirA9ih2DVxPMDoIR
 z6EpYPTMYufBCH+kzf15fxqVkCrGMrQuqlRYPyzV5tV16cY5+qkAoJ4gYgotaRR4kwwlLT
 GfBw7jZNS9cYqtudeB4KUxPmen31cnE=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-457-BQ_j5wT8N5-VCXVlIVUtDQ-1; Sun, 02 Oct 2022 11:18:20 -0400
X-MC-Unique: BQ_j5wT8N5-VCXVlIVUtDQ-1
Received: by mail-lj1-f198.google.com with SMTP id
 q22-20020a2eb4b6000000b0026befa4f871so2238373ljm.18
 for <grub-devel@gnu.org>; Sun, 02 Oct 2022 08:18:19 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date;
 bh=k90IvXrvOwrmdjfgK6Jis4dvsR5U+AlQPdSuSK5h86k=;
 b=vWfn5jmTxfgdi7F7sjPIsxgDExAxkidhRbQfT7VCwVAxHait5E1seQ8YTIL9XzCEOf
 0SbimKiZXdZvhfrNRg3b+VPDSr/rqjabY9dd6pdzmDmdELpVCfE7x950SCQAVRxrbdFT
 ZqkHqdu/yYFFABbMR79DgEqBwGa0sT6pNz7IcdJv33QJ50EmPoCXXx8mxc/MSapxPJMe
 ZlP7QrVz+xVLk6XIILdM4cR7RMmzK1rhfEtiZc1f2B5KmYbC4h4w/9tWP9nKz5rmakM+
 9Vjr91cdlc5ubJeoW6X5LA6hJ+FAFa2yHFjQSZhEUK/Dqn8MBePp2yzvk8YFRGJkePkE
 C4dw==
X-Gm-Message-State: ACrzQf0tTM3YelT9QtXmBT1TpyLwuwyjYtNWo5LsYMsI5b+YvWzJWHXi
 v1Uf0hyh87op86piHVDEygZ6/7sIFtFjU316psTRww0T5JnTgm6IWxJaRc5pLMhMZeqt709VSsS
 sG0sNomngY2XJqZ3fCePBEvEOde8=
X-Received: by 2002:ac2:5e61:0:b0:4a2:2ab1:4678 with SMTP id
 a1-20020ac25e61000000b004a22ab14678mr1693251lfr.400.1664723898396; 
 Sun, 02 Oct 2022 08:18:18 -0700 (PDT)
X-Google-Smtp-Source: AMsMyM4vTS2LFal8YHYMK1EpeP4cyo4pMvWdTMrz/nTce9BPq5bNuFDREGKdy9vHSAk1WDHR4inWF2o7zyFysQMfnKE=
X-Received: by 2002:ac2:5e61:0:b0:4a2:2ab1:4678 with SMTP id
 a1-20020ac25e61000000b004a22ab14678mr1693241lfr.400.1664723897944; Sun, 02
 Oct 2022 08:18:17 -0700 (PDT)
MIME-Version: 1.0
References: <CA+bRGFrwT4nBvghC9J2=iua8LH6d=pfqjfCkfMNSEtDsgPvGyw@mail.gmail.com>
In-Reply-To: <CA+bRGFrwT4nBvghC9J2=iua8LH6d=pfqjfCkfMNSEtDsgPvGyw@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
Date: Sun, 2 Oct 2022 17:18:05 +0200
Message-ID: <CA+bRGFoNcczZhKyOWmi-yAkj9=4w-gQxa7euNwo0+dEuuxQnbg@mail.gmail.com>
Subject: Re: [PATCH] efi/chainloader: fix device path handed to loaded image
To: grub-devel@gnu.org
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 02 Oct 2022 15:18:28 -0000

According to UEFI Specification Version 2.9, Section 10.3.5
multiple File nodes are allowed in the path.  So this is not really
a bug.
I suspect the problem is at the consumer side where the string is generated.

Thanks,
Oliver

On Fri, Sep 30, 2022 at 4:51 PM Oliver Steffen <osteffen@redhat.com> wrote:
>
> Do not split the path on the filesystem into directory
> and filename, and do not add them as two separate device
> path nodes.  Instead add one node for the full path.
>
> When chain loading an efi binary the path constructed
> currently is, for example:
> /ACPI(a0341d0,0)/PCI(2,1f)/Sata(0,ffff,0)/File(\efi\Linux)/File(vmlinuz.efi)/EndEntire
> This is interpreted by the firmware as:
> PciRoot(0x0)/Pci(0x1F,0x2)/Sata(0x0,0xFFFF,0x0)/\efi\Linux/vmlinuz.efi
> Which is invalid because it contains a / where a \ belongs.
> This / is in fact the device path node separator, and is not part of
> any File() path node.
> Using one node for the full path on the filesystem results in:
> PciRoot(0x0)/Pci(0x1F,0x2)/Sata(0x0,0xFFFF,0x0)/\efi\Linux\vmlinuz.efi
>
> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> ---
>  grub-core/loader/efi/chainloader.c | 10 +---------
>  1 file changed, 1 insertion(+), 9 deletions(-)
>
> diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi/chainloader.c
> index 7557eb269..6276cf491 100644
> --- a/grub-core/loader/efi/chainloader.c
> +++ b/grub-core/loader/efi/chainloader.c
> @@ -170,7 +170,6 @@ make_file_path (grub_efi_device_path_t *dp, const char *filename)
>      }
>
>    /* File Path is NULL terminated. Allocate space for 2 extra characters */
> -  /* FIXME why we split path in two components? */
>    file_path = grub_malloc (size
>                            + ((grub_strlen (dir_start) + 2)
>                               * GRUB_MAX_UTF16_PER_UTF8
> @@ -186,19 +185,12 @@ make_file_path (grub_efi_device_path_t *dp, const char *filename)
>                                   + ((char *) d - (char *) dp));
>    grub_efi_print_device_path (d);
>    if (copy_file_path ((grub_efi_file_path_device_path_t *) d,
> -                     dir_start, dir_end - dir_start) != GRUB_ERR_NONE)
> +                     dir_start, grub_strlen(dir_start)) != GRUB_ERR_NONE)
>      {
> - fail:
>        grub_free (file_path);
>        return 0;
>      }
>
> -  /* Fill the file path for the file.  */
> -  d = GRUB_EFI_NEXT_DEVICE_PATH (d);
> -  if (copy_file_path ((grub_efi_file_path_device_path_t *) d,
> -                     dir_end + 1, grub_strlen (dir_end + 1)) != GRUB_ERR_NONE)
> -    goto fail;
> -
>    /* Fill the end of device path nodes.  */
>    d = GRUB_EFI_NEXT_DEVICE_PATH (d);
>    d->type = GRUB_EFI_END_DEVICE_PATH_TYPE;
> --
> 2.37.3
>


