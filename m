Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qBxfQ-000222-66
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2023 09:14:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qBxfK-0001q3-T2
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:14:31 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qBxfI-0001Me-Nr
 for grub-devel@gnu.org; Wed, 21 Jun 2023 09:14:30 -0400
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id A6B813F1EE
 for <grub-devel@gnu.org>; Wed, 21 Jun 2023 13:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1687353262;
 bh=JDu1qDpTBXrl1gUtpm1r23WUTxygQ83U83FyQNNk5D4=;
 h=From:To:Subject:Date:Message-Id:MIME-Version;
 b=cENCAgfD4fJG680lVOJiylIX9dwev/2p+0YDYTuIWo1PaEFpfLj0R2xtv1M7xf5YB
 19q02upLzZxgCy9452bm9Lgc2TEYH4RL8gZXfJrdd5kz4d+mobp/xlOl2WF5xrSni1
 QELXHfSxSXKMeIMmyjCAqlHNoSRWZYk06d0uWnb+9JTlO09aaI++2EROL2BiJcstRY
 v2E9zOXm/EDkaTQoQ2l/3M19qcG+hT9vZXqA+B28kEFX/bx7ARfqWuosA5/gyKb6PG
 eVW+FZXZ/tyhmKREc+7E/8085yZasHaSzNIuI5lfzKAREBm81ItnAiVr+bKNPlQTme
 YRu2ZyeTuaktw==
Received: by mail-lf1-f69.google.com with SMTP id
 2adb3069b0e04-4f957270b92so845229e87.1
 for <grub-devel@gnu.org>; Wed, 21 Jun 2023 06:14:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1687353261; x=1689945261;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=JDu1qDpTBXrl1gUtpm1r23WUTxygQ83U83FyQNNk5D4=;
 b=C9Wd1kTEtSjUCqU4b6bif9BuP/k3BHSTC3St71r38GmguC5tvEsKVdBfsXNxBQ28U6
 jTaYqkrtwnfsXsSZRuH9HrFAZJ4nEaWjzPb+NwdZDIOInblezWwVhrubYVVAi4GHfBKm
 YrRSHHePu1ae+3vBvoE0M1ssaK6qFPb92Jj3+P4DpU2pSLY0azXkFcO/KIOdJU76Kj2x
 toR9etjCNFw8JzzT2CzsYspVBYRveQzZF3Advlzxr4K6JgxJ3IVWdFyFql+uo9YkxNFA
 KETdtL4Jf0Hem99rH4Dqd1ZUcYv/fUJE9c78qsM+Z987kiq6XhFJk/wRZxHnuTl9fdYi
 ftkg==
X-Gm-Message-State: AC+VfDwSWYJcYGXeLFF6on5lOTS5VxgJeYhsujvaixmkHLQzHpaWUeW5
 gN1Cif7DTqhhFavT7VaOMe/tvkf0gUym/vbhxc/1sYkesNJFZu9NJRw2veFAE7luLI9LgTMV7wB
 bJa3WR2447IZe/0KYyL2Wnz7nTH4uou0Uv//q
X-Received: by 2002:a19:ca16:0:b0:4f8:5ab0:68c4 with SMTP id
 a22-20020a19ca16000000b004f85ab068c4mr6987988lfg.59.1687353261732; 
 Wed, 21 Jun 2023 06:14:21 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ4Gy76wUexok/3mU15JSkL8isgc69sHe2OvptCHEmU2DasKUP8Kpijo9fwIL+esJpYc6K9+Kg==
X-Received: by 2002:a19:ca16:0:b0:4f8:5ab0:68c4 with SMTP id
 a22-20020a19ca16000000b004f85ab068c4mr6987976lfg.59.1687353261279; 
 Wed, 21 Jun 2023 06:14:21 -0700 (PDT)
Received: from jak-t14-g3.. ([2a02:908:2812:7d20::e336])
 by smtp.gmail.com with ESMTPSA id
 c16-20020a7bc010000000b003f7f60203ffsm16128291wmb.25.2023.06.21.06.14.20
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 21 Jun 2023 06:14:20 -0700 (PDT)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Subject: [PATCH v2 0/2] grub-emu: Add SDL2 support
Date: Wed, 21 Jun 2023 15:14:13 +0200
Message-Id: <20230621131414.2952851-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.40.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 21 Jun 2023 13:14:31 -0000

This is version 2 of the patch series, addressing the
review from v1a.

It's split in two batches to first change the sdl code
to match the coding style and then introduce the sdl2
support in the correct style, to avoid having unrelated
style changes in the latter patch making it harder to read.

I have not addressed the SDL2_LIBS vs LIBSDL2 controversy
in the code:

On Wed, Jun 21, 2023 at 02:24:56PM +0200, Daniel Kiper wrote:
> On Fri, Jun 16, 2023 at 01:52:27PM +0200, Julian Andres Klode wrote:
> > diff --git a/grub-core/Makefile.core.def
> > b/grub-core/Makefile.core.def
> > index e458aa665..d2cf29584 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -418,7 +418,7 @@ program = {
> >
> >    ldadd = 'kernel.exec$(EXEEXT)';
> >    ldadd = '$(MODULE_FILES)';
> > -  ldadd = 'lib/gnulib/libgnu.a $(LIBINTL) $(LIBUTIL) $(LIBSDL)
> > $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER) $(LIBZFS) $(LIBNVPAIR)
> > $(LIBGEOM)';
> > +  ldadd = 'lib/gnulib/libgnu.a $(LIBINTL) $(LIBUTIL) $(LIBSDL)
> > $(SDL2_LIBS) $(LIBUSB) $(LIBPCIACCESS) $(LIBDEVMAPPER) $(LIBZFS)
> > $(LIBNVPAIR) $(LIBGEOM)';
> 
> s/SDL2_LIBS/LIBSDL2/? If possible stick to the naming convention here.

The libs expand from pkg-config call, compare FUSE_LIBS, there's also
SDL2_CPPFLAGS and so on or something. I don't think adding a 2nd
variable with the same content adds value.




