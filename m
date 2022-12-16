Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p6EmF-0007JF-SQ
	for mharc-grub-devel@gnu.org; Fri, 16 Dec 2022 12:45:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p6EmB-0007CN-OK
 for grub-devel@gnu.org; Fri, 16 Dec 2022 12:45:41 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1p6Em9-0004Kq-KT
 for grub-devel@gnu.org; Fri, 16 Dec 2022 12:45:39 -0500
Received: by mail-pg1-x532.google.com with SMTP id 142so2273931pga.1
 for <grub-devel@gnu.org>; Fri, 16 Dec 2022 09:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=HBTeGdzHwUDrir31Vfp5J9r6Ec0kseIaYyWIbWrIKRg=;
 b=tgVu/fgpdshvrBfuJdZJTwawsZCMwIxoq4KwkqYm8ns7Mof2+cYhyMn4ACxCG4KGIJ
 E1ts/fgoZg/zL/GXS/2stxIEehVAj2tfUIPXiK80yzAnvJZdBvOG/NTfw6tRTeMm3RyO
 25EwLasZv8jI9jA1ljmze2R8JzKnO64AK74l6Buepgl2Fkrk2swCui0Q+QBUJIPDSOz8
 VvGLK9dbPMhCGHt2iFO0wzyovyOdT+ibNwllaJLQwaI2hZwyFOYLcFqx/Ebbh0lc+V+2
 wV7QBAzAaaFf5UYWJZVVS64gGnAGP9GLbvRWg5m6+JgewcB4zkcIYkeE0/DO8gulrjeK
 EdTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=HBTeGdzHwUDrir31Vfp5J9r6Ec0kseIaYyWIbWrIKRg=;
 b=3MaXz96Hf6cFhRfRd9wPDei+D6i1zx2mlWna8x018R5asz/sHveuxEmL4TkuFpOlOu
 Vxsr66d4cfLF9ZtbajNPbFZif22IV9MLE+4GZif0B/uK6JtHjRzHUxQFyLKmPYUEwTrF
 2grRgIl8BE/QhCcTVBZdy8mUyaRmVHljZeW7NYM8htqmK5g228h2LHNCUoQ141CaQUeo
 v1/0bODYG6396TzK30z3Y1Y2ZDrm6/0Y2ufAXSZ3KOrP3M1srCMyysZXrY8pEHkiNkBr
 wFRBvKxWiVIWFiwB7znjpYWUJ9r1T+sXxqtPhO8A6dq1AVCUpcNEijozpUxJMOLOfqv4
 YBOQ==
X-Gm-Message-State: ANoB5pmBH22QzXBNiTCnR1sIlYaZkAS3lY7LPGUqij1qbVxE/Oc10j2V
 i6CAYbEYQ6yXU2XV1DQoKV8lKQ==
X-Google-Smtp-Source: AA0mqf49ZI4fLcaIMsA8AJQi2Y0nhuNiWQtqEL3f7UVrQ9e0buMr2XEjUHkzdartEWjxvJXuwHrzBw==
X-Received: by 2002:a05:6a00:188b:b0:576:9eed:61de with SMTP id
 x11-20020a056a00188b00b005769eed61demr44958541pfh.4.1671212735213; 
 Fri, 16 Dec 2022 09:45:35 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([187.195.113.169])
 by smtp.gmail.com with ESMTPSA id
 z25-20020aa79f99000000b0057627521e82sm1750644pfr.195.2022.12.16.09.45.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 Dec 2022 09:45:34 -0800 (PST)
Date: Fri, 16 Dec 2022 11:45:23 -0600
From: Glenn Washburn <development@efficientek.com>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, "dkiper@net-space.pl"
 <dkiper@net-space.pl>
Subject: Re: [PATCH] Fix integer overflow at left shift expression
Message-ID: <20221216114523.15e98a23@crass-HP-ZBook-15-G2>
In-Reply-To: <OZwDXq_di-WnejPzEu4N0fr216ZgKRGLAJo53Gwa3EXydgHptvSvTrAVQPYD1aysS4G1L8xrOVmTw-eX9UduMKTDFAeIR0Fhz0lbEnKyAJs=@fomin.one>
References: <OZwDXq_di-WnejPzEu4N0fr216ZgKRGLAJo53Gwa3EXydgHptvSvTrAVQPYD1aysS4G1L8xrOVmTw-eX9UduMKTDFAeIR0Fhz0lbEnKyAJs=@fomin.one>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=development@efficientek.com; helo=mail-pg1-x532.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 16 Dec 2022 17:45:41 -0000

On Sun, 04 Dec 2022 13:06:37 +0000
Maxim Fomin <maxim@fomin.one> wrote:

> From db82faafba5e7eccd9fd6c0b7314f7322c1aecbd Mon Sep 17 00:00:00 2001
> From: Maxim Fomin <maxim@fomin.one>
> Date: Sun, 4 Dec 2022 12:05:34 +0000
> Subject: [PATCH] Fix integer overflow at left shift expression.
> 
> In case of large partitions (>1TiB) left shift
> with signed int GRUB_DISK_SECTOR_BITS macro may
> cause integer overflow which results in wrong
> partition size.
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
>       p++;

Is this change actually necessary? You're making sure that
GRUB_DISK_SECTOR_BITS is treated as a 64-bit integer, but it would be
crazy for it to even be more than an 8 bit integer. Is there some other
desirable effect of this?

>      }
>  

Glenn


