Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lABDh-0005dr-S0
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2021 07:37:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <gmazyland@gmail.com>)
 id 1lABDg-0005aE-MP
 for grub-devel@gnu.org; Thu, 11 Feb 2021 07:37:16 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331]:37072)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <gmazyland@gmail.com>)
 id 1lABDc-0007hy-Jb
 for grub-devel@gnu.org; Thu, 11 Feb 2021 07:37:16 -0500
Received: by mail-wm1-x331.google.com with SMTP id m1so5578046wml.2
 for <grub-devel@gnu.org>; Thu, 11 Feb 2021 04:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=subject:to:cc:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=s9srACmBUzsxTDjr6OlhF5c73D8gu+Epygc65FdmBPw=;
 b=VAlW16QHrOHX0sG4hrAN1eAm8C+dvHOHv8K3Lsqpe5ULhX2fi3G+vIsAaKp2Aa3Lfw
 NhoqTfYWEdgC5oirbUhBfk/QUQEC0kt8xq8r0tpvdMENY8R7WVprCpvwNrDdn+amakha
 16hC3x5WeS15k44gAjCozcbppbx2A53uI4ccWtoBNwZXWbPzcd4/wzq0HMEW2HadppQk
 swMD4/6GmXHN1DMyDDmYRjWCNGmnEuulUKNleGpArLU4w23kDJWgDOxmxRFoKJAQA/Vk
 yvOzerKVuKXmCLB7xmNGuGzgZeX1YpcA8ajneDRGKrVjD/g1E+bZAUnIAyRhPGyxGize
 VLsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:subject:to:cc:references:from:message-id:date
 :user-agent:mime-version:in-reply-to:content-language
 :content-transfer-encoding;
 bh=s9srACmBUzsxTDjr6OlhF5c73D8gu+Epygc65FdmBPw=;
 b=JyqFef0LrcjwFkEDmg1CYachHC9lD8xXiOccbkqXrBUvHWq8t4OMZKHWX0tR7wD48A
 yxonB2l9TOdgbAm8p97hgDQgSKEn/Ko5XYTR7cfQZA5U2ayTWfL4UB1lxg2LQJLWe4To
 8M0k/oM8CKghxpacFT68VhikSwSZFwgG6KHO3Y+2jOWmrGHVwdKcpwRzKP7vWUsLTIZN
 J7YgwaP8fd43eOkkbATXDPvUd0keaKKMjFyMAIvaK0ILHw/09LL7y00P15o3HIKOIrhi
 gPPchT1rVDTfZ6Syjt0uZXKpW6vkmE/+tAocVp7AFQGln6sh/G4QPBhrYrzmXuJUuqZx
 gQSw==
X-Gm-Message-State: AOAM533VixRMLFTPhuOy9d3hFuzPIQzv2ZBVp92ef57zd2J8KKKj3NgG
 /M9MhSFkJNW+Ff5vbhwkv8U=
X-Google-Smtp-Source: ABdhPJxpT4YOYuzrlymAWi2ZwxOO4nM8lRKEJv/4dJqLbDxNZs1hwx9y88gkFdp7v/Uf12mIAywweg==
X-Received: by 2002:a1c:c6:: with SMTP id 189mr5018040wma.128.1613047028623;
 Thu, 11 Feb 2021 04:37:08 -0800 (PST)
Received: from [192.168.2.27] (39.35.broadband4.iol.cz. [85.71.35.39])
 by smtp.gmail.com with ESMTPSA id c9sm9660123wmb.33.2021.02.11.04.37.07
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 11 Feb 2021 04:37:08 -0800 (PST)
Subject: Re: [PATCH 1/1] docs: luks2: Mention key derival function support
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Petr Vorel <pvorel@suse.cz>
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>
References: <20210203110219.11390-1-pvorel@suse.cz>
From: Milan Broz <gmazyland@gmail.com>
Message-ID: <ffe4557d-f10a-55b3-e52a-88aaf64f7c42@gmail.com>
Date: Thu, 11 Feb 2021 13:37:06 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <20210203110219.11390-1-pvorel@suse.cz>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=gmazyland@gmail.com; helo=mail-wm1-x331.google.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-0.119, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 11 Feb 2021 12:37:17 -0000

On 03/02/2021 12:02, Petr Vorel wrote:
> To give users hint why Argon2 (the default in cryptsetup for LUKS2)
> does not work.
> 
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
> Hi,
> 
> it'd be nice to have it for Grub 2.06.
> 
> Kind regards,
> Petr
> 
>  docs/grub.texi | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index eeac9b2ce..7360da128 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4291,7 +4291,8 @@ devices; option @option{-b} configures all geli containers that have boot flag s
>  
>  GRUB suports devices encrypted using LUKS, LUKS2 and geli. Note that necessary
>  modules (@var{luks}, @var{luks2} and @var{geli}) have to be loaded manually
> -before this command can be used.
> +before this command can be used. For LUKS2 only the PBKDF2 key derival
> +function is supported (Argon2 is not yet supported).

Just a small correction - the proper term is "key derivation function" (not derival).

Milan


