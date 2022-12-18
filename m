Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p6zIC-0006Yp-RW
	for mharc-grub-devel@gnu.org; Sun, 18 Dec 2022 14:25:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p6zIA-0006Yd-JB
 for grub-devel@gnu.org; Sun, 18 Dec 2022 14:25:46 -0500
Received: from mail-qv1-xf2e.google.com ([2607:f8b0:4864:20::f2e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p6zI8-0000NH-O1
 for grub-devel@gnu.org; Sun, 18 Dec 2022 14:25:46 -0500
Received: by mail-qv1-xf2e.google.com with SMTP id h10so5128548qvq.7
 for <grub-devel@gnu.org>; Sun, 18 Dec 2022 11:25:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=aHNZ9cDnDserQY8B/EjQR1GuQdXhU3sbkwlZqpqfU1o=;
 b=YH+gpivpEcMLAiN5zNxultJNdR8M/KFDPgQgpjfiDhgK6V9HGcWqBU6samOZhPT5Nm
 DU4MMD6QLgxMCcg7p4/nxA52rR68yvf2oY2llJNnroN8mi2ph+L51QCOZhB9Vo3IMPDO
 sv0+Si16MPY3Y4hW5+LavCauFwEz8SfYitqlUi9sqkBukqh2WvaZimz+Iz5BjG+C9FTn
 NVUcmg4xXptx4KiXzIhkilHfZodP3FLj0hYYtTX9bJ/0YTyrYYjCWAcRf8SINtEBmZ2m
 ZkUEk4pGcaGItdUNd4nxLpLZ1HW8Ue26fH2JZr2WTbsvL9JyzNps81OQLbJ73shKQJIa
 kTjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=aHNZ9cDnDserQY8B/EjQR1GuQdXhU3sbkwlZqpqfU1o=;
 b=cmqXrP3+aa0Ec7vdxvcrX1R+hlKLwLc4Fd1/SX4vIAIxURWjY0vdiwxTlwVoN/xVAj
 zv8Z0PcTBhDtiRBU+sQ08JIKRIH+NKFjB4uj9EifHqnoM+YIfQrUXXNRaOFeVw1M8CyV
 LPFkQgMXBz7NScw8M/bFU35IYYNZG/qBBeKrFK+PDtOk31g9EPzjdZb9WX/rteNnX1bE
 iF8dKizp97WkhNL3Gp9RDvlX04sWjlOYHL397zAdF6/M5morHSEv1B9JHMSneyaXFunH
 Wf+xXt2zMbRXDTGRRYTNxXWK9TdUn1nNt4c5HkdR7gFWMtbjEpsDFvuC5Kyf/Z/v+1kA
 D/UQ==
X-Gm-Message-State: ANoB5pnKD7DR06jk+5fbyzRzxz+mAKz7OLF7volv/Bb6FXPWZ1+lubpY
 A2gA2KPYFsaMnWeAjIdZT5x0g5K+dX8byQMTQy8=
X-Google-Smtp-Source: AMrXdXuV819og4dbgxzEfzt9OhJOaUeptwryEbKe0rh/RWcTWsoC7NZTSdYRu+2Il3N+iKCFgkfnJw==
X-Received: by 2002:a05:6214:3990:b0:4ee:b86a:2b5a with SMTP id
 ny16-20020a056214399000b004eeb86a2b5amr23697246qvb.20.1671391543009; 
 Sun, 18 Dec 2022 11:25:43 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 m4-20020a05620a290400b006ffa040fb5dsm5683886qkp.73.2022.12.18.11.25.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 18 Dec 2022 11:25:42 -0800 (PST)
Date: Sun, 18 Dec 2022 13:25:30 -0600
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "dkiper@net-space.pl"
 <dkiper@net-space.pl>
Subject: Re: [PATCH v2 1/1] Fix integer overflow at left shift expression on
 i386-pc platform
Message-ID: <20221218132530.71a24fad@crass-HP-ZBook-15-G2>
In-Reply-To: <X8zOMivD1Lu4eG--wer4d4Kg58P78Bj-lewznTQZgHhb2X9GXcS0ixXyoc06bBvN7JVF-a2nG610xTol8nvkKRX2tJxaKuzsbGl3ixe6hf8=@fomin.one>
References: <X8zOMivD1Lu4eG--wer4d4Kg58P78Bj-lewznTQZgHhb2X9GXcS0ixXyoc06bBvN7JVF-a2nG610xTol8nvkKRX2tJxaKuzsbGl3ixe6hf8=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2e;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2e.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Sun, 18 Dec 2022 19:25:47 -0000

On Sat, 17 Dec 2022 18:22:35 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> From 5db28aa0cb98e906adc7cb735bfa1979ce32c228 Mon Sep 17 00:00:00 2001
> From: Maxim Fomin <maxim@fomin.one>
> Date: Sat, 17 Dec 2022 18:11:34 +0000
> Subject: [PATCH v2 1/1] Fix integer overflow at left shift expression
> on i386-pc platform.
> 
> In case of large partitions (>1TiB) left shift
> expression with unsigned 'length' object and
> signed GRUB_DISK_SECTOR_BITS macro may cause
> integer overflow making calculated partition
> size less than true value. This issue is fixed
> by increasing the size of 'length' integer type
> and casting GRUB_DISK_SECTOR_BITS to unsigned
> type prior to shift expression.
> 
> Signed-off-by: Maxim Fomin <maxim@fomin.one>
> ---
>  grub-core/kern/fs.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
> index b9508296d..c196f2bf1 100644
> --- a/grub-core/kern/fs.c
> +++ b/grub-core/kern/fs.c
> @@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
>  struct grub_fs_block
>  {
>    grub_disk_addr_t offset;
> -  unsigned long length;
> +  grub_disk_addr_t length;
>  };
>  
>  static grub_err_t
> @@ -195,7 +195,7 @@ grub_fs_blocklist_open (grub_file_t file, const
> char *name) goto fail;
>  	}
>  
> -      file->size += (blocks[i].length << GRUB_DISK_SECTOR_BITS);
> +      file->size += (blocks[i].length << (grub_disk_addr_t)
> GRUB_DISK_SECTOR_BITS);

I don't know if you saw my response to your V1 patch. I won't repeat
everything here, but suffice to say I think this is unnecessary and it
would be ridiculous if it were necessary. And I don't think it does
what you think it does.

In the C99 spec[1] section 6.5.7, it says "The type of the result is
that of the promoted left operand", which you've just made sure is a
64-bit integer in the first change. Also there you'll see that integer
promotions happen for the left and right operands _individually_. So
this cast doesn't affect the left-hand side. This change really only
does anything if GRUB_DISK_SECTOR_BITS is a negative value. And if
that's the case we've got bigger problems.

>        p++;
>      }
>  

Glenn

[1] https://www.open-std.org/jtc1/sc22/WG14/www/docs/n1256.pdf

