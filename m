Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oORnE-0005jA-2D
	for mharc-grub-devel@gnu.org; Wed, 17 Aug 2022 18:45:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43488)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oORnC-0005ir-Ak
 for grub-devel@gnu.org; Wed, 17 Aug 2022 18:45:42 -0400
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b]:40598)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oORnA-0000be-00
 for grub-devel@gnu.org; Wed, 17 Aug 2022 18:45:41 -0400
Received: by mail-qt1-x82b.google.com with SMTP id w28so11491234qtc.7
 for <grub-devel@gnu.org>; Wed, 17 Aug 2022 15:45:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=E3PruQs+ZfSjdZJGtS0baFUI71/svyq6HWPbp05Pefc=;
 b=nzlhYJ8Kd+gwG5H7ia3GeqrpYKeP9O8nBPfPh1QKwnJoNGl2/u5pGH4VdoE/ee5rVm
 eOS4lzE9AmFs1a3tVXPWjoWQ6n5ke4K9RUecw897spwvCHFbcyMmb3rGKrT0mlgI7ZKK
 clUtUA5/5uXw5rN2iX6eW6wiYYwxsZfiWJATyO/JpeyHQPZtacx6qTP5RtP+9xAe4JjQ
 ipe6ADUMq+ppWIr0nDLbPsaSGc6XCQ0G3CCN6COoSxwRgPMO4jZkMwsep8UB+AtJQpdg
 M1a9nOKzoGIbbvjBIbHJhe0JfRCzOxfVG/RfWDVS9JmHc5plS+JO/2E7bwTZLviADNT+
 3sBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=E3PruQs+ZfSjdZJGtS0baFUI71/svyq6HWPbp05Pefc=;
 b=ZiBxh3igAJJTdsoyItFkdfacsrkQjAoDTspsOpW10H4Ne/viPqkpm6rbA6x+ye+k+c
 bzd0EmlP3lVKgRNCPiCcZ1iuq2CTwmtvFQxC4tGH/cEo+FD6/WkeptAQjhddZw+ZAOHL
 9LVZ7YGqnBAFT9XNa5RtYlRbFtKMEcrCTfS1I4baeSHJph6LBJadBtwK0N58FtxTVHg+
 W4HYpdBDDaWl8iXnCJVa85V8Vt5r+TA9kq9QXKdAPvAKc+kx4yjTtqx1gkFbL7YamC++
 t/pliWUH+vvnX6HT/ZL3UhThqfBvel2t31BSFFtyVcQdq1md1VuBrApyYsEw9zZtwIKo
 Qf9w==
X-Gm-Message-State: ACgBeo1y+jStyG0xTtwB3k9N5qiN/onQuRimfh0mbMtexU5sdvqZrnXz
 tLo9DxXnz2qfU37sKDU+20nNVQ==
X-Google-Smtp-Source: AA6agR7GvQ2MRzm0HJieI2xsoSyo2KysJO6Ivv1mQ6qY3OTJqGR0QmODEl6ZV/F0FAttW9OY5XikOw==
X-Received: by 2002:ac8:570d:0:b0:343:63be:e072 with SMTP id
 13-20020ac8570d000000b0034363bee072mr391039qtw.267.1660776338482; 
 Wed, 17 Aug 2022 15:45:38 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 az44-20020a05620a172c00b006bb87c4833asm58749qkb.109.2022.08.17.15.45.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 17 Aug 2022 15:45:38 -0700 (PDT)
Date: Wed, 17 Aug 2022 17:45:33 -0500
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 pmenzel@molgen.mpg.de, javierm@redhat.com
Subject: Re: [PATCH v2 3/4] templates: Check for EFI at runtime instead of
 config generation time
Message-ID: <20220817174533.2f634d6c@crass-HP-ZBook-15-G2>
In-Reply-To: <20220817195034.265292-4-rharwood@redhat.com>
References: <20220817195034.265292-1-rharwood@redhat.com>
 <20220817195034.265292-4-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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
X-List-Received-Date: Wed, 17 Aug 2022 22:45:42 -0000

On Wed, 17 Aug 2022 15:50:33 -0400
Robbie Harwood <rharwood@redhat.com> wrote:

> From: Javier Martinez Canillas <javierm@redhat.com>
> 
> The 30_uefi-firmware template checks if an OsIndicationsSupported UEFI var
> exists and EFI_OS_INDICATIONS_BOOT_TO_FW_UI bit is set, to decide whether
> a "fwsetup" menu entry would be added or not to the GRUB menu.
> 
> But this has the problem that it will only work if the configuration file
> was created on an UEFI machine that supports booting to a firmware UI.
> 
> This for example doesn't support creating GRUB config files when executing
> on systems that support both UEFI and legacy BIOS booting. Since creating
> the config file from legacy BIOS wouldn't allow to access the firmware UI.
> 
> To prevent this, make the template to unconditionally create the grub.cfg
> snippet but check at runtime if was booted through UEFI to decide if this
> entry should be added. That way it won't be added when booting with BIOS.
> 
> There's no need to check if EFI_OS_INDICATIONS_BOOT_TO_FW_UI bit is set,
> since that's already done by the "fwsetup" command when is executed.
> 
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  util/grub.d/30_uefi-firmware.in | 21 ++++++++-------------
>  1 file changed, 8 insertions(+), 13 deletions(-)
> 
> diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
> index d344d3883d..b6041b55e2 100644
> --- a/util/grub.d/30_uefi-firmware.in
> +++ b/util/grub.d/30_uefi-firmware.in
> @@ -26,19 +26,14 @@ export TEXTDOMAINDIR="@localedir@"
>  
>  . "$pkgdatadir/grub-mkconfig_lib"
>  
> -EFI_VARS_DIR=/sys/firmware/efi/efivars
> -EFI_GLOBAL_VARIABLE=8be4df61-93ca-11d2-aa0d-00e098032b8c
> -OS_INDICATIONS="$EFI_VARS_DIR/OsIndicationsSupported-$EFI_GLOBAL_VARIABLE"
> +LABEL="UEFI Firmware Settings"
>  
> -if [ -e "$OS_INDICATIONS" ] && \
> -   [ "$(( $(printf 0x%x \'"$(cat $OS_INDICATIONS | cut -b5)"\') & 1 ))" = 1 ]; then
> -  LABEL="UEFI Firmware Settings"
> +gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
>  
> -  gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
> -
> -  cat << EOF
> -menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
> -	fwsetup
> -}
> -EOF
> +cat << EOF
> +if [ "\$grub_platform" = "efi" ]; then

I think it would be even better if this was not displayed if
efifwsetup_is_supported () returns false. This could be done with
another condition on the output of "fwsetup --is-supported" and in the
following patch or an additional patch add support for the
"--is-supported" argument which should just return success if
efifwsetup_is_supported () is true and false otherwise. This addition
would preserve the current behavior which this patch otherwise does not
completely preserve.

Glenn

> +	menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
> +		fwsetup
> +	}
>  fi
> +EOF

