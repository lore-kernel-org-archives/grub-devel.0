Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oU3Vi-00037u-A6
	for mharc-grub-devel@gnu.org; Fri, 02 Sep 2022 06:02:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42202)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU3VZ-00037g-RU
 for grub-devel@gnu.org; Fri, 02 Sep 2022 06:02:42 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123]:56392)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1oU3VX-0004cr-MG
 for grub-devel@gnu.org; Fri, 02 Sep 2022 06:02:41 -0400
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 148563F476
 for <grub-devel@gnu.org>; Fri,  2 Sep 2022 10:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1662112957;
 bh=U9Il+9NVrDzAE2/+1OeSaY5V3J9KrpAr1sgn8EVxP7U=;
 h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
 In-Reply-To:Content-Type;
 b=s8aIDz01JqivJLqN79Jg8OSV3SiVafk0oS/I/c116oWwB2DYqYJcIYspoGVF00B2q
 XpOL/6isMgknJx1wMoEB/bVHCRySLtrFWsztgtZgIaqqtyRo/M53lFE1gltNYGTxA1
 Nbxzq7qGBmeNovn+iMqNPkKsT9s3TUzDLySMkD8JHqlLG7wZusTUyT/fCfEg8v2vox
 IjvPJ3DSwXuhTE2rSVYC5fYI+uqiVuAIQ/jrlwaC4ZBFJDPWC72PGZd6i1Lb2bpUTa
 7Flu8DfRVl+cMfY7hPK+x2xcgoCzAEV9rYIpl06wWKKpxQKbmDNKKe9tRQ1xUZb2vx
 CZqTiKhLteglw==
Received: by mail-wr1-f72.google.com with SMTP id
 t12-20020adfa2cc000000b00224f577fad1so190173wra.4
 for <grub-devel@gnu.org>; Fri, 02 Sep 2022 03:02:37 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:in-reply-to:from:references:cc:to
 :content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-message-state:from:to:cc:subject:date;
 bh=U9Il+9NVrDzAE2/+1OeSaY5V3J9KrpAr1sgn8EVxP7U=;
 b=5th2xeiyQk72W/I3dUQTd1k3IU+NlBXd+k52wYLJfEd5N01/vlek2FypSscDEZ2Jp8
 jSaaiaheJx1P8N4ZuMsssxtIeQ+MkxDDd9utlcmnV7UtoGL0TzfGB9mCv3UVcsWqGvIh
 /bKRascaizGcHHjryrdJvYflqvfBUyx+TfmITUXhO5NdGLGjfdf0uUcxF4Do2l+AXJqJ
 qWuWkbuIhbn7uDj2p8pVrHPYY2/DyZSjNNJvlO5bH4dbuy7GmKLdP7HFzNTKnAdSbLfE
 yQNkWMegq3cZVyGDxcMHlvB/N/OzoQU3JVUQyFSTdakW+pu7sCPZAEspGvnHTqTQy2e+
 FbFA==
X-Gm-Message-State: ACgBeo2dnH4kl2Szc0AanQlGQPkSFxZsOlKOsyWB63spdLgCHoPXD34S
 6PLNQko1XlBhZGIcrrVRcP8oLk77uS46Oeyi+KLB/jkdLIexTDk2yzw78gnHXeOYKjZY1PoyWIC
 boIqdga/zvhn2ikUUdR/Cd+mGgJdR
X-Received: by 2002:a05:600c:34d2:b0:3a5:afe5:3eb5 with SMTP id
 d18-20020a05600c34d200b003a5afe53eb5mr2252236wmq.122.1662112955969; 
 Fri, 02 Sep 2022 03:02:35 -0700 (PDT)
X-Google-Smtp-Source: AA6agR4qrOKbX8oOwSg0IRq31c5bZ3FVsZcJ1zV5cxHTGZf/nSNKa0llD3E9YnXje08tBU+eTKwjJA==
X-Received: by 2002:a05:600c:34d2:b0:3a5:afe5:3eb5 with SMTP id
 d18-20020a05600c34d200b003a5afe53eb5mr2252218wmq.122.1662112955675; 
 Fri, 02 Sep 2022 03:02:35 -0700 (PDT)
Received: from [192.168.123.67] (ip-084-118-157-002.um23.pools.vodafone-ip.de.
 [84.118.157.2]) by smtp.gmail.com with ESMTPSA id
 bt24-20020a056000081800b0022377df817fsm1166610wrb.58.2022.09.02.03.02.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 02 Sep 2022 03:02:34 -0700 (PDT)
Message-ID: <be2ddf89-5892-3b9e-e81b-c634265229fc@canonical.com>
Date: Fri, 2 Sep 2022 12:02:33 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.2.1
Subject: Re: [PATCH v3 5/8] linux/arm: account for COFF headers appearing at
 unexpected offsets
Content-Language: en-US
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov
 <arei@altlinux.org>, Atish Patra <atishp@atishpatra.org>,
 Huacai Chen <chenhuacai@loongson.cn>,
 dann frazier <dann.frazier@canonical.com>,
 Julian Andres Klode <julian.klode@canonical.com>, grub-devel@gnu.org
References: <20220818145135.2208251-1-ardb@kernel.org>
 <20220818145135.2208251-6-ardb@kernel.org>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
In-Reply-To: <20220818145135.2208251-6-ardb@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 02 Sep 2022 10:02:43 -0000

On 8/18/22 16:51, Ard Biesheuvel wrote:
> The way we load the Linux and PE/COFF image headers depends on a fixed
> placement of the COFF header at offset 0x40 into the file. This is a
> reasonable default, given that this is where Linux emits it today.
> However, in order to comply with the PE/COFF spec, which allows this
> header to appear anywhere in the file, let's ensure that we read the
> header from where it actually appears in the file if it is not located
> at offset 0x40.
> 
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>   grub-core/loader/arm64/linux.c | 15 +++++++++++++++
>   1 file changed, 15 insertions(+)
> 
> diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
> index 7c0f17cf933d..56ba8d0a6ea3 100644
> --- a/grub-core/loader/arm64/linux.c
> +++ b/grub-core/loader/arm64/linux.c
> @@ -63,6 +63,21 @@ grub_arch_efi_linux_load_image_header (grub_file_t file,
>     grub_dprintf ("linux", "UEFI stub kernel:\n");
>     grub_dprintf ("linux", "PE/COFF header @ %08x\n", lh->hdr_offset);
>   
> +  /*
> +   * The PE/COFF spec permits the COFF header to appear anywhere in the file, so
> +   * we need to double check whether it was where we expected it, and if not, we
> +   * must load it from the correct offset into the coff_image_header field of
> +   * struct linux_arch_kernel_header.
> +   */
> +  if ((grub_uint8_t *) lh + lh->hdr_offset != (grub_uint8_t *) &lh->coff_image_header)
> +    {
> +      grub_file_seek (file, lh->hdr_offset);
> +
> +      if (grub_file_read (file, &lh->coff_image_header, sizeof(struct grub_coff_image_header))
> +         != sizeof(struct grub_coff_image_header))
> +       return grub_error(GRUB_ERR_FILE_READ_ERROR, "failed to read COFF image header");
> +    }

Why do we use multiple reads? We need the whole binary for booting. 
Reading the complete file into memory once should be good enough. But 
that seems to be more a question of overall design.

In grub_efi_modules_addr() the same logic is needed. It is not ARM 
specific. Please, move it to a common code module.

Best regards

Heinrich

> +
>     return GRUB_ERR_NONE;
>   }
>   


