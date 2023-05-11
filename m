Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1px7IJ-0002t6-Rk
	for mharc-grub-devel@gnu.org; Thu, 11 May 2023 10:29:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1px7II-0002sy-JS
 for grub-devel@gnu.org; Thu, 11 May 2023 10:29:22 -0400
Received: from dfw.source.kernel.org ([2604:1380:4641:c500::1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1px7IG-0000Nv-Ng
 for grub-devel@gnu.org; Thu, 11 May 2023 10:29:22 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 2FE636192A
 for <grub-devel@gnu.org>; Thu, 11 May 2023 14:29:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E8FC433D2
 for <grub-devel@gnu.org>; Thu, 11 May 2023 14:29:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683815358;
 bh=9y4L7X29tZHznLTCD64ejjxKy5rA7ruiBtKYtBhKCHg=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=o6n51l03Eqyv2zS2/DrvY0vP4dIB43V3SK9WauC7vbR3tv08pp8GFUzWZcIZkcgAN
 ADyV9K7khuQ8hv3b+wc4AsCfuVUuALoHx5xYSszh9nh5ryxBGBKBKmPHdbwMwIzX2h
 VsCXNasEdhmhnUccJst1d8aWKk/DyiRUru/3i7e7NAOxQC5GexPLfpG+PSjF0biGBt
 BE61zyd4P2+j6+6tybp+H9Xsr3XLTsmGzA0uURtniiehlgmPcLFW8wMYa0kJk4Gv0q
 +I2Q05IV1gygNKwmOqrMSYAL5Ak02t9ey/XsVg032MC53wf7ItRS3bymOal5JU3NkL
 QWSJxXExKG6Pg==
Received: by mail-lf1-f53.google.com with SMTP id
 2adb3069b0e04-4f004cc54f4so9856860e87.3
 for <grub-devel@gnu.org>; Thu, 11 May 2023 07:29:18 -0700 (PDT)
X-Gm-Message-State: AC+VfDxd2ImHovF7U3EWj0a4Ny9Vqih+Wj0pQSWllNSLaadE5j0UyooK
 59ZIJnHmpqY63HjJmnKekzhFFElg3LOD98JBrhg=
X-Google-Smtp-Source: ACHHUZ6Yq/K9SAdB5zD1nhmEaEEICmNrpfJV7SUeoJjsz//xebbDDYDNpSSBO6odbWjPqEfvcGV846TzxhR2aW+G7EY=
X-Received: by 2002:ac2:4c08:0:b0:4ee:8ff3:c981 with SMTP id
 t8-20020ac24c08000000b004ee8ff3c981mr2952569lfq.10.1683815356550; Thu, 11 May
 2023 07:29:16 -0700 (PDT)
MIME-Version: 1.0
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
 <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
In-Reply-To: <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 11 May 2023 16:29:05 +0200
X-Gmail-Original-Message-ID: <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
Message-ID: <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: dkiper@net-space.pl, The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2604:1380:4641:c500::1;
 envelope-from=ardb@kernel.org; helo=dfw.source.kernel.org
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
X-List-Received-Date: Thu, 11 May 2023 14:29:22 -0000

On Thu, 11 May 2023 at 15:34, John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> On Thu, 2023-05-11 at 14:17 +0200, Ard Biesheuvel wrote:
> > On Thu, 11 May 2023 at 14:14, John Paul Adrian Glaubitz
> > <glaubitz@physik.fu-berlin.de> wrote:
> > >
> > > On Thu, 2023-05-11 at 14:06 +0200, Ard Biesheuvel wrote:
> > > > Itanium IA-64 support is obsolete, and implements its own flavor of EFI
> > > > boot that deviates from other architectures. Given that IA64 is unused
> > > > and unmaintained, it makes no sense to pretend that the EFI changes we
> > > > are making are tested or supported on IA64, so let's just get rid of it.
> > >
> > > But I just recently tested GRUB from git on IA64 and it worked without
> > > any problems. We're using GRUB to boot Debian on IA64.
> > >
> >
> > IA-64 is a dead platform, and a waste of electricity.
>
> I was just making a statement regarding the testability of the code. That's all.
>

Fair enough. That is good to know actually - that way, we have a known
working state right before we remove it.

> > Feel free to keep using it, but please stop demanding that our people
> > keep wasting their time on it. If you want to support it in Debian,
> > you can carry it as a downstream patch and shoulder the maintenance
> > burden.
>
> Who is "our people"? Do you think that you are part of the community and
> I am not? I don't think this kind of hostility is justified. Neither you
> nor I own this project.
>

Apologies - I had meant to type 'other people' not 'our people'. I
rarely contribute to GRUB myself, so I wouldn't consider myself more a
part of this community than anyone else.

But my point remains: I have inferred from your response (and your
involvement in similar discussions around the Linux kernel) that you
would prefer Itanium support to be retained, right?

So could you explain who you think should carry the maintenance
burden? IA64 will be the only EFI architecture in GRUB that does not
boot via an EFI stub in Linux, and this deviation means that retaining
support for it is going to take actual developer and maintainer
bandwidth. GRUB gets very little of that as it is, which means that
keeping IA64 support alive comes at the cost of worse support for
other architectures and platforms. (The series that this patch is part
of breaks the ia64 build, and i i struggle to see why i should care
about that)

Very few of those people have access to such systems to begin with
(probably none), and the companies that manufactured them stopped
supporting them in the open source years ago, so testing these changes
is not straight-forward, making it unreasonable to demand this from
contributors. Also, it is unclear to me why the needs of the few
people that do still run such a system are not served by a build based
on today's GRUB tree, and why ia64 support needs to be retained going
forward.

I'll leave it to the maintainers whether to merge this patch or not,
but if this needs to keep working on ia64 as well, someone else will
have to step up.

-- 
Ard.

