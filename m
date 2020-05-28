Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeCtr-0003fj-FW
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 03:24:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCtp-0003fb-Tb
 for grub-devel@gnu.org; Thu, 28 May 2020 03:24:21 -0400
Received: from us-smtp-1.mimecast.com ([207.211.31.81]:42100
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jeCtp-00083z-4L
 for grub-devel@gnu.org; Thu, 28 May 2020 03:24:21 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1590650660;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9phAmasGpZgtxUiZSx1WQrB0fkMdzgYtohaTtRfnx7M=;
 b=HlCUavPP/wrS3r7+8fV915WKve2bOIRqT/WddWjpMMxorlc8SJAf0scDpi8hDSALJuqk+B
 EFouHbTYvkYQHFZ3rUtQezSyT2aXYTga5LEaOBUlA4r3Io3ds45t3NFKk1e1b7fpYpDTkL
 9GDPZsysoneNOQbYFlsvbjIbr6edorY=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-255-xb_j3LkJPEOKjQIJlKFWCA-1; Thu, 28 May 2020 03:24:18 -0400
X-MC-Unique: xb_j3LkJPEOKjQIJlKFWCA-1
Received: by mail-wr1-f72.google.com with SMTP id e1so9768873wrm.3
 for <grub-devel@gnu.org>; Thu, 28 May 2020 00:24:18 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=9phAmasGpZgtxUiZSx1WQrB0fkMdzgYtohaTtRfnx7M=;
 b=kUJmmgQK5I8snQ3o9LybXeY2pZEdGPs9tVKcMYBfNaM29ifjUH1eRqRz4kQf2JVxNT
 PMbCDdCbf5wh8lNKa6bQgb5R+aDIl53gY3kU4WikJu0/D+sSR/nVQz1Be3P1uHJQOmn+
 GrRrBEM6RdEAqbdqxyErE9kghvQTmLHSvGFmiHJT8YDnkVV2c2IX2t0WB+aRI8hi7R/7
 8sPV7vgc/kw+fFSsLz1aaGXDq480E1yj+59fEGL2Pwg4k246swdZjD+YDLxq3IfHnlxo
 IJh6Amf6UZV2qf6uy6nEbPQ9YplICTwekml5xBGywaPbQRfqSeVoNFJm8gYLsppWJKEj
 stww==
X-Gm-Message-State: AOAM532PqfGj+WLhYzVgxjyCbouaw15h9L4oHwERUGy+09Hh/vV4eekd
 PNx28JSZhwOCKpWBO7SdQ1Mmbqb6X5/O3mtd1wkYU+Tarit8Ch1+WK3YzWCwS/DOC24oEPoeK1+
 VYvYssnq9veU=
X-Received: by 2002:a1c:ed0b:: with SMTP id l11mr2114214wmh.31.1590650657471; 
 Thu, 28 May 2020 00:24:17 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJx1qe68cA/1xifhVpcTBJnp+C2rpYeQcIYs0rOz/Lh0OjGNPPi475xcoa/VtKNJsAK6NnSk1g==
X-Received: by 2002:a1c:ed0b:: with SMTP id l11mr2114199wmh.31.1590650657245; 
 Thu, 28 May 2020 00:24:17 -0700 (PDT)
Received: from ?IPv6:2a01:c50f:ab80:6700:527f:85b3:5615:ff0b?
 ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id t7sm5297258wrq.41.2020.05.28.00.24.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 28 May 2020 00:24:16 -0700 (PDT)
Subject: Re: [PATCH 6/6] efi/tpm: Fix typo in grub_efi_tpm2_protocol struct
To: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Cc: cjwatson@ubuntu.com, higgi1pt@gmail.com, fsf@martin-whitaker.me.uk,
 mailing-lists@martin-whitaker.me.uk, mjg59@srcf.ucam.org, olaf@aepfle.de,
 phcoder@gmail.com
References: <20200525190215.16390-1-daniel.kiper@oracle.com>
 <20200525190215.16390-7-daniel.kiper@oracle.com>
From: Javier Martinez Canillas <javierm@redhat.com>
Message-ID: <fcad63f7-40ad-d142-6b16-ca5719d93b21@redhat.com>
Date: Thu, 28 May 2020 09:24:15 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200525190215.16390-7-daniel.kiper@oracle.com>
Content-Language: en-US
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=207.211.31.81; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/28 02:50:32
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Thu, 28 May 2020 07:24:22 -0000

On 5/25/20 9:02 PM, Daniel Kiper wrote:
> Rename get_active_pcr_blanks() to get_active_pcr_banks().
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
>  include/grub/efi/tpm.h | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/include/grub/efi/tpm.h b/include/grub/efi/tpm.h
> index 3ea6b4de1..ec39725c0 100644
> --- a/include/grub/efi/tpm.h
> +++ b/include/grub/efi/tpm.h
> @@ -176,10 +176,10 @@ struct grub_efi_tpm2_protocol
>  				       OutputParameterBlockSize,
>  				       grub_efi_uint8_t *
>  				       OutputParameterBlock);
> -  grub_efi_status_t (*get_active_pcr_blanks) (struct grub_efi_tpm2_protocol *
> -					      this,
> -					      grub_efi_uint32_t *
> -					      ActivePcrBanks);
> +  grub_efi_status_t (*get_active_pcr_banks) (struct grub_efi_tpm2_protocol *
> +					     this,
> +					     grub_efi_uint32_t *
> +					     ActivePcrBanks);
>    grub_efi_status_t (*set_active_pcr_banks) (struct grub_efi_tpm2_protocol *
>  					     this,
>  					     grub_efi_uint32_t
> 

Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>

Best regards,
-- 
Javier Martinez Canillas
Software Engineer - Desktop Hardware Enablement
Red Hat


