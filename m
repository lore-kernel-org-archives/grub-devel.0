Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8VCn-00072p-4M
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 17:37:57 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39288)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8VCl-00072f-RI
 for grub-devel@gnu.org; Fri, 14 Jan 2022 17:37:56 -0500
Received: from [2607:f8b0:4864:20::82b] (port=36463
 helo=mail-qt1-x82b.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1n8VCj-00051T-R5
 for grub-devel@gnu.org; Fri, 14 Jan 2022 17:37:55 -0500
Received: by mail-qt1-x82b.google.com with SMTP id c19so12277420qtx.3
 for <grub-devel@gnu.org>; Fri, 14 Jan 2022 14:37:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=cY3HkOWopvOapB91AVl6nVmK0JxWMrVXSNCtX4ZFw2M=;
 b=Mr71GrH9hi350iQ7tHJ1eMVicANuobjgrSpscrViyKETqQYM+t1pMhbvcHtJdFWB19
 gtmVPVeo86hbWPvkWuLoslKgx78EZy7wkFRtJdd24/Tl2TlbF5Lg8iImeGvjIqYd7No7
 LhqoLREE/MGCa8brTxbdaemeBaetAlfzk8k6f3bKyznga8X/JD7gUbDryzi63w59aY8p
 dHPx9cKNxFQUgnWgxlkyOIO7TYJ2zWtimsrwQe5X1wqyrAbJ35pIOiTZ4JunZp8DWQBp
 q/903iFd8abLbe+8zCSEIUQTh8uNURLJ9de7WZ9Qw3ekyxntlQbq4lwSzf0wt8xOcrd5
 CKrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=cY3HkOWopvOapB91AVl6nVmK0JxWMrVXSNCtX4ZFw2M=;
 b=F7Tr/aNS2nXUoO9WMVvaTtALYpa7KBnlsYmT693XVKr839s+/x8R7JrqYgM3qg+yq/
 WFGqKAVf9C5SDoomM8AxaZwaauUVpBZAEZBKKfayGz64Dec8jZ/u4uc/MpaaUX6yW0LH
 M+W5SMu1bad5ySPYpGLvGIjry+LGilMEyd/3gwGi/RLEpleVCTlczDbLPzNFABu827/H
 AMKvsom1pPePeeE8kKqerMdMZbu5zYGy5pVCSt/6nqdgIGP6dev7ILqjRmrDVgSTjhhY
 9qHGnPHpcd+YPrZci+bya7qzp7Y77GqVpHhkqwhUulh4sGkIf4lu4Ne3SaM1Q9J74/SY
 hdIQ==
X-Gm-Message-State: AOAM531kRzBJomdcloBJbrzG2DJVgjEDrcRci13qZWKH/pkRrSZ86CFI
 QeIWVV1Y7/iU0M4ZOHMC46jeFA==
X-Google-Smtp-Source: ABdhPJwZf3lAwvzaLSI7/ruWkIMFU44uGypwktDXgjtex0KPPYnC9L3ANQBmKs2FoELdm8BexGAqSw==
X-Received: by 2002:a05:622a:4d3:: with SMTP id
 q19mr9677795qtx.372.1642199872594; 
 Fri, 14 Jan 2022 14:37:52 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id bj26sm4568386qkb.58.2022.01.14.14.37.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Jan 2022 14:37:52 -0800 (PST)
Date: Fri, 14 Jan 2022 16:35:15 -0600
From: Glenn Washburn <development@efficientek.com>
To: Jamo <jamofer@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] http: parse HTTP headers case-insensitive
Message-ID: <20220114163515.7fdcda8e@crass-HP-ZBook-15-G2>
In-Reply-To: <20220114212016.6420-1-jamofer@gmail.com>
References: <20220114212016.6420-1-jamofer@gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::82b
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Fri, 14 Jan 2022 22:37:56 -0000

On Fri, 14 Jan 2022 22:20:17 +0100
Jamo <jamofer@gmail.com> wrote:

> According to https://www.ietf.org/rfc/rfc2616.txt 4.2, header names
> shall be case insensitive and we are now forced to read headers like
> `Content-Length` capitalized.

I'm not sure if Daniel likes these backticks, perhaps normal quotes
would be better. I'll let him chime in if so.

> 
> The problem with that is when a HTTP server responds with a
> `content-length` header in lowercase GRUB gets stuck because HTTP

There should be a ',' right after "lowercase". 

> module doesn't know the length of the transmision and the call never

Just noticed that "transmision" should be spelled "transmission".

> ends.
> ---
>  grub-core/net/http.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/net/http.c b/grub-core/net/http.c
> index b616cf40b..d3ba8c799 100644
> --- a/grub-core/net/http.c
> +++ b/grub-core/net/http.c
> @@ -130,7 +130,7 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>        data->first_line_recv = 1;
>        return GRUB_ERR_NONE;
>      }
> -  if (grub_memcmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)
> +  if (grub_strncasecmp (ptr, "Content-Length: ", sizeof ("Content-Length: ") - 1)
>        == 0 && !data->size_recv)
>      {
>        ptr += sizeof ("Content-Length: ") - 1;
> @@ -138,8 +138,8 @@ parse_line (grub_file_t file, http_data_t data, char *ptr, grub_size_t len)
>        data->size_recv = 1;
>        return GRUB_ERR_NONE;
>      }
> -  if (grub_memcmp (ptr, "Transfer-Encoding: chunked",
> -		   sizeof ("Transfer-Encoding: chunked") - 1) == 0)
> +  if (grub_strncasecmp (ptr, "Transfer-Encoding: chunked",
> +			sizeof ("Transfer-Encoding: chunked") - 1) == 0)
>      {
>        data->chunked = 1;
>        return GRUB_ERR_NONE;

Aside from the minor stuff in the commit message, the patch looks good
to me.

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

