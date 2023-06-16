Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qA83H-0008Kz-F6
	for mharc-grub-devel@gnu.org; Fri, 16 Jun 2023 07:55:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qA83E-0008IT-Qx
 for grub-devel@gnu.org; Fri, 16 Jun 2023 07:55:37 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1qA83B-0006Ad-B4
 for grub-devel@gnu.org; Fri, 16 Jun 2023 07:55:35 -0400
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 26FEC3F10B
 for <grub-devel@gnu.org>; Fri, 16 Jun 2023 11:55:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1686916531;
 bh=9f2aUKdnmHjuRSIoi8OBV/QZdo/Dl472tHwjOshLmqo=;
 h=Date:From:To:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=GZ5b0YYGyK34Vf4bh9Wk2WeLDw2kWk1RIUzQeMgXNPKC4tW/PoBEUwAYEFGVfrnny
 bm+RBFSMhsnSuTj/WEJWrBvrWZXT97Q/Jjwny/CQA6grV34QVatEAzugU7fHn47WLZ
 e7ZQ1yS+WU9Y5E9pkI/pWQvAb3Ueuvi106Qpwvc6Jj69fHHsPIKihJtCr3DDUTW7us
 Mw+wMb0w6M3AtYt+JS/b+ajMPNXDo2Cu59T7GHqPiV+Jw1HJMJhYq55ksdrgDpvRjY
 y66vwFG+m8ysEq7EXkx0f9jFjtMH4RUcIRZgO5XQlINXH/xu1LH/8gsVh8mSUPA6ZU
 XNNa2E3rYQIcQ==
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-9715654aba1so84838566b.0
 for <grub-devel@gnu.org>; Fri, 16 Jun 2023 04:55:31 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1686916530; x=1689508530;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=9f2aUKdnmHjuRSIoi8OBV/QZdo/Dl472tHwjOshLmqo=;
 b=CkOTNRMldOhXiqHibKY3jdCmRXIXmsbS6MZQacD8poTYb6dAblEQ5e+czTqsuvFN8Z
 LkoufJgZIt0PqAVgdoQ5TW30iUTbIj43a+bTTUWaS788xqNA31o08NVqBG1b5SYxfoeY
 PzB5oT1rd34ypkh8Rid1Fgbev6tKklsJ5syGMMXSHNC/lwCZ9jy3R+2QW3xMrTYJZPa/
 uKIKNISIE9zdyDXzXLf4ja/hnmnB4HwUwkpXNrjPEkp0dIJfkO3eEwhFxnJrMDo/c7bW
 7DvGF04TZ0AAtgi2BNRrEKCnmQ7K7hHwITIkb3jIHT+YtJ8tBkKj+eWb0B4nj2a1b6jr
 OrNg==
X-Gm-Message-State: AC+VfDyNWUxEtkfoe8Pz9Rnjr0JGJgoySvvv4qpU/ubqjnJGcHXJ8VEQ
 5Z6zQzjrwyKnYWn5oPyu7o/GHCnQ8nZ9WxpimWlc/0niKmv25yCJbRMSPCe/lwhItQk9r0HQly+
 OWlpWba8kJmY4Ca8LIRoFhsmnW82NaizAijeV
X-Received: by 2002:a17:907:7f13:b0:982:909c:3616 with SMTP id
 qf19-20020a1709077f1300b00982909c3616mr1245311ejc.22.1686916530576; 
 Fri, 16 Jun 2023 04:55:30 -0700 (PDT)
X-Google-Smtp-Source: ACHHUZ6hsyJdsu0wni0WoieEPgIVhHJ9m4QH91fLiWXcoHYLG5NOCHqLGEOSKCTG06lnIyx9OqksIQ==
X-Received: by 2002:a17:907:7f13:b0:982:909c:3616 with SMTP id
 qf19-20020a1709077f1300b00982909c3616mr1245301ejc.22.1686916530165; 
 Fri, 16 Jun 2023 04:55:30 -0700 (PDT)
Received: from jak-t14-g3 ([2a02:908:2812:7d20::e336])
 by smtp.gmail.com with ESMTPSA id
 u16-20020a1709064ad000b009828e26e519sm2663654ejt.122.2023.06.16.04.55.29
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 16 Jun 2023 04:55:29 -0700 (PDT)
Date: Fri, 16 Jun 2023 13:55:28 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH v1a] grub-emu: Add SDL2 support
Message-ID: <20230616115528.u774z7fyoobouyda@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20230616111447.1159119-1-julian.klode@canonical.com>
 <20230616115224.1358204-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230616115224.1358204-1-julian.klode@canonical.com>
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 16 Jun 2023 11:55:38 -0000

On Fri, Jun 16, 2023 at 01:52:27PM +0200, Julian Andres Klode wrote:
> So all we did with the surface in SDL1 was split into window,
> surface, renderer, and texture. Instead of drawing into the
> surface and then flipping, you build your pixels, then update
> a texture, and then copy the texture to the renderer.
> 
> Here we use an empty RGB surface to hold our Pixels, which enables
> us to keep most of the code the same. The SDL1 code has been adjusted
> to refer to `surface` instead of `window` when trying to access the
> properties of the surface.
> 
> This approaches the configuration by adding a new  --enable-grub-emu-sdl2
> argument. If set to yes, or auto detected, it disables SDL1 support
> automatically.
> 
> This duplicates the `sdl` module block in Makefile.core.def which may
> be something to be aware of, but we also don't want to build separate
> module.

So now we have both approaches for configure.ac, I'm really not sure
what to prefer and leave it up to reviews.

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

