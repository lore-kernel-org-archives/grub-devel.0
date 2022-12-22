Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8LPz-00029J-A2
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2022 08:15:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1p8LPx-000297-Gh
 for grub-devel@gnu.org; Thu, 22 Dec 2022 08:15:25 -0500
Received: from ams.source.kernel.org ([145.40.68.75])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1p8LPv-0000aW-DF
 for grub-devel@gnu.org; Thu, 22 Dec 2022 08:15:24 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id C7E82B81AF7
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 13:15:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87FE5C433EF
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 13:15:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1671714912;
 bh=O899j98TlZxayzj/flITS99UPE/tuaFxV1i0f6IqpYA=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=S56a472ZpTkSK8K2Xjhx3bCUFQS/xKF1pFH2J7Pkk3xBgwgskiAnGKL9WPoN4Z+Cf
 4Bc9K//3noqMeOfr6zdg3MkpySxxsDVhA2TADELd8JbxZNzw1Ud2TNGn2KNbMs7hNX
 ZCT+W0gjHXe5MyVrAGAA0+L7/xbBBV3Fp2V9bsSV/eXYIov7w2DQ+0S1NzaXA2xWSY
 wOAC/ykzBhWaS94A8Z8JpijCzk8nqWVfVlHcUjYxGnNF24ZonJ3POUQNUWsscMorIh
 BJbdNcTJWRUQkRcLIlbalvGVIjFtlLvvpGmYM6UswC9+zo/H9y6BnNJRYZeemeVxOh
 V/o5UmPq7e3AQ==
Received: by mail-lj1-f169.google.com with SMTP id n1so1864854ljg.3
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 05:15:12 -0800 (PST)
X-Gm-Message-State: AFqh2koDGmB/v9Te5PNt/c5Xc9QPfNtHC7vf+3r2QYl017uYDfFyajy2
 Mb36sfmIXJLAdg/OwoxjGopeOAGjyGWseJyCBYA=
X-Google-Smtp-Source: AMrXdXtygXI/ZnUJMBo6JGCuU/6GmKqo8qPxJ5P7IfABTQkT02lR+eX0l2F+9AdOSHFJPM9ysD2VYyyJgoxD9QFuNrE=
X-Received: by 2002:a2e:7218:0:b0:277:7eef:1d97 with SMTP id
 n24-20020a2e7218000000b002777eef1d97mr453953ljc.516.1671714910561; Thu, 22
 Dec 2022 05:15:10 -0800 (PST)
MIME-Version: 1.0
References: <20221214132149.2tbx3qla75g7yhns@jak-t14-g3>
 <20221214151118.pwccfqw7qk2ngc3f@tomti.i.net-space.pl>
 <20221215142852.lkfumhmn4h3rvher@jak-t14-g3>
 <CAMj1kXHi7sf+du-SVpHxefWTDB_-iqGSF=PRbDURe1ciFsSLkQ@mail.gmail.com>
 <jlgedszs06c.fsf@redhat.com>
In-Reply-To: <jlgedszs06c.fsf@redhat.com>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 22 Dec 2022 14:14:59 +0100
X-Gmail-Original-Message-ID: <CAMj1kXFL+LYVmsD2=iV8ZzvbF-H5UKxOBk8x-cvwaQdQerhHuA@mail.gmail.com>
Message-ID: <CAMj1kXFL+LYVmsD2=iV8ZzvbF-H5UKxOBk8x-cvwaQdQerhHuA@mail.gmail.com>
Subject: Re: Handling large allocations (bypassing mm?)
To: Robbie Harwood <rharwood@redhat.com>
Cc: Julian Andres Klode <julian.klode@canonical.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org, 
 Jeremy Szu <jeremy.szu@canonical.com>, arei@altlinux.org, 
 heinrich.schuchardt@canonical.com, ilias.apalodimas@linaro.org, 
 quic_llindhol@quicinc.com, tobias.powalowski@googlemail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=145.40.68.75; envelope-from=ardb@kernel.org;
 helo=ams.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 22 Dec 2022 13:15:25 -0000

On Fri, 16 Dec 2022 at 18:55, Robbie Harwood <rharwood@redhat.com> wrote:
>
> Ard Biesheuvel <ardb@kernel.org> writes:
>
> > As for supporing kernels from 2012: I don't see why upstream GRUB
> > should care about that. If your distro fork supports those today, you
> > will simply need to carry those patches out of tree a bit longer.
>
> No, it's not a question of distros supporting themselves like this.  For
> better or worse, people expect to be able to install many OSs on their
> drive and have any grub be able to boot any of them.
>
> One such use case I've seen is hardware testing: someone will install
> all the operating systems they care about on a drive, then plug it in to
> the machine with the hardware and try all of them in sequence.  And of
> course there're always hobbyists who just think it's fun to do things
> like that - they file bugs too :)
>
> In any case, it's not a little bit of time we're talking about here -
> even though RHEL 6 is only guaranteed into 2024 right now, RHEL 8 is
> slated to be here until at least 2031.  (Source:
> https://access.redhat.com/support/policy/updates/errata/ )
>

Fair enough.

So are you saying that all downstream GRUBs are mutually compatible,
and can boot other distro kernel images, and it is simply mainline
GRUB that needs to be modified to incorporate those existing
out-of-tree changes?

My stake in this is mainly from the opposite side, i.e., avoiding
pointless per-arch deviations when doing EFI boot from any bootloader.
Upstreaming the EFI handover protocol and other x86 quirks into GRUB
while we already have all the pieces we need to make EFI boot almost
entirely arch-agnostic seems like a mistake to me. And given that the
x86 EFI handover protocol is not in mainline GRUB at the moment, I
wonder how this all fits with your (plural) assertion that older
kernels must be supported by mainline GRUB, as it doesn't support any
of those today.

