Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jixGe-0000Z3-Tc
	for mharc-grub-devel@gnu.org; Wed, 10 Jun 2020 05:43:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51190)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1jixGc-0000Ts-MV
 for grub-devel@gnu.org; Wed, 10 Jun 2020 05:43:30 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:42049)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1jixGb-0001qN-Je
 for grub-devel@gnu.org; Wed, 10 Jun 2020 05:43:30 -0400
Received: from mail-wm1-f72.google.com ([209.85.128.72])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <julian.klode@canonical.com>) id 1jixGY-0006Bo-RQ
 for grub-devel@gnu.org; Wed, 10 Jun 2020 09:43:26 +0000
Received: by mail-wm1-f72.google.com with SMTP id b63so1705156wme.1
 for <grub-devel@gnu.org>; Wed, 10 Jun 2020 02:43:26 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id
 :accept-language:references:mime-version:content-disposition
 :in-reply-to;
 bh=mm0DzubWq2MkRbeRhc52JiR3pUgl2mog3VtRh065uhg=;
 b=NYufaSMPjJe02nrKc1linJsyuHogsVR9gtDY9QSv5Peh1q/AH8POq6p3NnyHwT+Bs5
 zqGnLZRWewRtkUS6qXeSJLx4ad/I81Mj0As169uT51BbGVBp6DRhEjuy10o1eXwWODdv
 i0TcPPNoYaFkjNKJLxGO0AdLbpM3mWG3xE2B3rzMJNzTHavNa6dHjJjj40w+xpwht81V
 ZuAANLsaBQO2zcimz0yVSSvsXh9vg/r+6fCelDtiuLoFuDWB29yldPYSzF76fAU4BJRx
 H6IEv8nJNSLzTHIp0318oQg4v3n1P4kOWHvlyiRIupUwtNKSo6l6RkMF1r9dJwHpV44N
 O9lg==
X-Gm-Message-State: AOAM531faTBlopLt9rkKXt1k+SffqSxOO8IZ29Kc1yjMSOe99ZMs+dY9
 3XIChTYBEWYjLmrWTQcf0kz/jNaFWPUN966zbGDzOy7pGRQY0nvc803Fqy7ZuYTfsYCsaSQ5zVe
 9ZyxfJZ8L77FldQwx3R/gdklGNaJR
X-Received: by 2002:a7b:cf13:: with SMTP id l19mr2248136wmg.76.1591782205961; 
 Wed, 10 Jun 2020 02:43:25 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwn9Lvh1ma16wK2bnXKCgPJC3UWj5BWOJOgKFhw0UBdL6a+peUBiBcgp+F8nqAG9WbMFam6Ug==
X-Received: by 2002:a7b:cf13:: with SMTP id l19mr2248118wmg.76.1591782205694; 
 Wed, 10 Jun 2020 02:43:25 -0700 (PDT)
Received: from jak-t480s (dslb-094-219-250-173.094.219.pools.vodafone-ip.de.
 [94.219.250.173])
 by smtp.gmail.com with ESMTPSA id x186sm6324994wmg.8.2020.06.10.02.43.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Jun 2020 02:43:24 -0700 (PDT)
Date: Wed, 10 Jun 2020 11:43:21 +0200
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Chris Coulson <chris.coulson@canonical.com>
Subject: Re: [PATCH] disk/loopback: Don't verify loopback images
Message-ID: <20200610094321.2zylbn4lufsb4v4l@jak-t480s>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20200601130336.298101-1-chris.coulson@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200601130336.298101-1-chris.coulson@canonical.com>
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=julian.klode@canonical.com; helo=youngberry.canonical.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/10 05:43:27
X-ACL-Warn: Detected OS   = Linux 3.1-3.10
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Wed, 10 Jun 2020 09:43:31 -0000

On Mon, Jun 01, 2020 at 02:03:37PM +0100, Chris Coulson wrote:
> When a file is verified, the entire contents of the verified file are
> loaded in to memory and retained until the file handle is closed. A
> consequence of this is that opening a loopback image can incur a
> significant memory cost.
> 
> As loopback devices are just another disk implementation, don't treat
> loopback images any differently to physical disk images, and skip
> verification of them. Files opened from the filesystem within a loopback
> image will still be passed to verifier modules where required.

I looked at this patch before and while I don't have a lot of experience
with grub code, I think this is the smallest solution to our issue at
least, given that it seems unlikely anyone actually needs to verify
loopback devices.

Maybe this really needs to build two modules though, one verified-loopback
and one loopback, and then people can build monolithic binaries depending
on what behavor they need.

I think I'll go ahead merging this downstream into our Ubuntu patchset,
so we can move on while we hash out cool plans that allow people to do
both verified and unverified loopbacking?

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

