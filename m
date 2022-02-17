Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nKoOv-0008L0-Gt
	for mharc-grub-devel@gnu.org; Thu, 17 Feb 2022 16:33:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51628)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nKoOt-0008Hu-Tj
 for grub-devel@gnu.org; Thu, 17 Feb 2022 16:33:19 -0500
Received: from [2607:f8b0:4864:20::72a] (port=35566
 helo=mail-qk1-x72a.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nKoOr-0007aB-Tu
 for grub-devel@gnu.org; Thu, 17 Feb 2022 16:33:19 -0500
Received: by mail-qk1-x72a.google.com with SMTP id j78so1373851qke.2
 for <grub-devel@gnu.org>; Thu, 17 Feb 2022 13:33:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=EKQ26jwJyYvoFM44cYOsT4h8PGP0cVwIF/etPmjZkqo=;
 b=jH9KvaX5wE62okOCiFLnGZMrkVcp44hTgpO1cgl78HTOVcbix0UQZu6412c7ehJEZh
 3HtgMHMOe408OceirnPzz5mccNpPfZxEOiA6NCfejD0D4W98bSLFmJAnKMQAe8BpmvQm
 9PXyFKb1y2IAEi3qS/0wKA1PP/fdxtxOIjN5OgS77Vx91Yn/34Zl5RfPnWWntIlZi/6H
 zbf/oLP0C1sywrycqLmkDyEc0/QqW+gvZiaUlHRoobXNLTqNKi6H8rLOaxgJ23pFTWAC
 ADjGYib1bqBcDGtLi9OM7aMq0iLCDSpmT/y/TzTa7pdsq33YJY6iCF/wKvgE6yFc9+U5
 Dt1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=EKQ26jwJyYvoFM44cYOsT4h8PGP0cVwIF/etPmjZkqo=;
 b=ylTEzQ+SnQCaPBJPlK8bmapGQx5o2LKgHEsBcS1kCWAfSGgVGqgzpqJiA51cWPnJzh
 uYbJlEfogWn+fUscx+NyA0Cm9fO1sp6ARM6W4WLX9MuXhshJd0r13RxAVaywEexKCTbD
 mJpps2h/QFftVX5nod/CsknEbqyg8D8T7T2+pbv72OG5TpXHwmixeNlqosr8OdFOdIRF
 Jn95/sVYa8t9bJ1GRMrzpTUzqMncv1BCx12EK47EYTNh4rfCWQ4k9UNBG7YeaXuYYdAn
 XD+n3Kn8HWOC0RG9jwHKbtxXI/azJ6TdRhnJjjAJH55hHAqN2LJDHcEqYpDlOhPIk+fa
 5i7Q==
X-Gm-Message-State: AOAM532K+MqQNJJWCASwbLJerHgjaC2tnpJpqJq+5PN7mYXULV+DFPWr
 RD5RvRQI5FVpRJIXcLtVoKrbzRGbNPwWgA==
X-Google-Smtp-Source: ABdhPJyM5w+a4+LIewUEuw6S3686TgoXnuGuV2zKsmXlSdtTfa7PMmz3EBuxyylT7+K7haVqAD5D4g==
X-Received: by 2002:a05:620a:1673:b0:62c:da57:aa32 with SMTP id
 d19-20020a05620a167300b0062cda57aa32mr114707qko.203.1645133596357; 
 Thu, 17 Feb 2022 13:33:16 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 (garza.riseup.net. [198.252.153.109])
 by smtp.gmail.com with ESMTPSA id l25sm20747418qki.85.2022.02.17.13.33.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Feb 2022 13:33:16 -0800 (PST)
Date: Thu, 17 Feb 2022 15:32:52 -0600
From: Glenn Washburn <development@efficientek.com>
To: Qiumiao Zhang via Grub-devel <grub-devel@gnu.org>
Cc: Qiumiao Zhang <zhangqiumiao1@huawei.com>, fengtao40@huawei.com,
 rose.chen@huawei.com, yanan@huawei.com
Subject: Re: [PATCH] net: fix null pointer dereference when parsing
 ICMP6_ROUTER_ADVERTISE messages
Message-ID: <20220217153252.14af7e8e@crass-HP-ZBook-15-G2>
In-Reply-To: <20220217134858.1997-1-zhangqiumiao1@huawei.com>
References: <20220217134858.1997-1-zhangqiumiao1@huawei.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2607:f8b0:4864:20::72a
 (failed)
Received-SPF: pass client-ip=2607:f8b0:4864:20::72a;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72a.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, PDS_HP_HELO_NORDNS=0.659, RCVD_IN_DNSWL_NONE=-0.0001,
 RDNS_NONE=0.793, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Thu, 17 Feb 2022 21:33:20 -0000

On Thu, 17 Feb 2022 21:48:58 +0800
Qiumiao Zhang via Grub-devel <grub-devel@gnu.org> wrote:

> During UEFI PXE boot in IPv6 network, if the DHCP server adopts stateful automatic
> configuration, when the client receives the ICMP6_ROUTER_ADVERTISE message multicast
> from the server, it will cause the problem of dereference null
> pointer and cause the grub2 program to crash.

This commit message could be more clear. Maybe have something like:

  During UEFI PXE boot in IPv6 network, if the DHCP server adopts
  stateful automatic configuration, then the client receives a
  ICMP6_ROUTER_ADVERTISE multicast message from the server. This may be
  received without the interfaced having a configured network address,
  so orig_inf will be null, which can lead to a null dereference when
  creating the default route.

Of course, assuming that the above is in fact correct.

> 
> Fixes bug: https://savannah.gnu.org/bugs/index.php?62072
> ---
>  grub-core/net/icmp6.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/grub-core/net/icmp6.c b/grub-core/net/icmp6.c
> index 2cbd95d..264fc4a 100644
> --- a/grub-core/net/icmp6.c
> +++ b/grub-core/net/icmp6.c
> @@ -477,7 +477,7 @@ grub_net_recv_icmp6_packet (struct grub_net_buff *nb,
>  
>  	    /* May not have gotten slaac info, find a global address on this
>  	      card.  */
> -	    if (route_inf == NULL)
> +	    if (route_inf == NULL && orig_inf != NULL)

So if orig_inf == NULL and route_inf == NULL here, we do not set a
default route. Does this have any implications to be concerned about?

In this case, can we still find a good route interface and setup a
default route?

Glenn

>  	      {
>  		FOR_NET_NETWORK_LEVEL_INTERFACES (inf)
>  		{

