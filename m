Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmMxz-0003IA-Ol
	for mharc-grub-devel@gnu.org; Wed, 04 May 2022 17:55:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmMxx-0003Hp-Gl
 for grub-devel@gnu.org; Wed, 04 May 2022 17:55:25 -0400
Received: from mail-vs1-xe29.google.com ([2607:f8b0:4864:20::e29]:40464)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1nmMxw-0007IU-1S
 for grub-devel@gnu.org; Wed, 04 May 2022 17:55:25 -0400
Received: by mail-vs1-xe29.google.com with SMTP id y74so2525211vsy.7
 for <grub-devel@gnu.org>; Wed, 04 May 2022 14:55:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=n1JoO/FM5QOzoe2p8w09ovlFTzvfKQ5gOnIv9flej/I=;
 b=dTbzgW+koIcakMBuyt8SIC//Zu6gPctNvmNAPNbhwAQW7vG8CKUuL3E6vBNcn1S1Rq
 RNiIxEEvCrmVSD3XIXy8Aee+GMcrrT8JCULl50mnS+upUsFpjOBRGFoHMZdCglx3Lf70
 xs29VC1lTbsrIhkjmpvaL3L+5Lz5a05O05ST23E6ThP///QzQ/YE42b0/cloP/Ewk2NL
 AlH3H3dTshxfEOc1DchzybZH/LGXZvA0vzTUpO3RKQc6P3LNijV1WzKKRvog6t6XSL0b
 JqGVt/T3V+SilUsqfOMaNRPQKdYX6bjV6bewuH5ssEP3OQ2sk0loutJa7EULbzsqqTl1
 OFjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=n1JoO/FM5QOzoe2p8w09ovlFTzvfKQ5gOnIv9flej/I=;
 b=q96YdaMRUIAI/t3YvcJBsFGpC8g5A/oA4JVjO28bhuKE8Sl/WPsGS98rXm2y30RCq2
 p4nGksVYB1bkCVxvJqAyvjW/I+O9hOvASoWJuF5K/l7sWMr01tBZldLmJdYrh5C5FI4p
 ZfNfU0kCaPL0nM2/8W1tB2Kpw+dVUmfrwK0WuIWO03o24boj4BKA/GtsBFg1WMBPu9CW
 ql518Vy+XRjKNPUxCFjFtV6epJyBkWMTXD+oH6vNj6MBWDeEZJX+tv48NuVpHG32WKBv
 xJcgqVwXWFZPqVtKRBCAHLfeBfoe2aQqSZuJBjdcX0JGuDiVwCm/1m5zO/Y88oXIa2uQ
 h9SQ==
X-Gm-Message-State: AOAM530cg5u78uTd/ZDzVnzWybq3Qezm9nP+RtIOfI9WvBLoDE9DPe3E
 m9Q8pD6huan6mXOh/LavjVGfFRfdiVe8jU0l
X-Google-Smtp-Source: ABdhPJyTDwsuxQCR8bQ+zY966b/eOjZhiBWhtllkNcIndXRo9cQDLZj4WN5oBrdSi0fgn8/wgqL0tw==
X-Received: by 2002:a67:fe17:0:b0:32c:e77e:c3b4 with SMTP id
 l23-20020a67fe17000000b0032ce77ec3b4mr7299155vsr.11.1651701322966; 
 Wed, 04 May 2022 14:55:22 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o8-20020ab06048000000b003605c1e61dfsm4981ual.0.2022.05.04.14.55.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 04 May 2022 14:55:22 -0700 (PDT)
Date: Wed, 4 May 2022 16:55:09 -0500
From: Glenn Washburn <development@efficientek.com>
To: Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH v2 2/3] commands/probe: improve support of LUKS2 devices
Message-ID: <20220504165509.469cb189@crass-HP-ZBook-15-G2>
In-Reply-To: <20220329103158.4096409-3-pierre-louis.bonicoli@libregerbil.fr>
References: <20220329103158.4096409-1-pierre-louis.bonicoli@libregerbil.fr>
 <20220329103158.4096409-3-pierre-louis.bonicoli@libregerbil.fr>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::e29;
 envelope-from=development@efficientek.com; helo=mail-vs1-xe29.google.com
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
X-List-Received-Date: Wed, 04 May 2022 21:55:25 -0000

On Tue, 29 Mar 2022 12:31:57 +0200
Pierre-Louis Bonicoli <pierre-louis.bonicoli@libregerbil.fr> wrote:

> The --target=drive option of the probe command doesn't handle LUKS2
> devices:
> 
>   # dd if=/dev/zero of=data count=10 bs=1M
>   # losetup --show -f data
>   /dev/loop4
>   # echo -n pass | cryptsetup luksFormat -v --type luks2 /dev/loop4
>   Key slot 0 created.
>   Command successful.
>   # echo -n pass | cryptsetup -v open /dev/loop4 test
>   No usable token is available.
>   Key slot 0 unlocked.
>   Command successful.
>   # grub-probe --device /dev/mapper/test --target=drive
>   (hostdisk//dev/mapper/test)
> 
> The updated output:
> 
>   # grub-probe --device /dev/mapper/test --target=drive
>   (cryptouuid/be6f4e00637148a9a40453fe9cb7f0a5)
> ---
>  grub-core/osdep/devmapper/getroot.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/grub-core/osdep/devmapper/getroot.c b/grub-core/osdep/devmapper/getroot.c
> index 9ba5c9865..96781714c 100644
> --- a/grub-core/osdep/devmapper/getroot.c
> +++ b/grub-core/osdep/devmapper/getroot.c
> @@ -138,7 +138,8 @@ grub_util_get_dm_abstraction (const char *os_dev)
>        grub_free (uuid);
>        return GRUB_DEV_ABSTRACTION_LVM;
>      }
> -  if (strncmp (uuid, "CRYPT-LUKS1-", 12) == 0)
> +  if (strncmp (uuid, "CRYPT-LUKS1-", sizeof ("CRYPT-LUKS1-") - 1) == 0
> +      || strncmp (uuid, "CRYPT-LUKS2-", sizeof ("CRYPT-LUKS2-") - 1) == 0)

I like using the sizeof() instead of a literal. And as mentioned in
comments on patch #3, it seems better to me to not add another strncmp,
but to only check for the prefix "CRYPT-LUKS".

>      {
>        grub_free (uuid);
>        return GRUB_DEV_ABSTRACTION_LUKS;

Glenn

