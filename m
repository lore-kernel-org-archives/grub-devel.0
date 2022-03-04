Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQ5Cp-0001AA-HZ
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 05:30:39 -0500
Received: from eggs.gnu.org ([209.51.188.92]:43004)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hdegoede@redhat.com>)
 id 1nQ5Ca-00014f-8A
 for grub-devel@gnu.org; Fri, 04 Mar 2022 05:30:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:40459)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hdegoede@redhat.com>)
 id 1nQ5CX-0001Nf-KZ
 for grub-devel@gnu.org; Fri, 04 Mar 2022 05:30:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1646389819;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=5tD73wwwAQiImZglhX43REfs0YUTt2ixNexV1faYpME=;
 b=cDbNNxUffUxeOqShv7l0j2Ug2BbFbd2aZ58cEc0kbh4+LEl/q4tRRBZE/VfC1heriYvqQA
 CZjzUBePhG2A6z1o3fvCNtXM+icCLsTmNuFOHDi73vO36N9NoF16dEXRTtsSrZASVnMNQP
 ajl7A6s/27KUlwBiLbt0GXI+nljEbKI=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-205-bAjHgnSqNJiwK8UHzsro3Q-1; Fri, 04 Mar 2022 05:30:16 -0500
X-MC-Unique: bAjHgnSqNJiwK8UHzsro3Q-1
Received: by mail-ej1-f71.google.com with SMTP id
 ey18-20020a1709070b9200b006da9614af58so2163539ejc.10
 for <grub-devel@gnu.org>; Fri, 04 Mar 2022 02:30:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:cc:references:from:in-reply-to
 :content-transfer-encoding;
 bh=5tD73wwwAQiImZglhX43REfs0YUTt2ixNexV1faYpME=;
 b=ED/0MeSCjL6Io2xw83DzDwMBZjb0MFd/27PSjXP7Q9SdA2BFfeXvifVHlsHd7c/XrD
 SjkkoWTJu8pnqt3m5Rt8WyuXU1R1Xy+QFD1RlWO7mpbT2HaXDOznUfx3ui0wmMcrBFCO
 SY3wIZZm/Zhszgnms/nwcm21k9FoEJXTgtFzYSX4TQ1/PGS5Mib0BjCtl7SgjAoxSdAl
 7yn2tjxE9YSAOTsc24tgfJ/9KjDHyWl8kllPlWRWlkAE2fe/+mXo3JK+qF64UDunje6Y
 DJpZVLRVVFZJVU4yic/argUcJExp/+Rx4ihdo2DGsNgDZX8xP+FbUL7Cj2reRy7XhkjW
 7oVg==
X-Gm-Message-State: AOAM530F0QIH5aVkdE3ZEomtqbmRJ0ybQAPQt6Hel5Vrtw0mNPhvrr2a
 g+i5mth3pzWa+Tcil1yy0+N4KjTxm571N+zHUqr4MzjIvASHqKP6FcPV9ePWd7wQAr/CoP1Cjb5
 qpOeUvbLTDSo=
X-Received: by 2002:a17:907:608b:b0:6da:8fa8:27e8 with SMTP id
 ht11-20020a170907608b00b006da8fa827e8mr5794242ejc.168.1646389815391; 
 Fri, 04 Mar 2022 02:30:15 -0800 (PST)
X-Google-Smtp-Source: ABdhPJziXAwbICDRhrefgkW1tPYH4MbR/BcEbk49q2dc2QGZWsmyntj7wpXEE68MEEdyXtptx5qG0g==
X-Received: by 2002:a17:907:608b:b0:6da:8fa8:27e8 with SMTP id
 ht11-20020a170907608b00b006da8fa827e8mr5794227ejc.168.1646389815105; 
 Fri, 04 Mar 2022 02:30:15 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1e:bf00:1db8:22d3:1bc9:8ca1?
 (2001-1c00-0c1e-bf00-1db8-22d3-1bc9-8ca1.cable.dynamic.v6.ziggo.nl.
 [2001:1c00:c1e:bf00:1db8:22d3:1bc9:8ca1])
 by smtp.gmail.com with ESMTPSA id
 v7-20020a056402348700b00415b38e920bsm1880238edc.95.2022.03.04.02.30.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Mar 2022 02:30:14 -0800 (PST)
Message-ID: <00756ad7-23a2-df56-f05d-e851989d2791@redhat.com>
Date: Fri, 4 Mar 2022 11:30:13 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.4.0
Subject: Re: [PATCH 1/2] EFI: console: Do not set colorstate until the first
 text output
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: Robbie Harwood <rharwood@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org
References: <20220128114349.87480-1-hdegoede@redhat.com>
From: Hans de Goede <hdegoede@redhat.com>
In-Reply-To: <20220128114349.87480-1-hdegoede@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=hdegoede@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=hdegoede@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 04 Mar 2022 10:30:31 -0000

Hi Daniel,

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

What is the status of this series? It has been well over a month and both
patches have received 2 Reviewed-by-s and no other comments:

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Reviewed-by: Robbie Harwood <rharwood@redhat.com>

Regards,

Hans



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


