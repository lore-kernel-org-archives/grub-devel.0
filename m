Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRNjP-0000oK-OY
	for mharc-grub-devel@gnu.org; Thu, 25 Aug 2022 21:01:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49720)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRNjI-0000nt-Sv
 for grub-devel@gnu.org; Thu, 25 Aug 2022 21:01:54 -0400
Received: from mail-qk1-x72e.google.com ([2607:f8b0:4864:20::72e]:39701)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRNjH-0002Zt-0j
 for grub-devel@gnu.org; Thu, 25 Aug 2022 21:01:48 -0400
Received: by mail-qk1-x72e.google.com with SMTP id c9so114140qkk.6
 for <grub-devel@gnu.org>; Thu, 25 Aug 2022 18:01:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=Dwm48oIGXj0kPq44LLoAGmgvDmjFQj4Pw0paXzDV9X8=;
 b=rSYSu5NZtxwyn5bKhFwypBumDzAmQyEbsv8jGC+wvbf/M5zmhmtchAbVV4G3pNRGC3
 JDZzufLhmT1qBK9pJY5km1n+CNYNnvt/9pK7f0rnOlmPDLHcL4YHWqLiQs+aqn42LeWA
 HcXguH2IcksuYTgsiiRYbjpcZEl28Ev1MhX761hsmXif8RFgP/7fTox3WCITdJwJ84mO
 ZtW8/6xRFxE6jMJLnI5TxxCmL8x2+om/7xo6F67Y7KwT5MmM0D50UuItdBnlxVg6601U
 nQMcSoRT2lyujN4+4HmdMa5p/NlvI9d6JLYjayywkekguDc/mwJ2sn4upMrOX+HCmlh0
 iVZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=Dwm48oIGXj0kPq44LLoAGmgvDmjFQj4Pw0paXzDV9X8=;
 b=i6PKv+6hIj00Z4Hu8YU9cGm9Tv3zSMVH6bYvER1iVKpCD1tWkyY6ix9R+/iLitSIR3
 T1IZ4tKYRd8rVRJ9G+RMRRZYfR74cTRQR0AXBaqdeVMtOfNimgUURhm4MdCQB7145fnQ
 UXKLXkEMYz8/t2HLvu04hACti6A+Q8nCoFISDcPCfkSfGp8h46aMBDeRTV5K+jCwayGh
 PGQ+FTEEffHIjvshdPqlQtC9pAg7kR0sjlOua9iaD0vvbj/G7D1CyF8g6cfaH4b9schY
 n7D2fIULcVyLbbVVCIIi8f+8KnNfNsr2FFnU4uCer3hbZeK/BvMYvAw2VqUU4XTKQgFr
 bLGQ==
X-Gm-Message-State: ACgBeo0nRvq54yd/ZJqukGx42dIGc7qfSnZ3hHc85CAqKYzsGYlam9+1
 n1ty0BJDoqbqeq3k8tFxPheywg==
X-Google-Smtp-Source: AA6agR5Jljfnn2bRi0GyM6RTpgbllauJwdViVK0iZ9aRWnBGW6Bq/o+DE+WCkD0iIJnCqqdJUssG8w==
X-Received: by 2002:a05:620a:44cd:b0:6ae:ed7a:b058 with SMTP id
 y13-20020a05620a44cd00b006aeed7ab058mr4763362qkp.533.1661475705089; 
 Thu, 25 Aug 2022 18:01:45 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 ew8-20020a05622a514800b003435bb7fe9csm316452qtb.78.2022.08.25.18.01.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Aug 2022 18:01:44 -0700 (PDT)
Date: Thu, 25 Aug 2022 20:01:39 -0500
From: Glenn Washburn <development@efficientek.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: Re: [PATCH] term/serial: Add support for PCI serial devices
Message-ID: <20220825200139.43edcee1@crass-HP-ZBook-15-G2>
In-Reply-To: <YwfOi1cik4eD/uFV@worktop.programming.kicks-ass.net>
References: <YwYLQ0YUNq387CzN@worktop.programming.kicks-ass.net>
 <20220824151355.6312d89d@crass-HP-ZBook-15-G2>
 <YwaRovV+dHhXZB1M@worktop.programming.kicks-ass.net>
 <20220824183627.62abec4e@crass-HP-ZBook-15-G2>
 <YwcrbNjMmOXc2Sah@worktop.programming.kicks-ass.net>
 <20220825105129.65b7b9f0@crass-HP-ZBook-15-G2>
 <YwfOi1cik4eD/uFV@worktop.programming.kicks-ass.net>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72e;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72e.google.com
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
X-List-Received-Date: Fri, 26 Aug 2022 01:01:54 -0000

On Thu, 25 Aug 2022 21:33:31 +0200
Peter Zijlstra <peterz@infradead.org> wrote:

> On Thu, Aug 25, 2022 at 10:51:29AM -0500, Glenn Washburn wrote:
> > On Thu, 25 Aug 2022 09:57:32 +0200
> > Peter Zijlstra <peterz@infradead.org> wrote:
> > 
> > > On Wed, Aug 24, 2022 at 06:36:27PM -0500, Glenn Washburn wrote:
> > > > You will need to run the bootstrap script in the root of the repo to
> > > > rebuild the build scripts before running configure and make.
> > > 
> > > FWIW bootstrap scribbles INSTALL
> > 
> > Its been a while since I've looked at this. But I believe that INSTALL
> > is copied to INSTALL.grub. Is INSTALL getting overwritten with a
> > default INSTALL not related to GRUB? I'm unsure of what you're really
> > wanting to convey here. Something actionable?
> 
> When you do ./bootstrap; git diff returns a fairly sizable diff on
> INSTALL, which is a bit weird and tends to sneak into patches (had to
> kill it twice etc..).
> 
> So either add INSTALL to .gitignore, or fix it so that INSTALL doesn't
> get scribbled would be my suggestion.

Strange, I don't see that behavior. Maybe its your autotools version.

Glenn

