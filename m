Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1px5FP-0006Eu-D4
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 08:18:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1px5FO-0006ED-4x
 for grub-devel@gnu.org; Thu, 11 May 2023 08:18:14 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1px5FM-0004iZ-IX
 for grub-devel@gnu.org; Thu, 11 May 2023 08:18:13 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 5A48361AB6
 for <grub-devel@gnu.org>; Thu, 11 May 2023 12:18:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05CDC433EF
 for <grub-devel@gnu.org>; Thu, 11 May 2023 12:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683807490;
 bh=xXAeWMKNKmF0/cOuyI19DpP26JAnYrXSgm0YfNwszwo=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=ofirk7hHXhc606Q8XcaNUgaeWaBq/xuPfLp9wGXGourN3OXLxSb97rHommLBVrSSp
 Nt4DM2KdbccT9jVa9lD85MnKlybtmaFh10kUyO/gJITD1H4C1ufLYPjJEy3jI8hjD5
 MCoaJ0d7FSSZV54Dlt/rCsZ071MwC/sqPJTTl26OjXLKil1lbgWOoh0gRtIWhkUee3
 t0c3sIyICWmA9ygF2KfZTfYckELsI13j+okHwIzmBvNZbbwhm9fzR3c9hTbjunYAcd
 3QHT61qDu4yig84TdelGGbGHaXQnOWxsLoxHCgRJB9wEit12FdlHwk1G4z5D+t7dsU
 vwwqyjI0kIt+Q==
Received: by mail-lf1-f52.google.com with SMTP id
 2adb3069b0e04-4efd6e26585so9698586e87.1
 for <grub-devel@gnu.org>; Thu, 11 May 2023 05:18:10 -0700 (PDT)
X-Gm-Message-State: AC+VfDyGS9dF/qwIU7RCkH4nDbP2MnzQ1n+im8P9U9ghSTzRurYZ4Edm
 uaPXxzwD8708UaqYS1BedCCMc88rxMAu/xogabw=
X-Google-Smtp-Source: ACHHUZ7p7DV1TBtCUBJ2U4Ovk5wi3Dw7fHE/JWsGGqN8Zkvdg78+jvNO5z+SEpBbfJXR9IKHWI6uHs8y7KlAkfNClW0=
X-Received: by 2002:a05:6512:3772:b0:4ed:d2be:37e5 with SMTP id
 z18-20020a056512377200b004edd2be37e5mr2809278lft.7.1683807488767; Thu, 11 May
 2023 05:18:08 -0700 (PDT)
MIME-Version: 1.0
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
In-Reply-To: <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 11 May 2023 14:17:57 +0200
X-Gmail-Original-Message-ID: <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
Message-ID: <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Thu, 11 May 2023 12:18:14 -0000

On Thu, 11 May 2023 at 14:14, John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> On Thu, 2023-05-11 at 14:06 +0200, Ard Biesheuvel wrote:
> > Itanium IA-64 support is obsolete, and implements its own flavor of EFI
> > boot that deviates from other architectures. Given that IA64 is unused
> > and unmaintained, it makes no sense to pretend that the EFI changes we
> > are making are tested or supported on IA64, so let's just get rid of it.
>
> But I just recently tested GRUB from git on IA64 and it worked without
> any problems. We're using GRUB to boot Debian on IA64.
>

IA-64 is a dead platform, and a waste of electricity.

Feel free to keep using it, but please stop demanding that our people
keep wasting their time on it. If you want to support it in Debian,
you can carry it as a downstream patch and shoulder the maintenance
burden.

