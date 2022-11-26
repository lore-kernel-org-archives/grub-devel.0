Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oyx7q-0005Nb-5g
	for mharc-grub-devel@gnu.org; Sat, 26 Nov 2022 10:29:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1oyx7n-0005NJ-5U
 for grub-devel@gnu.org; Sat, 26 Nov 2022 10:29:51 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <pete@akeo.ie>) id 1oyx7l-0007iu-35
 for grub-devel@gnu.org; Sat, 26 Nov 2022 10:29:50 -0500
Received: by mail-wr1-x42b.google.com with SMTP id g12so10596349wrs.10
 for <grub-devel@gnu.org>; Sat, 26 Nov 2022 07:29:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akeo.ie; s=google;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=/HqWyanaAHwEyNPuPhncejU1xW23/Ucoybz4YokIZHY=;
 b=ZvrvKIC2bmnMQNqkEb6s6RR28QUmC/atHlMnqwHvPUOYVodp029rGPXnK91fiIpqRM
 G2rQg1AGoGC7PTRDTnS0PhAdNiApj0t901Mx9xLowY36CgBGlD/p2d85+kLXCIoN+aA6
 xab2cpz5Cjy4gtjQkVOPOKQmwBWxMwcVS/eP0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=/HqWyanaAHwEyNPuPhncejU1xW23/Ucoybz4YokIZHY=;
 b=Qbl0+FEGYWB+5kztyXGQkKTpPXRskA4dahEfPeP7g+tuGLkf5LseTTmf8S+zCiZKWI
 DDJ/Dz9f0aqrohPAHxTBQ/fDj6/lIkIHbgIcfZc51uFS0u3ahOo1eJTaarZZifjw92LR
 3b9wI9gkI3KkpLwWnYZkx4ji4MxP3fsOTUPMWPfziX/+pyyJa/XgsP3FnZcV62GjBFAg
 bffhKlUqB8pU3vB67oSeRky+NTk3ZX/By+DLH7LilLF2xhnGpgFqCrnsvLMJNw16pu/g
 twpRpjtTTpQL/fEdg62muNySVvxqsu1gqy0BMZha/rbqYZ1oMb++YXm+1fMypn4vJkjz
 Hfaw==
X-Gm-Message-State: ANoB5plc6RA6YszOrRXRjokEZ1xq9mt8UWrP1e/8xOfwCo4hFZduYc8d
 Auk3gIGwh3Le2x390nl7m+wUIkSomr3vqKAr
X-Google-Smtp-Source: AA0mqf4pHhg2+qR0Fpc9yNHDJJDLyxO8EI07QxdtGOakBTgGqcz8zSSBkSToAIPslN7wJaGGX5anZw==
X-Received: by 2002:a5d:5c01:0:b0:241:cb9b:b79d with SMTP id
 cc1-20020a5d5c01000000b00241cb9bb79dmr22043929wrb.711.1669476586753; 
 Sat, 26 Nov 2022 07:29:46 -0800 (PST)
Received: from [10.0.0.104] (ip-84-203-35-79.broadband.digiweb.ie.
 [84.203.35.79]) by smtp.gmail.com with ESMTPSA id
 f13-20020a05600c4e8d00b003c6c182bef9sm17153131wmq.36.2022.11.26.07.29.46
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 26 Nov 2022 07:29:46 -0800 (PST)
Message-ID: <fbba8126-55d7-adcd-9e77-944a750a53e0@akeo.ie>
Date: Sat, 26 Nov 2022 15:29:46 +0000
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:102.0) Gecko/20100101
 Thunderbird/102.5.0
Subject: Re: [PATCH v2 3/3] grub-mkrescue: Search by file UUID file rather
 than partition UUID for EFI boot
Content-Language: en-GB
To: Grub-devel <grub-devel@gnu.org>
References: <20221125172217.936-1-pete@akeo.ie>
 <20221125172217.936-4-pete@akeo.ie>
From: Pete Batard <pete@akeo.ie>
In-Reply-To: <20221125172217.936-4-pete@akeo.ie>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42b; envelope-from=pete@akeo.ie;
 helo=mail-wr1-x42b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 26 Nov 2022 15:29:51 -0000

Just noticed that there's a typo in the title ("file UUID file") so 
please make sure to remove one of the "file" from the commit title if 
this patch does get validated for integration.

Thanks,

/Pete


On 2022.11.25 17:22, Pete Batard wrote:
> The final piece needed to add UEFI file system transposition support is to
> ensure the boot media can be located regardless of how the boot partition
> was instantiated. Especially, we do not want to be reliant on brittle
> partition UUIDs, as these only work if a boot media is duplicated at the
> block level and not at the file system level.
> 
> To accomplish this for EFI boot, we now create a UUID file in a .disk/
> directory, that can then be searched for.
> 
> Note: The switch from make_image_fwdisk_abs() to make_image_abs() is
> needed in order to use the search functionality.
> 
> Signed-off-by: Pete Batard <pete@akeo.ie>
> ---
>   util/grub-mkrescue.c | 47 ++++++++++++++++++++++++++++++++++++--------
>   1 file changed, 39 insertions(+), 8 deletions(-)
> 
> diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c
> index 4596f0ea7..fcb72609b 100644
> --- a/util/grub-mkrescue.c
> +++ b/util/grub-mkrescue.c
> @@ -261,7 +261,26 @@ make_image_abs (enum grub_install_plat plat,
>     load_cfg = grub_util_make_temporary_file ();
>   
>     load_cfg_f = grub_util_fopen (load_cfg, "wb");
> -  fprintf (load_cfg_f, "search --fs-uuid --set=root %s\n", iso_uuid);
> +  /*
> +   * A UEFI bootable media should support file system transposition (e.g. extracting
> +   * an ISO9660 content to a FAT32 media that was formatted by the user). Therefore,
> +   * for EFI platforms, we search for a specific UUID file rather than a partition UUID.
> +   */
> +  switch (plat)
> +    {
> +      case GRUB_INSTALL_PLATFORM_I386_EFI:
> +      case GRUB_INSTALL_PLATFORM_X86_64_EFI:
> +      case GRUB_INSTALL_PLATFORM_IA64_EFI:
> +      case GRUB_INSTALL_PLATFORM_ARM_EFI:
> +      case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> +      case GRUB_INSTALL_PLATFORM_RISCV32_EFI:
> +      case GRUB_INSTALL_PLATFORM_RISCV64_EFI:
> +	fprintf (load_cfg_f, "search --set=root --file /.disk/%s.uuid\n", iso_uuid);
> +	break;
> +      default:
> +	fprintf (load_cfg_f, "search --set=root --fs-uuid %s\n", iso_uuid);
> +	break;
> +    }
>     fprintf (load_cfg_f, "set prefix=(${root})/boot/grub\n");
>   
>     write_part (load_cfg_f, source_dirs[plat]);
> @@ -745,10 +764,11 @@ main (int argc, char *argv[])
>         || source_dirs[GRUB_INSTALL_PLATFORM_RISCV32_EFI]
>         || source_dirs[GRUB_INSTALL_PLATFORM_RISCV64_EFI])
>       {
> +      FILE *f;
>         char *efidir_efi = grub_util_path_concat (2, iso9660_dir, "efi");
>         char *efidir_efi_boot = grub_util_path_concat (3, iso9660_dir, "efi", "boot");
>         char *imgname, *img32, *img64, *img_mac = NULL;
> -      char *efiimgfat;
> +      char *efiimgfat, *iso_uuid_file, *diskdir, *diskdir_uuid;
>         grub_install_mkdir_p (efidir_efi_boot);
>   
>         grub_install_push_module ("part_gpt");
> @@ -757,36 +777,47 @@ main (int argc, char *argv[])
>         /* Many modern UEFI systems also have native support for NTFS */
>         grub_install_push_module ("ntfs");
>   
> +      /* Create a '.disk/<TIMEBASED_UUID>.uuid' file that can be used to locate the boot media. */
> +      diskdir = grub_util_path_concat (2, iso9660_dir, ".disk");
> +      grub_install_mkdir_p (diskdir);
> +      iso_uuid_file = xasprintf ("%s.uuid", iso_uuid);
> +      diskdir_uuid = grub_util_path_concat (2, diskdir, iso_uuid_file);
> +      f = grub_util_fopen (diskdir_uuid, "wb");
> +      fclose (f);
> +      free (iso_uuid_file);
> +      free (diskdir_uuid);
> +      free (diskdir);
> +
>         imgname = grub_util_path_concat (2, efidir_efi_boot, "bootia64.efi");
>         make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_IA64_EFI, "ia64-efi", imgname);
>         free (imgname);
>   
>         grub_install_push_module ("part_apple");
>         img64 = grub_util_path_concat (2, efidir_efi_boot, "bootx64.efi");
> -      make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_X86_64_EFI, "x86_64-efi", img64);
> +      make_image_abs (GRUB_INSTALL_PLATFORM_X86_64_EFI, "x86_64-efi", img64);
>         grub_install_pop_module ();
>   
>         grub_install_push_module ("part_apple");
>         img32 = grub_util_path_concat (2, efidir_efi_boot, "bootia32.efi");
> -      make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_I386_EFI, "i386-efi", img32);
> +      make_image_abs (GRUB_INSTALL_PLATFORM_I386_EFI, "i386-efi", img32);
>         grub_install_pop_module ();
>   
>         imgname = grub_util_path_concat (2, efidir_efi_boot, "bootarm.efi");
> -      make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_ARM_EFI, "arm-efi", imgname);
> +      make_image_abs (GRUB_INSTALL_PLATFORM_ARM_EFI, "arm-efi", imgname);
>         free (imgname);
>   
>         imgname = grub_util_path_concat (2, efidir_efi_boot, "bootaa64.efi");
> -      make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_ARM64_EFI, "arm64-efi",
> +      make_image_abs (GRUB_INSTALL_PLATFORM_ARM64_EFI, "arm64-efi",
>   			     imgname);
>         free (imgname);
>   
>         imgname = grub_util_path_concat (2, efidir_efi_boot, "bootriscv32.efi");
> -      make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_RISCV32_EFI, "riscv32-efi",
> +      make_image_abs (GRUB_INSTALL_PLATFORM_RISCV32_EFI, "riscv32-efi",
>   			     imgname);
>         free (imgname);
>   
>         imgname = grub_util_path_concat (2, efidir_efi_boot, "bootriscv64.efi");
> -      make_image_fwdisk_abs (GRUB_INSTALL_PLATFORM_RISCV64_EFI, "riscv64-efi",
> +      make_image_abs (GRUB_INSTALL_PLATFORM_RISCV64_EFI, "riscv64-efi",
>   			     imgname);
>         free (imgname);
>   


