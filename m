Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p5pER-0003mB-Ma
	for mharc-grub-devel@gnu.org; Thu, 15 Dec 2022 09:29:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1p5pEL-0003lf-Vz
 for grub-devel@gnu.org; Thu, 15 Dec 2022 09:29:02 -0500
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <julian.klode@canonical.com>)
 id 1p5pEJ-0000Zz-SE
 for grub-devel@gnu.org; Thu, 15 Dec 2022 09:29:01 -0500
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id C68BF41549
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 14:28:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1671114535;
 bh=1fxR5d4H5gSF9ffB64x3uYHldm4f8FZdnz5DZiAPoWc=;
 h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
 Content-Type:In-Reply-To;
 b=c2CHcvZekJq9gQxavqgI00oQrQkC9axy53OGmw9yXliuGPOe8p9J6KlO8tVfxVlS6
 WielVhWNHT/8GlBwnlIhYYIGJo8K/f/2eD/yJyPTYkS6zZjTUdpiYFxu8RGkEBtB5u
 X5h1zQ7aScmCcf+Oy+Zodc35SPpdg5pET8z59BEu6Z7h4FIhZoiFkCfPC+TUVUR4qU
 wiRIVV1esQQfGjT8J7n7xg4EoA2v7hETZoqnfcEWCsS6hRfF0M6WphdguZJHKIqX7p
 2rCfjaSLKoY05pQDILxIsEomYH2gq6p/ANj/uQd54up5tRkTlCKSCpe2PK8Q7CDFbn
 yZYwicpsc+qIQ==
Received: by mail-wm1-f69.google.com with SMTP id
 c126-20020a1c3584000000b003cfffcf7c1aso1212122wma.0
 for <grub-devel@gnu.org>; Thu, 15 Dec 2022 06:28:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=in-reply-to:content-disposition:mime-version:references
 :accept-language:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=1fxR5d4H5gSF9ffB64x3uYHldm4f8FZdnz5DZiAPoWc=;
 b=VuZ72K2B5Rr8M8FsEcbGhJsYYgW2KlLsX0kRtZzPywrlSWUI6mggaxCtkoDNIg0ImQ
 MyTwDBhv1iNhtOwdHAw5lg92uAKoCUDH4RcsIxbx17NjCJ8Z76ec4xkpCMsjG+OsRD4D
 Ox8G7eYlMpHvcUsijJW8C8y+DElfzoz5x8mOr6R+RgNtHAUq2OYpFrT7AkVgVx0fqo6m
 7ia9PqEaLXGdIrqaZ0ldHEKYfhyRyxexYL4xrZU7W7sEdp3IwPSNPo2V+87+buI37Hsl
 AFTSVSwIsTTy6xqotDZYC4OHp2eUmomjeWmhEA1oLGX8Vg3KRPejBOMvtFRbCdd0U/rp
 0ENQ==
X-Gm-Message-State: ANoB5pnUDSNktDq7bw4ZP5k6jG+kdl79me9vx5AYad48HTAlAKwxYLE+
 rXsdRybY4GkdECpWgM7bQdOVWcTWwzi0geFiLCxgAbzC+/7CRxaUlcTOk8qlqwX7TbeBsG3unVh
 wICPSkvFYZGkyyE75C7+uIMFPXTGi
X-Received: by 2002:a05:600c:6002:b0:3cf:8260:6364 with SMTP id
 az2-20020a05600c600200b003cf82606364mr23007517wmb.37.1671114535482; 
 Thu, 15 Dec 2022 06:28:55 -0800 (PST)
X-Google-Smtp-Source: AA0mqf5qywJcCsnK2If+FRVzOGGjnX0mJiqYg/yY8EErvynNuWfwh5VgE+QV1Zh2wHV8QDRERbUc4Q==
X-Received: by 2002:a05:600c:6002:b0:3cf:8260:6364 with SMTP id
 az2-20020a05600c600200b003cf82606364mr23007500wmb.37.1671114535263; 
 Thu, 15 Dec 2022 06:28:55 -0800 (PST)
Received: from jak-t14-g3 ([2a02:908:2812:7d20:4efb:9002:e064:ee82])
 by smtp.gmail.com with ESMTPSA id
 m22-20020a05600c3b1600b003cfd4cf0761sm7614663wms.1.2022.12.15.06.28.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 15 Dec 2022 06:28:54 -0800 (PST)
Date: Thu, 15 Dec 2022 15:28:52 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Jeremy Szu <jeremy.szu@canonical.com>,
 ardb@kernel.org, arei@altlinux.org,
 heinrich.schuchardt@canonical.com, ilias.apalodimas@linaro.org,
 quic_llindhol@quicinc.com, tobias.powalowski@googlemail.com
Subject: Re: Handling large allocations (bypassing mm?)
Message-ID: <20221215142852.lkfumhmn4h3rvher@jak-t14-g3>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20221214132149.2tbx3qla75g7yhns@jak-t14-g3>
 <20221214151118.pwccfqw7qk2ngc3f@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221214151118.pwccfqw7qk2ngc3f@tomti.i.net-space.pl>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=julian.klode@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 15 Dec 2022 14:29:02 -0000

On Wed, Dec 14, 2022 at 04:11:18PM +0100, Daniel Kiper wrote:
> Adding a few folks who may be interested in this discussion too...
> 
> On Wed, Dec 14, 2022 at 02:21:49PM +0100, Julian Andres Klode wrote:
> > Hi,
> >
> > so I want to bring this discussion here that I had mostly with myself
> > in the past days on IRC.
> >
> > As some of you know, we had a couple issues with large initrds in
> > Ubuntu, Jeremy posted a patch series earlier about mmunlimited.
> 
> I skimmed through it but at first sight I do not like it. I will comment
> the patches more extensively in the following days.
> 
> > I wanted to propose a more fine-grained approach, as well as a
> > more generic approach to handling large allocations.
> >
> > The first issue one experiences when opening large initrds is
> > that grub_file_open() calls grub_verifier_open() which simply
> > grub_malloc()s a buffer for the size of the file.
> >
> > Later, for initrd, we have to allocate it a second time, in
> > the upstream tree that happens via relocator, in the rhboot
> > tree it allocates directly from EFI.
> >
> > Now my basic proposal is quite simple: We make grub_malloc()
> > and that relocator allocation code bypass the grub memory
> > management altogether and just do raw EFI page allocations
> > (provide two function pointers grub_mm_allocate_pages and
> > grub_mm_free_pages, and just call them if allocation size
> > is large[1]). e.g. at the start of grub_malloc:
> 
> In general I think we should stop using legacy Linux loader on UEFI
> platforms and migrate to LoadFile2 protocol. Relevant patches for ARM64
> are in master now. We are waiting for patches from Atish which will
> merge ARM64 implementation into RISC-V (you can find earlier version
> of the patch set here [1]). Then it could be extended into other
> architectures including AMD64. Of course this will not solve problem
> with extra allocation in verifiers. However, at least we should not
> have problems with large initrds and we will not deal with relocator
> on EFI platforms.
> 
> WRT verifiers extra allocation, as you said, this is a problem but it can
> be solved later. Now at least we should be sure it is possible to load
> big initrds with LoadFile2 protocol and there are no obstacles in the
> GRUB code for this thing.

To my knowledge, that is incorrect and LoadFile2 suppoort does nothing
to address the issue of large initrds:

- LoadFile2 support for the kernel has only been added very recently
  (2020) and people need to support 10 year old kernels (2012).

  How large initrds do they need? I don't know. Do I want them
  stranded? Not necessarily.

- We do not need to read the initrd and keep it in memory ahead of
  time presumably but at the moment we reuse the allocation paths
  and just copy them over afaik.

I do not know how LoadFile2 is implemented on the kernel side, but
it may reinforce the very issue because any allocations on the grub
side can't be reused, and grub may be unable to reuse the initrd
allocation by the verifier for the loader by relocator, so you
end up needing to allocate 3*initrd (2 in grub, and 1 in the
kernel).

By directly allocating pages for the verifier and releasing
them after it's done we can effectively go down to a memory
usage of 2*initrd size, and *both* can be allocated > 4GB,
so they can be large.

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

