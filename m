Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3EZD-0003zA-9E
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2021 05:19:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50918)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1m3EZ8-0003yx-B1
 for grub-devel@gnu.org; Tue, 13 Jul 2021 05:18:58 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:42297 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1m3EZ6-0008S0-8f
 for grub-devel@gnu.org; Tue, 13 Jul 2021 05:18:58 -0400
Received: from [141.14.220.45] (g45.guest.molgen.mpg.de [141.14.220.45])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id C6F3D61E64846;
 Tue, 13 Jul 2021 11:18:42 +0200 (CEST)
Subject: Re: [PATCH 2/2] efi: Print an error if boot to firmware setup is not
 supported
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Peter Robinson <pbrobinson@gmail.com>, Alberto Ruiz <aruiz@gnome.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Paul Whalen <pwhalen@fedoraproject.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20210706090215.3724658-1-javierm@redhat.com>
 <20210706090215.3724658-3-javierm@redhat.com>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <5e07b8fd-fd14-0ab5-b3e6-ec5cd83a3858@molgen.mpg.de>
Date: Tue, 13 Jul 2021 11:18:41 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <20210706090215.3724658-3-javierm@redhat.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1.479,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Tue, 13 Jul 2021 09:18:58 -0000

Dear Javier,


Thank you for this patch.


Am 06.07.21 um 11:02 schrieb Javier Martinez Canillas:
> The "fwsetup" command is only registered if the firmware supports booting
> to the firmware setup UI. But it could be possible that the GRUB config
> already contains a "fwsetup" entry, because it was generated in a machine
> that has support for this feature.
> 
> To prevent users getting a "can't find command `fwsetup`" error if it is
> not supported by the firmware, let's just always register the command but
> print a more accurate message if the firmware doesn't support this option.

(I’d always paste the message in the commit message too.)

> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
> 
>   grub-core/commands/efi/efifwsetup.c | 43 +++++++++++++++--------------
>   1 file changed, 23 insertions(+), 20 deletions(-)
> 
> diff --git a/grub-core/commands/efi/efifwsetup.c b/grub-core/commands/efi/efifwsetup.c
> index eaca0328388..328c45e82e0 100644
> --- a/grub-core/commands/efi/efifwsetup.c
> +++ b/grub-core/commands/efi/efifwsetup.c
> @@ -27,6 +27,25 @@
>   
>   GRUB_MOD_LICENSE ("GPLv3+");
>   
> +static grub_efi_boolean_t
> +efifwsetup_is_supported (void)
> +{
> +  grub_efi_uint64_t *os_indications_supported = NULL;
> +  grub_size_t oi_size = 0;
> +  grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
> +
> +  grub_efi_get_variable ("OsIndicationsSupported", &global, &oi_size,
> +			 (void **) &os_indications_supported);
> +
> +  if (!os_indications_supported)
> +    return 0;
> +
> +  if (*os_indications_supported & GRUB_EFI_OS_INDICATIONS_BOOT_TO_FW_UI)
> +    return 1;
> +
> +  return 0;
> +}
> +
>   static grub_err_t
>   grub_cmd_fwsetup (grub_command_t cmd __attribute__ ((unused)),
>   		  int argc __attribute__ ((unused)),
> @@ -38,6 +57,10 @@ grub_cmd_fwsetup (grub_command_t cmd __attribute__ ((unused)),
>     grub_size_t oi_size;
>     grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
>   
> +  if (!efifwsetup_is_supported ())
> +	  return grub_error (GRUB_ERR_INVALID_COMMAND,
> +			     N_("Reboot to firmware setup is not supported"));
> +

I’d add: “… by the current firmware”, so it’s clear where to look.


Kind regards,

Paul


>     grub_efi_get_variable ("OsIndications", &global, &oi_size,
>   			 (void **) &old_os_indications);
>   
> @@ -56,28 +79,8 @@ grub_cmd_fwsetup (grub_command_t cmd __attribute__ ((unused)),
>   
>   static grub_command_t cmd = NULL;
>   
> -static grub_efi_boolean_t
> -efifwsetup_is_supported (void)
> -{
> -  grub_efi_uint64_t *os_indications_supported = NULL;
> -  grub_size_t oi_size = 0;
> -  grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
> -
> -  grub_efi_get_variable ("OsIndicationsSupported", &global, &oi_size,
> -			 (void **) &os_indications_supported);
> -
> -  if (!os_indications_supported)
> -    return 0;
> -
> -  if (*os_indications_supported & GRUB_EFI_OS_INDICATIONS_BOOT_TO_FW_UI)
> -    return 1;
> -
> -  return 0;
> -}
> -
>   GRUB_MOD_INIT (efifwsetup)
>   {
> -  if (efifwsetup_is_supported ())
>       cmd = grub_register_command ("fwsetup", grub_cmd_fwsetup, NULL,
>   				 N_("Reboot into firmware setup menu."));
>   
> 

