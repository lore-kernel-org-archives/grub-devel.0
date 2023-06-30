Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qF334-0003SL-1M
	for mharc-grub-devel@gnu.org; Thu, 29 Jun 2023 21:35:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qF32z-0003S5-FZ
 for grub-devel@gnu.org; Thu, 29 Jun 2023 21:35:41 -0400
Received: from mail-ua1-x92e.google.com ([2607:f8b0:4864:20::92e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qF32x-0004g5-FD
 for grub-devel@gnu.org; Thu, 29 Jun 2023 21:35:41 -0400
Received: by mail-ua1-x92e.google.com with SMTP id
 a1e0cc1a2514c-791b8500a21so450401241.2
 for <grub-devel@gnu.org>; Thu, 29 Jun 2023 18:35:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1688088937;
 x=1690680937; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=uzKRKv+6H8gBj08Ytf14Lus1E4p/YJXvn3zhm2kk9rw=;
 b=MaWZHJ383cO14l9zwxMlXiUfRuJL0EXPGHnm91AsNqXNom8GrkumVGRs0q2rL0Xklo
 sNcwa6HgF0/m1ffLfFMD3bG4Y8x0K3LN5Jorn0ym1o5PngVS1JME+NRCmLjgSMeZRgwp
 TTI9Vie9mlLAAeCe3e1f6j/GdknPglhoPrj4dEGFcXpq4pyGaXEXW2jVGg04Bek2ii97
 pxymADVyeHEpCkjNCwH7lVwqZUDsiDsgfKNha9KkuQMEq3UxFrHW6+ge+lzV8WHWfZi5
 IBQWMm63LW1CNKNbIpDsN/wsBGIBg1WxTvUyOvClM4HxfQ9a0LgSYXexf9NnJyy5G8MN
 9W3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688088937; x=1690680937;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=uzKRKv+6H8gBj08Ytf14Lus1E4p/YJXvn3zhm2kk9rw=;
 b=PqdxYQI7t9UKFMY2wpESHm+dvUPwrgx22yCcL11ce/QnwlLXOcIeugngHOiceEdsKX
 qo1mJDbwfQWezRfjc7pTGJdVZj+abDKzJs7W2uYu1vNvTtnpMSENcQ/7pHdSRQOnn71W
 ziCqwwsfAAb/DNBZO1m0XfCHbpOCQNDF2L/IbCiJ6MwaKzfsSafdvSq+/i9lZnH3oLmt
 h09oI4UQrZnnBuJK7EnxYg3FFAg4AIrv8V2AdrV8+GTHY7Y/77KX8GfFNdSGupgOsn4S
 +CTA5csIhw7ifgLzq7Y7Zc+uwstEzHClex6FLML5f9wkbShBpH3TGUfXhB4gaxAPunNE
 F8wg==
X-Gm-Message-State: ABy/qLbmWWtrGGd57tPNV/sx6XGqxaOVG68YHIp+fC6OH6xnzKruoUFJ
 htO4p0LEhb9XgcVzfuP1+OHf3g==
X-Google-Smtp-Source: APBJJlE3vlIJTl4PMf1SH4phNyaD3De0p66S72idwCswsu903Ph6d2NqCPNfGPuq+8W8tHSTjcnl8g==
X-Received: by 2002:a67:f811:0:b0:443:83ef:1913 with SMTP id
 l17-20020a67f811000000b0044383ef1913mr853548vso.8.1688088937488; 
 Thu, 29 Jun 2023 18:35:37 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o12-20020a67e14c000000b00440acda11e6sm2437012vsl.21.2023.06.29.18.35.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Jun 2023 18:35:37 -0700 (PDT)
Date: Thu, 29 Jun 2023 20:35:17 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, ardb@kernel.org, dimitri.ledkov@canonical.com,
 julian.klode@canonical.com, mjg59@srcf.ucam.org, pjones@redhat.com,
 rshailu.yash@gmail.com, tobias.powalowski@googlemail.com,
 thomas.frauendorfer@gmail.com
Subject: Re: [PATCH v2 1/2] efi: Drop __grub_efi_api attribute from
 shim_lock->verify() call
Message-ID: <20230629203517.786136fa@crass-HP-ZBook-15-G2>
In-Reply-To: <20230629180232.1023-2-daniel.kiper@oracle.com>
References: <20230629180232.1023-1-daniel.kiper@oracle.com>
 <20230629180232.1023-2-daniel.kiper@oracle.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::92e;
 envelope-from=development@efficientek.com; helo=mail-ua1-x92e.google.com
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
X-List-Received-Date: Fri, 30 Jun 2023 01:35:45 -0000

On Thu, 29 Jun 2023 20:02:31 +0200
Daniel Kiper <daniel.kiper@oracle.com> wrote:

> ... because (surprisingly) it uses System V AMD64 ABI on x86-64
> architecture...
> 
> Fixes: 6a080b9cd (efi: Add calling convention annotation to all prototypes)
> 
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> Acked-by: Ard Biesheuvel <ardb@kernel.org>
> ---
>  include/grub/efi/api.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
> index 16161e1f0..f3c50ed5d 100644
> --- a/include/grub/efi/api.h
> +++ b/include/grub/efi/api.h
> @@ -1777,7 +1777,7 @@ typedef struct grub_efi_block_io grub_efi_block_io_t;
>  
>  struct grub_efi_shim_lock_protocol
>  {
> -  grub_efi_status_t (__grub_efi_api *verify) (void *buffer, grub_uint32_t size);
> +  grub_efi_status_t (*verify) (void *buffer, grub_uint32_t size);

I would suggest adding a comment above this line, something like:

  The shim_lock_protcol uses System V AMD64 ABI on x86-64 as specified
  in __insert specification reference here__, unlike most UEFI protocol
  methods, which use the MSABI calling convention.

I may have some details wrong in the above, so change as needed. Also,
I'm confused by your commit message. If this is only on x86-64, what
about the other EFI architectures? This change's contents suggest it
applies to all of them. Or is the shim lock protocol itself limited to
x86-64 architectures?

Glenn

>  };
>  typedef struct grub_efi_shim_lock_protocol grub_efi_shim_lock_protocol_t;
>  

