Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRF8r-0000yt-34
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2022 11:51:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRF8p-0000u5-Aj
 for grub-devel@gnu.org; Thu, 25 Aug 2022 11:51:35 -0400
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832]:46821)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRF8n-0001EY-RD
 for grub-devel@gnu.org; Thu, 25 Aug 2022 11:51:34 -0400
Received: by mail-qt1-x832.google.com with SMTP id cr9so15520980qtb.13
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 08:51:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=w9xqRD4m7LRa7oN/q7j25a48qu/Na8wEMoAMhkTkY4E=;
 b=gd1SIYaqer0K+McYMXA4jRiMtm9vxSnkcji1RMcibZD3UF6ZZCXn+jvcV05a3vciy4
 LHiWQZyu2aKADTBabag0EtIvcE7qnYHgd09OVv7mmUb50Du+HFnWxW9F3dXxYOHSiHJw
 ZSYbVnxXE71BNGaYkIjpos5woagDICBuwGtTlF66zuz/tDSzaUABULlf8qaU6jo+Ip2w
 LrIlKieHwTYvoCJx0m1fxkZeL9wDgKEKeUke2Ridlg71br0nVj+7ikQxe1rxh6gJr7kR
 llNwK6+NhCsA4xITMjIjPbo8j9Y7cyGe0msUDHY9rFoUehZangbSTRLNVOae/mhbhElZ
 bjMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=w9xqRD4m7LRa7oN/q7j25a48qu/Na8wEMoAMhkTkY4E=;
 b=HOSCV04SoiDlljs4AfddoOMczf5xTAP2k2ytc0YQwzHV6iUIXIATYJD54ECKkMXIN8
 gtMER0ZUE/X5hhib5GFRyK7BrMm2pwIQDd41I6vqYC/99Ew+ZJPdy4LizscbFGGxeAg5
 yJqUclU7niZivvsz+a0TiqaZoFe2BdhVl/PjYsJOr6x41Kz02isR37Ok7+ZMBAZkkmNV
 3jaRjEkHHstEt3OOjWOqH2c53eCp6yencT4D69w4vn+RMhm54sbfvcD1emVP9mp0q8Hy
 V+S+KdxV3xO4QrN/CHtsVNa5NSgOmejPdEvPmfTLYq3Q2KhlcAdenukIKveVyXQVHQfq
 y9eg==
X-Gm-Message-State: ACgBeo2GKwoHe2y6bFZ6Q3xVSFCo63LF5XwpGUAvrCD/VBEvTl1B5hc5
 6zZnL0JqVT+rTTmDQrKI2lpuoP+pc3RL0w==
X-Google-Smtp-Source: AA6agR54bUs0UjiLsSl/3UO7Phr3mvTSQ8SMU4vZzG4mCKmTIo9xiNLdOk/KqP1UUB8jgmKPWaL5aw==
X-Received: by 2002:a05:622a:c6:b0:344:9c4b:1b23 with SMTP id
 p6-20020a05622a00c600b003449c4b1b23mr4036279qtw.567.1661442692750; 
 Thu, 25 Aug 2022 08:51:32 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 i12-20020ac85c0c000000b0031eb393aa45sm15554626qti.40.2022.08.25.08.51.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Aug 2022 08:51:32 -0700 (PDT)
Date: Thu, 25 Aug 2022 10:51:29 -0500
From: Glenn Washburn <development@efficientek.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] term/serial: Add support for PCI serial devices
Message-ID: <20220825105129.65b7b9f0@crass-HP-ZBook-15-G2>
In-Reply-To: <YwcrbNjMmOXc2Sah@worktop.programming.kicks-ass.net>
References: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
 <20220824151355.6312d89d@crass-HP-ZBook-15-G2>
 <YwaRovV+dHhXZB1M@worktop.programming.kicks-ass.net>
 <20220824183627.62abec4e@crass-HP-ZBook-15-G2>
 <YwcrbNjMmOXc2Sah@worktop.programming.kicks-ass.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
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
X-List-Received-Date: Thu, 25 Aug 2022 15:51:35 -0000

On Thu, 25 Aug 2022 09:57:32 +0200
Peter Zijlstra <peterz@infradead.org> wrote:

> On Wed, Aug 24, 2022 at 06:36:27PM -0500, Glenn Washburn wrote:
> > You will need to run the bootstrap script in the root of the repo to
> > rebuild the build scripts before running configure and make.
> 
> FWIW bootstrap scribbles INSTALL

Its been a while since I've looked at this. But I believe that INSTALL
is copied to INSTALL.grub. Is INSTALL getting overwritten with a
default INSTALL not related to GRUB? I'm unsure of what you're really
wanting to convey here. Something actionable?

Glenn

