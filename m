Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRF4Z-0005bd-LZ
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2022 11:47:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56974)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRF4Y-0005Ym-Aj
 for grub-devel@gnu.org; Thu, 25 Aug 2022 11:47:10 -0400
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b]:38663)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRF4W-0000ZJ-3w
 for grub-devel@gnu.org; Thu, 25 Aug 2022 11:47:10 -0400
Received: by mail-qt1-x82b.google.com with SMTP id y18so15532207qtv.5
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 08:47:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=4Q1RkuoeA/fLrQCqmSZuaB+ztSsP8sf49l1qMO48rgQ=;
 b=rF48ITwiOcBpztuyQu5Tp4uEPTua2PZzjHgMFHRmqxLeG08lhBVe3/q7BNA5kNFjUU
 RYuHLnFic4JJuVkEw2HbUEDiaCwXer6PxBzjdxGguwftWs/wIUnHVxWv0HfQ/Uy8aafl
 2UP2+evNHw4x7QBCsBV5nP83zneeKnIYP4ehAL8Ohx4tUye2aW55tUTqeu4MM5pk3iO7
 EVEe6bLTT39ms+cigOCKoAf0yDGqnsNtDgliotPeps/1huFc5RmjdFTO8IUUUdmQO8b1
 TWlmQGpjDrfqYia12NxXkTU/YP5iYintrRUUAWBBRVd3zbZIXQPLJHnJSI/CpBNCJ7ok
 4Kmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=4Q1RkuoeA/fLrQCqmSZuaB+ztSsP8sf49l1qMO48rgQ=;
 b=Opg2jN1icJC41DGmFW4V6GR8Xbzh+xTF74NxGbhN/Fk3Lv/budv2z4V1GL7WAEdbr6
 ve1mJXqMkoKxxaUFbI+EAZ4fFHvwxarfKC6vLj4RONNtOjIu+T1dE97WVCne0hZxORjN
 XFKJf5RWlbpElZCVgCdbOeK034REVmUW4BkE0HTbAg6f4bTHZs0VUQZhWnfFho+uzS65
 g29SVRNRdYUk1Mf4hDjCoQ6EBod6jbnxYy8P+BiB6AigPZGydPajoIz9i39Q9QX97pqT
 3BgAJjDD+EUfl2do2pyaRq1HKL8pePBx02d9PyBw4yz53pn/xUYjK0nV6D/upy7pTnk3
 egDw==
X-Gm-Message-State: ACgBeo1z9afBIkpiNiWkn3nHXzMT/lUimI+fZ/7oZ6h3/6NZePhShdFF
 CmqwlMORbIoQqloFUNZqkwKgPg==
X-Google-Smtp-Source: AA6agR4UBqYTHPRrx0snPJ0c/zOZcbI6CnokSoEt3KttmhgDZhh8vBdS0900raFqwyzffIYHFO2mXQ==
X-Received: by 2002:ac8:5f83:0:b0:344:6dad:90a3 with SMTP id
 j3-20020ac85f83000000b003446dad90a3mr4114165qta.9.1661442426235; 
 Thu, 25 Aug 2022 08:47:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 y13-20020a37f60d000000b006b8e8c657ccsm16466288qkj.117.2022.08.25.08.47.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Aug 2022 08:47:06 -0700 (PDT)
Date: Thu, 25 Aug 2022 10:46:58 -0500
From: Glenn Washburn <development@efficientek.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] term/serial: Add support for PCI serial devices
Message-ID: <20220825104643.4f8adbe9@crass-HP-ZBook-15-G2>
In-Reply-To: <YwcwKK+S/DUfruvr@worktop.programming.kicks-ass.net>
References: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
 <20220824151355.6312d89d@crass-HP-ZBook-15-G2>
 <YwcwKK+S/DUfruvr@worktop.programming.kicks-ass.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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
X-List-Received-Date: Thu, 25 Aug 2022 15:47:10 -0000

On Thu, 25 Aug 2022 10:17:44 +0200
Peter Zijlstra <peterz@infradead.org> wrote:

> On Wed, Aug 24, 2022 at 03:13:55PM -0500, Glenn Washburn wrote:
> > > Index: grub2-2.06/include/grub/pci.h
> > > ===================================================================
> > > --- grub2-2.06.orig/include/grub/pci.h
> > > +++ grub2-2.06/include/grub/pci.h
> > > @@ -83,6 +83,9 @@
> > >  #define  GRUB_PCI_CLASS_SUBCLASS_VGA  0x0300
> > >  #define  GRUB_PCI_CLASS_SUBCLASS_USB  0x0c03
> > 
> > These are inconsistent with the naming of the added macros below, but I
> > prefer the more informative naming style below. Would you be
> > interested in creating a second following patch in your v2 which
> > changes these above to GRUB_PCI_CLASS_DISPLAY_VGA and
> > GRUB_PCI_CLASS_SERIAL_USB?
> 
> Like, so eh? :-)

Yep, exactly what I was thinking. Thanks.

Glenn

> 
> quilt new grub-rename-pci-class.patch;
> git grep -l -e GRUB_PCI_CLASS_SUBCLASS_USB -e GRUB_PCI_CLASS_SUBCLASS_VGA | while read file;
> do
> 	quilt add $file;
> 	sed -i -e 's/GRUB_PCI_CLASS_SUBCLASS_USB/GRUB_PCI_CLASS_SERIAL_USB/g' -e 's/GRUB_PCI_CLASS_SUBCLASS_VGA/GRUB_PCI_CLASS_DISPLAY_VGA/g' $file;
> done
> 
> ---
> Index: grub/grub-core/kern/i386/qemu/init.c
> ===================================================================
> --- grub.orig/grub-core/kern/i386/qemu/init.c
> +++ grub/grub-core/kern/i386/qemu/init.c
> @@ -168,11 +168,11 @@ enable_cards (grub_pci_device_t dev,
>  
>    class = (grub_pci_read (addr) >> 16) & 0xffff;
>  
> -  if (class == GRUB_PCI_CLASS_SUBCLASS_VGA)
> +  if (class == GRUB_PCI_CLASS_DISPLAY_VGA)
>      cmd |= GRUB_PCI_COMMAND_IO_ENABLED
>        | GRUB_PCI_COMMAND_MEM_ENABLED;
>  
> -  if (class == GRUB_PCI_CLASS_SUBCLASS_USB)
> +  if (class == GRUB_PCI_CLASS_SERIAL_USB)
>      return 0;
>  
>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_COMMAND);
> Index: grub/grub-core/video/efi_uga.c
> ===================================================================
> --- grub.orig/grub-core/video/efi_uga.c
> +++ grub/grub-core/video/efi_uga.c
> @@ -100,7 +100,7 @@ find_card (grub_pci_device_t dev, grub_p
>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
>    subclass = (grub_pci_read (addr) >> 16) & 0xffff;
>  
> -  if (subclass != GRUB_PCI_CLASS_SUBCLASS_VGA)
> +  if (subclass != GRUB_PCI_CLASS_DISPLAY_VGA)
>      return 0;
>  
>    /* Enable MEM address spaces */
> Index: grub/grub-core/video/radeon_fuloong2e.c
> ===================================================================
> --- grub.orig/grub-core/video/radeon_fuloong2e.c
> +++ grub/grub-core/video/radeon_fuloong2e.c
> @@ -72,7 +72,7 @@ find_card (grub_pci_device_t dev, grub_p
>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
>    class = grub_pci_read (addr);
>  
> -  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
> +  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
>        || pciid != 0x515a1002)
>      return 0;
>  
> Index: grub/grub-core/video/radeon_yeeloong3a.c
> ===================================================================
> --- grub.orig/grub-core/video/radeon_yeeloong3a.c
> +++ grub/grub-core/video/radeon_yeeloong3a.c
> @@ -71,7 +71,7 @@ find_card (grub_pci_device_t dev, grub_p
>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
>    class = grub_pci_read (addr);
>  
> -  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
> +  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
>        || pciid != 0x96151002)
>      return 0;
>  
> Index: grub/grub-core/video/sis315pro.c
> ===================================================================
> --- grub.orig/grub-core/video/sis315pro.c
> +++ grub/grub-core/video/sis315pro.c
> @@ -100,7 +100,7 @@ find_card (grub_pci_device_t dev, grub_p
>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
>    class = grub_pci_read (addr);
>  
> -  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
> +  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
>        || pciid != GRUB_SIS315PRO_PCIID)
>      return 0;
>  
> Index: grub/grub-core/video/sm712.c
> ===================================================================
> --- grub.orig/grub-core/video/sm712.c
> +++ grub/grub-core/video/sm712.c
> @@ -372,7 +372,7 @@ find_card (grub_pci_device_t dev, grub_p
>    addr = grub_pci_make_address (dev, GRUB_PCI_REG_CLASS);
>    class = grub_pci_read (addr);
>  
> -  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_SUBCLASS_VGA
> +  if (((class >> 16) & 0xffff) != GRUB_PCI_CLASS_DISPLAY_VGA
>        || pciid != GRUB_SM712_PCIID)
>      return 0;
>  
> Index: grub/include/grub/pci.h
> ===================================================================
> --- grub.orig/include/grub/pci.h
> +++ grub/include/grub/pci.h
> @@ -81,8 +81,8 @@
>  #define  GRUB_PCI_STATUS_DEVSEL_TIMING_SHIFT 9
>  #define  GRUB_PCI_STATUS_DEVSEL_TIMING_MASK 0x0600
>  
> -#define  GRUB_PCI_CLASS_SUBCLASS_VGA  0x0300
> -#define  GRUB_PCI_CLASS_SUBCLASS_USB  0x0c03
> +#define  GRUB_PCI_CLASS_DISPLAY_VGA           0x0300
> +#define  GRUB_PCI_CLASS_SERIAL_USB            0x0c03
>  #define  GRUB_PCI_CLASS_COMMUNICATION_SERIAL  0x0700
>  #define  GRUB_PCI_CLASS_COMMUNICATION_MODEM   0x0703
>  

