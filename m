Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPARg-0005mE-Gf
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 18:26:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39608)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oPARf-0005m3-JL
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:26:27 -0400
Received: from mail-qv1-xf32.google.com ([2607:f8b0:4864:20::f32]:37762)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oPARd-0007Uo-4p
 for grub-devel@gnu.org; Fri, 19 Aug 2022 18:26:27 -0400
Received: by mail-qv1-xf32.google.com with SMTP id m5so1496825qvo.4
 for <grub-devel@gnu.org>; Fri, 19 Aug 2022 15:26:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=yXG1/OybeKQTH6yURnEx5+lRJzIPu8WywSjPRMvGHGM=;
 b=iv3nnAJKAc7Rw88G4dqwHT+cKPQ+pwf9yhFua8vSyvoKx0ATGtdKVvmX2Sf9TJ4s0S
 2f2d1m/30XTMcqqlL8gU7esIEDGFjPaMJsYP9x9RoPzwvMGeSOAzukH0y7zK51+Hr/6r
 lrZI4CxT5c07e3+9KReA3SuDgZlTpv4DAbaWxGPQvaCKN4FBzhAEUgFRakj34x4G51oD
 kkhG3AxkwCNtl+IkkMIvnjnfLqk4+ny0N054XVQg0XqmAdmhYtAhULfF7rsuP1ivk13H
 6jYgH3H3CdSpQHJpMDw3tOM9H+OszHCxK2FhZrsLOnU+2d/CJJ6DGwDad34S3C/JnZs0
 c0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=yXG1/OybeKQTH6yURnEx5+lRJzIPu8WywSjPRMvGHGM=;
 b=ErST0/MkBLMHFyzGxsbnus8Z10XL2sCJScIoLL/PQnmYYBT0fnLU06dOkO1GFouCLQ
 Ep5jEtu+bT+x03gPUgqqHMO2xVhubKgATnX9FMgpu0IxP2IZw1MAi5y5Jg3XI8G5B/Vz
 qoJy2EWFcCG7VOHRzLHhmpJz3Q0fR+1Et0FLR0VxeJQjMexuZ4nn59Zs8fvUpa2Thvlq
 ivE6kGoSztHMeSp3jwxNSUyCKUS6MyTzAbjA4SDyCFUz5X6l5/wR5dX46cOwx32gy4A5
 FJ3VxlwiJYBaINwvdI59pe2gJi4qYGsfukcCvEmFUzZ5PF6zJImzlePb5TSy3Jz9d8QD
 gj7g==
X-Gm-Message-State: ACgBeo01NGeksGAkoxmb2O5GRjTnZYGXnvdULNl6PMqc2nl1hSN1AMaE
 HihvByHFosPwjuynVur6hJ580Q==
X-Google-Smtp-Source: AA6agR7/nLF8hRge8yZ+TJjmk2kL4rB4CBSGnqr6Th5lx/dHjS4OFmlfzFZSr59oNb4Sz0HJjkT6Iw==
X-Received: by 2002:a05:6214:21e2:b0:494:6076:123c with SMTP id
 p2-20020a05621421e200b004946076123cmr7928211qvj.104.1660947983790; 
 Fri, 19 Aug 2022 15:26:23 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 s11-20020a05620a0bcb00b006bb9125363fsm4864666qki.121.2022.08.19.15.26.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Aug 2022 15:26:23 -0700 (PDT)
Date: Fri, 19 Aug 2022 17:26:19 -0500
From: Glenn Washburn <development@efficientek.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl, pmenzel@molgen.mpg.de,
 javierm@redhat.com
Subject: Re: [PATCH v4 5/5] Don't display a uefi-firmware entry if it's not
 supported
Message-ID: <20220819172619.777e928e@crass-HP-ZBook-15-G2>
In-Reply-To: <20220818175013.82579-6-rharwood@redhat.com>
References: <20220818175013.82579-1-rharwood@redhat.com>
 <20220818175013.82579-6-rharwood@redhat.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f32;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf32.google.com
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
X-List-Received-Date: Fri, 19 Aug 2022 22:26:27 -0000

On Thu, 18 Aug 2022 13:50:13 -0400
Robbie Harwood <rharwood@redhat.com> wrote:

> Add a new --is-supported option to commands/efi/efifwsetup and
> conditionalize display on it.
> 
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>
> ---
>  grub-core/commands/efi/efifwsetup.c | 3 +++
>  util/grub.d/30_uefi-firmware.in     | 2 +-
>  2 files changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/commands/efi/efifwsetup.c b/grub-core/commands/efi/efifwsetup.c
> index cb4b6ff18c..53d23deea7 100644
> --- a/grub-core/commands/efi/efifwsetup.c
> +++ b/grub-core/commands/efi/efifwsetup.c
> @@ -40,6 +40,9 @@ grub_cmd_fwsetup (grub_command_t cmd __attribute__ ((unused)),
>    grub_size_t oi_size;
>    static grub_efi_guid_t global = GRUB_EFI_GLOBAL_VARIABLE_GUID;
>  
> +  if (argc >= 1 && grub_strcmp(args[0], "--is-supported") == 0)
> +    return !efifwsetup_is_supported ();
> +
>    if (!efifwsetup_is_supported ())
>  	  return grub_error (GRUB_ERR_INVALID_COMMAND,
>  			     N_("reboot to firmware setup is not supported by the current firmware"));
> diff --git a/util/grub.d/30_uefi-firmware.in b/util/grub.d/30_uefi-firmware.in
> index b6041b55e2..78aef67d78 100644
> --- a/util/grub.d/30_uefi-firmware.in
> +++ b/util/grub.d/30_uefi-firmware.in
> @@ -31,7 +31,7 @@ LABEL="UEFI Firmware Settings"
>  gettext_printf "Adding boot menu entry for UEFI Firmware Settings ...\n" >&2
>  
>  cat << EOF
> -if [ "\$grub_platform" = "efi" ]; then
> +if [ "\$grub_platform" = "efi" ] && fwsetup --is-supported; then

I don't believe that grub currently supported the && syntax. I just
tested and I'm getting syntax errors.

Untested, but I believe the following should work:

  fwsetup --is-supported
  if [ "\$grub_platform" = "efi" -a "\$?" = "0" ]; then

Glenn

>  	menuentry '$LABEL' \$menuentry_id_option 'uefi-firmware' {
>  		fwsetup
>  	}

