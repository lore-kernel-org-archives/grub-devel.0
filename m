Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8YZp-0005NM-5g
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 21:13:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46514)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1n8YZm-0005Mg-7m
 for grub-devel@gnu.org; Fri, 14 Jan 2022 21:13:55 -0500
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122]:51558)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <heinrich.schuchardt@canonical.com>)
 id 1n8YZi-0005Ij-SX
 for grub-devel@gnu.org; Fri, 14 Jan 2022 21:13:53 -0500
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 481D03F164
 for <grub-devel@gnu.org>; Sat, 15 Jan 2022 02:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1642212827;
 bh=hNzQatl8ctfuQg5GowboErxPiMIzyZt0bXV3E9e7aUQ=;
 h=Message-ID:Date:MIME-Version:Subject:To:References:From:Cc:
 In-Reply-To:Content-Type;
 b=VoP2Wy4epaZePyW0ZUV8oxygPVtdOErx637tWO9CzPGQX+Av97zlo9oKm4JJRQoVO
 1QxMnMCaMW16szjwwvDvS/54j3NV+uGuBR5G9ZtqwA8568uUD16CKlcrg68jSFZn8M
 Puij2Grs82ZLlfEwMBlt0WiTv8N1VPvS0vWhwWvbit1FX1+fkbm580K38CtLIoE5ss
 STvZPHYpe0+yyAa8d/LT8AJJ2VaXEBS4dbTqcNPEbbPXnk3zHDHv5rbsYHRERlhu+Y
 RpHD5xmd2lIjspFWR3rs8+O8D7P93aB0c/6VJ0TqvaucVg7eEEUADKYBJJwx6ey1FP
 i7tkM8GneEvYg==
Received: by mail-wm1-f71.google.com with SMTP id
 n13-20020a05600c3b8d00b0034979b7e200so3076345wms.4
 for <grub-devel@gnu.org>; Fri, 14 Jan 2022 18:13:47 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:message-id:date:mime-version:user-agent:subject
 :content-language:to:references:from:cc:in-reply-to
 :content-transfer-encoding;
 bh=hNzQatl8ctfuQg5GowboErxPiMIzyZt0bXV3E9e7aUQ=;
 b=vmfV7aqYNc/5OVn1FPgaV0HijyN1S/Yk04xiZjfz/u3ezN8RbHQDX3KVxJeVNxt8k2
 XdbiFLXq9VvDCj6ifTo7vd2hrYrxCiPPYJZtab2V5sNMSr3TYup+a+YPhAH4BJ8YXdjm
 zDNgt4RzBJZZmuc/SRpL1XFG27iPRW/row2a+uWeanq4RIU0arBhvEChMIBn5FvV22E1
 pgx5JcIBXx1/PzBwjut6WHWdYkGwS4/bYA2duovdF0So5FfBLq4WNZ+VluEgB6MXeN8Q
 Z6ex4Xur8z0UtC2/ZAbu4ytJpmymVqpXopb2o32gRLckQFGtRPVajzsqA6LwHe32Zxwj
 SdHw==
X-Gm-Message-State: AOAM533z4CFikVdzCUkHUSCIYShH91VrH3tWvPIXVAJXDKyjmTaBY3wO
 hzHK5dTZIZs37qQEHIJjzkcUzrtazkDyaR1i1iRenKjMmjo5p3kEi5MgVBJzNcqsbF+mR1r92S+
 HKogvylgAiIPt8Y4NGn1CPouE2+Z0
X-Received: by 2002:a05:600c:2048:: with SMTP id
 p8mr10637215wmg.119.1642212826948; 
 Fri, 14 Jan 2022 18:13:46 -0800 (PST)
X-Google-Smtp-Source: ABdhPJyvwd9ZErFzSo6x0tikPEqBiP7wqUOZU3F6ruH8x+i28mb0KDv7NyAS+16R/c70DB+wLPDbzg==
X-Received: by 2002:a05:600c:2048:: with SMTP id
 p8mr10637202wmg.119.1642212826663; 
 Fri, 14 Jan 2022 18:13:46 -0800 (PST)
Received: from [192.168.123.94] (ip-88-152-144-107.hsi03.unitymediagroup.de.
 [88.152.144.107])
 by smtp.gmail.com with ESMTPSA id c12sm6919623wrr.7.2022.01.14.18.13.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 14 Jan 2022 18:13:46 -0800 (PST)
Message-ID: <b708db01-6c3e-b003-6955-930bf7f0b541@canonical.com>
Date: Sat, 15 Jan 2022 03:13:45 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH] http: parse HTTP headers case-insensitive
Content-Language: en-US
To: Jamo <jamofer@gmail.com>
References: <20220114234638.22208-1-jamofer@gmail.com>
From: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20220114234638.22208-1-jamofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=heinrich.schuchardt@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.595,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sat, 15 Jan 2022 02:13:55 -0000

On 1/15/22 00:46, Jamo wrote:
> According to https://www.ietf.org/rfc/rfc2616.txt 4.2, header names
> shall be case insensitive and we are now forced to read headers like
> "Content-Length" capitalized.
> 
> The problem with that is when a HTTP server responds with a
> "content-length" header in lowercase, GRUB gets stuck because HTTP
> module doesn't know the length of the transmission and the call never
> ends.

This seems to be v2 of the patch.

To make reviewing easier , please, consider the following for future 
submissions:

Put the version number into the subject line:

     [PATCH v2] http: parse HTTP headers case-insensitive

and add a description of the change between the patches after triple 
hyphens:

---
v2:
	typos fixed

No need to resend this time.

> ---
>   grub-core/net/http.c | 6 +++---
>   1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index b616cf40b..d3ba8c799 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -130,7 +130,7 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>         data->first_line_recv = 1;
>         return GRUB_ERR_NONE;
>       }
> -  if (grub_memcmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)
> +  if (grub_strncasecmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)

This comparison might still be too restrictive: The RFC 2616 
specification says:

"The field value MAY be preceded by any amount of LWS (linear white 
space), though a single SP is preferred."

LWS  = [CRLF] 1*( SP | HT )

So the header might look like

"Content-length:\t  3495".

or like

"Content-length:3495".

So here you should not test for the space but only for the string 
"Content-Length:".

>         == 0 && !data->size_recv)
>       {
>         ptr += sizeof ("Content-Length: ") - 1;
> @@ -138,8 +138,8 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>         data->size_recv = 1;
>         return GRUB_ERR_NONE;
>       }
> -  if (grub_memcmp (ptr, "Transfer-Encoding: chunked",
> -		   sizeof ("Transfer-Encoding: chunked") - 1) == 0)
> +  if (grub_strncasecmp (ptr, "Transfer-Encoding: chunked",
> +			sizeof ("Transfer-Encoding: chunked") - 1) == 0)

Here you need two comparisons and a function to skip the optional 
whitespace between the tokens. You should check that "chunked" is 
followed by LWS.

"Transfer-Encoding: chunkedMeat" should not match.
"Transfer-Encoding:chunked\t" should match.

Best regards

Heinrich

>       {
>         data->chunked = 1;
>         return GRUB_ERR_NONE;

