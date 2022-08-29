Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oSWXt-0001g7-I8
	for mharc-grub-devel@gnu.org; Mon, 29 Aug 2022 00:38:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56270)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSWXr-0001fx-VZ
 for grub-devel@gnu.org; Mon, 29 Aug 2022 00:38:43 -0400
Received: from mail-vs1-xe2b.google.com ([2607:f8b0:4864:20::e2b]:36673)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oSWXq-0005DV-2P
 for grub-devel@gnu.org; Mon, 29 Aug 2022 00:38:43 -0400
Received: by mail-vs1-xe2b.google.com with SMTP id o123so7210050vsc.3
 for <grub-devel@gnu.org>; Sun, 28 Aug 2022 21:38:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=UasrSA151/CaHzprbuuh0Yx+vIoKCw7KUBTgqUV02DA=;
 b=PEHYFeBAwepNWPUvESbhBzKfy4VKRQ60B5tyo49cFFUbFzu+dv2YY54U7lwFosLARF
 2m1TxS27wrs7CbTgqcztEVJrQN3gJAFj376Kt7GDPuRQ51d1tuselma/e+Ibs3bnmRrR
 jUkTQDFjxcjyNoOyTJ319nznv89HoJl+63Rmf5jW6UTB3INIld4+5yOW5a+OK+y5Mo+8
 EKVfeZzqyLRu8kdkvfn5+VEG6LRH0DR0pBa/Ib7ErFPpeaeZ4Hy2hQNMyk0sbZdut4eY
 efgWNEEFffw25Ytm6H29mx3/wJtETEuwvIEn2oEI1Ya6KibM94duMZ/iJ6eMdqMGkH8D
 /ALg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=UasrSA151/CaHzprbuuh0Yx+vIoKCw7KUBTgqUV02DA=;
 b=JLDTXUMG6qTqlVRYETv3ObGpGs4xxN+eTarCWV6B/3Skn3JUCrWZBJFdCr4UW3enIK
 8ZC2/cWDPcvRgUgcn38XbTHNDNQGblWM3dKqNsjarUGoDhXyJfPz8gwax+wiTm3+EM62
 MzoilvBmY/43u9awXAQTyIJ0HQOSQgkZ1Exa8qociBA8aSumir6qrFu8quvfkWpSy0DR
 JMcpMjImBGXKBDfSgQyYpc/OqLqH4bt/8lhvMLzKkfDMxLuBu3JAEFeqtXbVbc0JnrIR
 ugYoCAFruR3TenR0vRGSxkBQepTmG7p+CZow/j6IE0uxMiNztaU3cveI7l60Sr0WDtah
 jmfg==
X-Gm-Message-State: ACgBeo1zB57w4VWPWZdNech3uYxmlvdMXlfC1XSfQHetky6xOP9EACLz
 W9kJ6XjdlaRcHaVyg4QVaVBjcije/PThEA==
X-Google-Smtp-Source: AA6agR7qcrmBu1JrNThKuDZBDD8YOoy+Pu9w7nNyeo1tq5aBrnOA9zH+ag092+kX0USgpIlyrlCGjQ==
X-Received: by 2002:a67:df19:0:b0:390:387e:f5dc with SMTP id
 s25-20020a67df19000000b00390387ef5dcmr2478521vsk.43.1661747920890; 
 Sun, 28 Aug 2022 21:38:40 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 c129-20020a1f4e87000000b003944f0f4de0sm796436vkb.28.2022.08.28.21.38.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 28 Aug 2022 21:38:40 -0700 (PDT)
Date: Sun, 28 Aug 2022 23:38:37 -0500
From: Glenn Washburn <development@efficientek.com>
To: Flavio Suligoi <f.suligoi@asem.it>, Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 1/2] efi: add non-volatile parameter to
 grub_efi_set_variable
Message-ID: <20220828233837.346d3fea@crass-HP-ZBook-15-G2>
In-Reply-To: <1588172050-9602-1-git-send-email-f.suligoi@asem.it>
References: <1588172050-9602-1-git-send-email-f.suligoi@asem.it>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e2b;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe2b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 29 Aug 2022 04:38:44 -0000

Hi Flavio,

I saw this while searching for some old patches and I think something
like this patch series would be a good addition to GRUB.

On Wed, 29 Apr 2020 16:54:09 +0200
Flavio Suligoi <f.suligoi@asem.it> wrote:

> The current version of the function:
> 
> grub_efi_set_variable
> 
> always set an EFI variable as "non-volatile", since the
> variable attribute:
> 
> GRUB_EFI_VARIABLE_NON_VOLATILE
> 
> is fixed in the EFI SetVariable() call.

This is strange line breaking. How about just getting rid of the line
break in this sentence.

> 
> With this change it is possible to decide if the written
> EFI variable is volatile or not.
> 
> Signed-off-by: Flavio Suligoi <f.suligoi@asem.it>
> ---
>  grub-core/commands/efi/efifwsetup.c |  2 +-
>  grub-core/kern/efi/efi.c            | 15 +++++++++------
>  include/grub/efi/efi.h              |  3 ++-
>  3 files changed, 12 insertions(+), 8 deletions(-)
> 
> diff --git a/grub-core/commands/efi/efifwsetup.c b/grub-core/commands/efi/efifwsetup.c
> index 7a137a7..4ccb578 100644
> --- a/grub-core/commands/efi/efifwsetup.c
> +++ b/grub-core/commands/efi/efifwsetup.c
> @@ -45,7 +45,7 @@ grub_cmd_fwsetup (grub_command_t cmd __attribute__ ((unused)),
>      os_indications |= *old_os_indications;
>  
>    status = grub_efi_set_variable ("OsIndications", &global, &os_indications,
> -				  sizeof (os_indications));
> +				  sizeof (os_indications), 1);
>    if (status != GRUB_ERR_NONE)
>      return status;
>  
> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> index 3a708ed..dcb09b2 100644
> --- a/grub-core/kern/efi/efi.c
> +++ b/grub-core/kern/efi/efi.c
> @@ -193,12 +193,15 @@ grub_efi_set_virtual_address_map (grub_efi_uintn_t memory_map_size,
>  
>  grub_err_t
>  grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,
> -		      void *data, grub_size_t datasize)
> +		      void *data, grub_size_t datasize,
> +                      grub_efi_boolean_t non_volatile)

I think this parameter would be better as "grub_uint64_t attrib". Let
the caller specify what attributes are desired.

>  {
>    grub_efi_status_t status;
>    grub_efi_runtime_services_t *r;
>    grub_efi_char16_t *var16;
>    grub_size_t len, len16;
> +  grub_uint64_t efi_attrib = GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS |
> +                             GRUB_EFI_VARIABLE_RUNTIME_ACCESS;
>  
>    len = grub_strlen (var);
>    len16 = len * GRUB_MAX_UTF16_PER_UTF8;
> @@ -210,11 +213,11 @@ grub_efi_set_variable(const char *var, const grub_efi_guid_t *guid,
>  
>    r = grub_efi_system_table->runtime_services;
>  
> -  status = efi_call_5 (r->set_variable, var16, guid, 
> -		       (GRUB_EFI_VARIABLE_NON_VOLATILE
> -			| GRUB_EFI_VARIABLE_BOOTSERVICE_ACCESS
> -			| GRUB_EFI_VARIABLE_RUNTIME_ACCESS),
> -		       datasize, data);
> +  if (non_volatile)
> +    efi_attrib |= GRUB_EFI_VARIABLE_NON_VOLATILE;
> +
> +  status = efi_call_5 (r->set_variable, var16, guid, efi_attrib,
> +                       datasize, data);
>    grub_free (var16);
>    if (status == GRUB_EFI_SUCCESS)
>      return GRUB_ERR_NONE;
> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> index e90e00d..9b04150 100644
> --- a/include/grub/efi/efi.h
> +++ b/include/grub/efi/efi.h
> @@ -81,7 +81,8 @@ grub_err_t
>  EXPORT_FUNC (grub_efi_set_variable) (const char *var,
>  				     const grub_efi_guid_t *guid,
>  				     void *data,
> -				     grub_size_t datasize);
> +				     grub_size_t datasize,
> +                                     grub_efi_boolean_t non_volatile);

This should use tabs like the lines above it.

Glenn

>  int
>  EXPORT_FUNC (grub_efi_compare_device_paths) (const grub_efi_device_path_t *dp1,
>  					     const grub_efi_device_path_t *dp2);

