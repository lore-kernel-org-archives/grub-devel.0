Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qM9Ff-0006JG-9U
	for mharc-grub-devel@gnu.org; Wed, 19 Jul 2023 11:38:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qM9Fd-0006J0-TV
 for grub-devel@gnu.org; Wed, 19 Jul 2023 11:38:05 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qM9Fb-0008St-Kt
 for grub-devel@gnu.org; Wed, 19 Jul 2023 11:38:05 -0400
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 26DAF3F460
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 15:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1689781081;
 bh=JxjvJ/OyNNSRbLiGcLMeJixb/cOTO7Z6pRcHUlKJGHo=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=KzzlOZujPM3x5BtsfH99J93MMXfL1W5aOMpARJXuJp06ou/dY7M59kGgffs0aaZGW
 3llAtCkgtPbzOsjsxcHmgrhozQyEMqoysv6elIlasY1GxQlAJkrK7pMgQdLsiCINMV
 OIfDgOpvkXOi7PtbezuXk4Ltel50O/0Jby4OEhu3+2A0IMBIQpYqr1w3Ra9OghG/aY
 GjWlqyUgZfLxH7JxcpsmYaBd0rBUXnJGxWLNIK5RxLIqV/YFVDgKjLY3gsfgDblCDI
 EBgpBm49udtiC5yY9h0XeBRF3ctRm65XW0BAakDpeUL4x6impV4izOyho4R4Ms2eaM
 svQke4pbCqAig==
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-314134f403fso3863655f8f.2
 for <grub-devel@gnu.org>; Wed, 19 Jul 2023 08:38:01 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689781079; x=1690385879;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=JxjvJ/OyNNSRbLiGcLMeJixb/cOTO7Z6pRcHUlKJGHo=;
 b=aBxRJp8Fa+dfAR3He/j1WO74XBQbQnwUoG+8Kcp+gFL0e3LEvA10jm/6oyUWFtvMP4
 Bjcng3PCbSEBJXUEBY6v+MzZSf1jed3tSoqHLn3dbIRto627EU/ha91DTD31WSiFD1ju
 7PqokVlo8xq4IHYP2G48c3JUtbrR3yFmSTV5z+ZdidTejyz0TGFrC31QPHd2jmwc6dpf
 y9AUT3AvczNV/K5GQNcRCDTrLcVz57mqdk/Oe9z68UXCEj+QioHcxcTxOxQjJEM7h8Er
 F5TnofaauKxgdFxrS5pnSBhD9ttPAX3LIRd3OqFKYzSQox4Rpo2986bh/ETMk75s4/3I
 +s9g==
X-Gm-Message-State: ABy/qLZ3ZGxvpYt5dPDH14U5+X3NqdNOs1TAgeZ6YO75aDL4a+rmJEql
 EpG/NC+3BwhxIu96utatjiWfs++Ntn4IyJEZtHBBbavUPzynFfET07jQ5Eu1rvj0+gzfFyn0Jl4
 QOhucCiouEfXbKjhDUnbXvvwl9x8JM8ykZx6K
X-Received: by 2002:a5d:4b91:0:b0:313:f347:eea0 with SMTP id
 b17-20020a5d4b91000000b00313f347eea0mr171607wrt.60.1689781078964; 
 Wed, 19 Jul 2023 08:37:58 -0700 (PDT)
X-Google-Smtp-Source: APBJJlE1tcHxpInGYSPP8CdJ6XUUigUlUL0bQIdCx8GCwUvXKGdT6UXjMMpo2vG97kDLLYl1NRjslQ==
X-Received: by 2002:a5d:4b91:0:b0:313:f347:eea0 with SMTP id
 b17-20020a5d4b91000000b00313f347eea0mr171591wrt.60.1689781078665; 
 Wed, 19 Jul 2023 08:37:58 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::34d9])
 by smtp.gmail.com with ESMTPSA id
 i3-20020adfe483000000b00313f61889ecsm5622340wrm.66.2023.07.19.08.37.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 19 Jul 2023 08:37:58 -0700 (PDT)
Date: Wed, 19 Jul 2023 17:37:55 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Glenn Washburn <development@efficientek.com>
Subject: Re: [PATCH v2 1/2] tests: Test aborts due to missing requirements
 should be marked as error instead of skipped
Message-ID: <20230719153755.ax32jk2l3shkmewl@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <cover.1634244868.git.development@efficientek.com>
 <6234f860a6579d4e3b415e10dbf2bb9911d1c9e9.1634244868.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6234f860a6579d4e3b415e10dbf2bb9911d1c9e9.1634244868.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 19 Jul 2023 15:38:06 -0000

On Thu, Oct 14, 2021 at 03:58:07PM -0500, Glenn Washburn wrote:
> Many tests abort due to not being root or missing tools, for instance mkfs
> commands for file system tests. The tests are exited with code 77, which
> means they were skipped. A skipped test is a test that should not be run,
> eg. a test specific to ARM64 should not be run on an x86 build. These aborts
> are actually a hard error, code 99. That means that the test could not be
> completed, but not because what was supposed to be tested failed, eg. in
> these cases where a missing tool prevents the running of a test.

This change is inappropriate. We can't just fail the build in distro
packaging just because our builders don't run as root.

Similarly dependencies - it's our choice which dependencies we install,
if we don't care about stuff, it should just skip it.

Every distro will have to revert this change presumably so they can
build grub.

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

