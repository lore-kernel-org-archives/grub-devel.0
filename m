Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nEAMF-00047z-P8
	for mharc-grub-devel@gnu.org; Sun, 30 Jan 2022 08:35:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52808)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1nEAMD-00046m-Nf
 for grub-devel@gnu.org; Sun, 30 Jan 2022 08:35:06 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:20704)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1nEAMA-00040n-2l
 for grub-devel@gnu.org; Sun, 30 Jan 2022 08:35:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1643549700;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=J9NVhnA5z/A9DHQdUFa623/SvWtdkWAfn2a584HdMw0=;
 b=gPkhIgrOyKFzHXi6KES+mIWzcQ4rFKLwhgQTeSraD7jqvU55w+/y1fPmVFtoX3AcFwOAcE
 AmBwjwx6++31XK0YNxjOi7QnaemiFJRBHsAW38prQfAeQXXSRg0gwlGnSRG7a7bMD1lO0k
 fcGonEJeW0pjZ1Pa0NWVsxE9i4hS6FQ=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-13-_PPho7iQMtidbvIz8duStg-1; Sun, 30 Jan 2022 08:33:37 -0500
X-MC-Unique: _PPho7iQMtidbvIz8duStg-1
Received: by mail-wr1-f69.google.com with SMTP id
 o26-20020adfa11a000000b001dd1d3a73c7so3626404wro.21
 for <grub-devel@gnu.org>; Sun, 30 Jan 2022 05:33:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=J9NVhnA5z/A9DHQdUFa623/SvWtdkWAfn2a584HdMw0=;
 b=hVIuWX5iXTi37URdEYasL8Cj3wcfv57g8YOMP3arUP4DpYZoFhhkOIABuGEw/+6P29
 j20e/sB0s/TQKdlIiP3cv+owJqTB7jVbqjb83a/OaeK1wDK7l23tqWfktAU2X+nGikeX
 /qUbCxDHyOodGJC7e+G4J/PMIZlIFYjh78tzAAJMq7wObl15OWgG/eJbu53cPFCqlc/0
 MGDHu180dokrk1NNpuYPkeh36yaD/1jyvHTU3sZ+IOPgcNLhNVSDJeW6PlwPY9RQVEEy
 cOAjhlDy/qsMmsTbFVH/BHtWdYtLuMdkHmOj3YK1XyZGcv9ybfve2mYlsP1mJoDbIdrv
 BHlg==
X-Gm-Message-State: AOAM533AAI/NIDLy4jnoXhTvjHnqB/UlA/hMGwVe1EIon9MW8I7FPlMd
 LNdkbGLy6D6BqNGEA2lftpD/rSYF9eezWOODTe7xWaVeac5e0SrGMKNyi9AMUlQZMhRdGs0geLu
 Rqe7zfaVQeCg=
X-Received: by 2002:a05:600c:3b91:: with SMTP id
 n17mr14844767wms.116.1643549615771; 
 Sun, 30 Jan 2022 05:33:35 -0800 (PST)
X-Google-Smtp-Source: ABdhPJyDZgcepAgsPiMde6SWkmv9G+ye5dD+6ck5hyPyrpjuT44Q39P404B95CLg+s8/y3xAgjsWjg==
X-Received: by 2002:a05:600c:3b91:: with SMTP id
 n17mr14844755wms.116.1643549615499; 
 Sun, 30 Jan 2022 05:33:35 -0800 (PST)
Received: from [192.168.1.102] ([92.176.231.205])
 by smtp.gmail.com with ESMTPSA id n13sm8969803wrv.94.2022.01.30.05.33.34
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 30 Jan 2022 05:33:35 -0800 (PST)
Message-ID: <72311e14-916c-82d3-588e-ae62c91998e4@redhat.com>
Date: Sun, 30 Jan 2022 14:33:33 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH 1/2] EFI: console: Do not set colorstate until the first
 text output
To: Hans de Goede <hdegoede@redhat.com>, grub-devel@gnu.org
Cc: Robbie Harwood <rharwood@redhat.com>
References: <20220128114349.87480-1-hdegoede@redhat.com>
From: Javier Martinez Canillas <javierm@redhat.com>
In-Reply-To: <20220128114349.87480-1-hdegoede@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=javierm@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.098,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sun, 30 Jan 2022 13:35:06 -0000

Hello Hans,

Thanks for the patch.

On 1/28/22 12:43, Hans de Goede wrote:
> GRUB_MOD_INIT(normal) does an unconditional:
> 
> grub_env_set ("color_normal", "light-gray/black");
> 
> which triggers a grub_term_setcolorstate() call. The original version
> of the "efi/console: Do not set text-mode until we actually need it" patch:
> https://lists.gnu.org/archive/html/grub-devel/2018-03/msg00125.html
> 
> Protected against this by caching the requested state in
> grub_console_setcolorstate () and then only applying it when the first
> text output actually happens. During refactoring to move the
> grub_console_setcolorstate () up higher in the grub-core/term/efi/console.c
> file the code to cache the color-state + bail early was accidentally
> dropped.
> 
> Restore the cache the color-state + bail early behavior from the original.
> 
> Cc: Javier Martinez Canillas <javierm@redhat.com>
> Fixes: 2d7c3abd871f ("efi/console: Do not set text-mode until we actually need it")
> Signed-off-by: Hans de Goede <hdegoede@redhat.com>
> ---
>  grub-core/term/efi/console.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/grub-core/term/efi/console.c b/grub-core/term/efi/console.c
> index 2f1ae85ba..c44b2ac31 100644
> --- a/grub-core/term/efi/console.c
> +++ b/grub-core/term/efi/console.c
> @@ -82,6 +82,16 @@ grub_console_setcolorstate (struct grub_term_output *term
>  {
>    grub_efi_simple_text_output_interface_t *o;
>  
> +  if (grub_efi_is_finished || text_mode != GRUB_TEXT_MODE_AVAILABLE)
> +    {
> +      /*
> +       * Cache colorstate changes before the first text-output, this avoids
> +       * "color_normal" environment writes causing a switch to textmode.
> +       */
> +      text_colorstate = state;
> +      return;
> +    }
> +
>    if (grub_efi_is_finished)
>      return;
>

Indeed, sorry for messing this when addressing the concerns raised by
Daniel in your original patch. The fix looks good to me.

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Linux Engineering
Red Hat


