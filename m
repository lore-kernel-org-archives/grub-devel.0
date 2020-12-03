Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkoy3-0008Un-H2
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2020 08:48:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58518)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkoy2-0008Ue-8e
 for grub-devel@gnu.org; Thu, 03 Dec 2020 08:48:18 -0500
Received: from mail-lf1-x144.google.com ([2a00:1450:4864:20::144]:38157)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kkoxz-00022D-QP
 for grub-devel@gnu.org; Thu, 03 Dec 2020 08:48:17 -0500
Received: by mail-lf1-x144.google.com with SMTP id s27so2788871lfp.5
 for <grub-devel@gnu.org>; Thu, 03 Dec 2020 05:48:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=huC0/yiYW2u9fx5EKyImJz3jTnBohoI+jmiXJs61FZI=;
 b=PmQq0G2wYHK6ZswQPav4l8ukZf5RtXjYau1CDur7qIQreOlkhSAnJJspNYMD75+mYd
 6TD09t2NARyL5Baqty2axg/vPJRBukeyDgbgyCD6vqXo3fcdYazypQ/YjIksk96EWxjg
 fFrBmgZ1Xtth9XK/ZoPhXpl6nmOCMsWKUfyjABxI8eh6HlX/2pycvzuadniF5WNFSTGv
 oT3n0P+3S2jpxj8aCJD1sryrT7KZ5R5yljjYznqlQUKkhWZAq3UpS2Ue5++1X3p+AwOu
 gBbQgx9inV7cuY7DvQao3ThAcZUQOK435guBdoRGspjS5ZdUPHkAcA05GjJa7HGUTkUa
 ldwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=huC0/yiYW2u9fx5EKyImJz3jTnBohoI+jmiXJs61FZI=;
 b=atMxh5pmOU9tXIxPrxD4L8ghtueOXgnercUFDK4rQx8TPIfpPmhFSMkCpWjXCp46CX
 GLnuJQqghSMCNPUY2VVLxSj9i2XvOTkMqvJN9+UBKne4KMnqxtbryJQnv+956gU1yqzF
 zVsNQLFcxjyc5RFOD7LcUgBngfhGVQ01dEwoeLnLKwI1mEj9iXu1l6Tam5ZtVZsOE2Eb
 lbhlT5nWvjUgoHqOb8LWOsrbQ9CBH/lEU4lAGZWzHe0aMJoQJkqTAhLEeGW9ThK4hx9P
 y769D7VPUTYrjrnt4Rs+GlJbKni8lgF6qukElhKVdQVrmJPbftFSfbMKtjNqRj7sZgbh
 A1+g==
X-Gm-Message-State: AOAM532TxZtx/h7uwUo1CDDfKDTVjjr3KgAieAAHPySRs08o6hXEmtbg
 qWlmW2DPs37dG0McFEl+50X8JxlRd35OyA==
X-Google-Smtp-Source: ABdhPJzXgwvJZZOKi0MMl3s4n+i9YGX1tAL/ZUhpcujG5ngt+5vlXNDtzmJ/ClcurEzay8XImIuDzw==
X-Received: by 2002:a19:2d45:: with SMTP id t5mr1361211lft.445.1607003293160; 
 Thu, 03 Dec 2020 05:48:13 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id g6sm519180lfb.291.2020.12.03.05.48.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2020 05:48:12 -0800 (PST)
Date: Thu, 3 Dec 2020 07:47:59 -0600
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: development@efficientek.com, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH] arm-coreboot: Declare global struct ps2_state as static
 so symbols don't cause link failure
Message-ID: <20201203074759.47a0802b@crass-HP-ZBook-15-G2>
In-Reply-To: <20201203001527.745ea22e@crass-HP-ZBook-15-G2>
References: <20201203061026.3976080-1-development@efficientek.com>
 <20201203001527.745ea22e@crass-HP-ZBook-15-G2>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::144;
 envelope-from=development@efficientek.com; helo=mail-lf1-x144.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 03 Dec 2020 13:48:18 -0000

On Thu, 3 Dec 2020 00:15:27 -0600
Glenn Washburn <development@efficientek.com> wrote:

> Here is a log file showing the build failure.
> 
> https://gitlab.com/grub2-testing/grub/-/jobs/885372725/raw

Accidentally deleted this pipeline. Here's another log with the same
error.

https://gitlab.com/grub2-testing/grub/-/jobs/888562636/raw

> On Thu,  3 Dec 2020 00:10:26 -0600
> Glenn Washburn <development@efficientek.com> wrote:
> 
> > This appears to be a new issue surfaced by switching from gcc 9.3.0
> > to 10.1.0 cross compiling toolchain. When linking these two object
> > files together, there is an error generated: "multiple definition of
> > `ps2_state'". This only appears to be an issue when
> > --target=arm-linux-gnueabi and --with-platform=coreboot. There's no
> > need for these structs to have global as opposed to file scope, so
> > declaring them as static fixes this issue.
> > 
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/term/arm/cros.c  | 2 +-
> >  grub-core/term/arm/pl050.c | 2 +-
> >  2 files changed, 2 insertions(+), 2 deletions(-)
> > 
> > diff --git a/grub-core/term/arm/cros.c b/grub-core/term/arm/cros.c
> > index 1ff9f8ccf..a17e49c32 100644
> > --- a/grub-core/term/arm/cros.c
> > +++ b/grub-core/term/arm/cros.c
> > @@ -30,7 +30,7 @@
> >  #include <grub/fdtbus.h>
> >  #include <grub/arm/cros_ec.h>
> >  
> > -struct grub_ps2_state ps2_state;
> > +static struct grub_ps2_state ps2_state;
> >  
> >  struct grub_cros_ec_keyscan old_scan;
> >  
> > diff --git a/grub-core/term/arm/pl050.c b/grub-core/term/arm/pl050.c
> > index e4cda3056..b082243b0 100644
> > --- a/grub-core/term/arm/pl050.c
> > +++ b/grub-core/term/arm/pl050.c
> > @@ -29,7 +29,7 @@
> >  
> >  static volatile grub_uint32_t *pl050_regs;
> >  
> > -struct grub_ps2_state ps2_state;
> > +static struct grub_ps2_state ps2_state;
> >  
> >  static void
> >  keyboard_controller_wait_until_ready (void)

