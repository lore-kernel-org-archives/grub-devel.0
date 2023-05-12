Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pxQSE-0000Rw-1g
	for mharc-grub-devel@gnu.org; Fri, 12 May 2023 06:56:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pxQSD-0000Ri-9r
 for grub-devel@gnu.org; Fri, 12 May 2023 06:56:53 -0400
Received: from dfw.source.kernel.org ([139.178.84.217])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1pxQSB-000543-MH
 for grub-devel@gnu.org; Fri, 12 May 2023 06:56:53 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id 0BBCB65559
 for <grub-devel@gnu.org>; Fri, 12 May 2023 10:56:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67021C4339B
 for <grub-devel@gnu.org>; Fri, 12 May 2023 10:56:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1683889009;
 bh=fS2N8U5SEGy4iMESR6glq+irUVycB9LapePp0gCdJyc=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=iCW7MS9KCQSJrIm54CglJiCjLgsmZ6UItk8u1oNsXpSJGjopVZYRVMkj6PacFNU9R
 STgQePGd4B9NiEwLmBXi0f2QTR/S3EYqwj6Ux0bp5QalFigf4wbCXiIAncegOSzep+
 53MstJTubeNVMuCViqUgDeHFIcrpYo2qb9ctCUyLUzkwOtQyA/zqle26nBkUJZ4jFv
 OY0c5wgMlipk3hNyRA0LB2f1Hn6nMN2kwceoHti4vlFxx5l72B7ZWoxU3avy2agy55
 fP2I90vZNrodXGzzDSweptaUybq474QAsoBlAWrlzFSXtGXPOm7R2ikcbaRMEwD61C
 5cmyM/E+365bA==
Received: by mail-lf1-f49.google.com with SMTP id
 2adb3069b0e04-4f1411e8111so10950773e87.1
 for <grub-devel@gnu.org>; Fri, 12 May 2023 03:56:49 -0700 (PDT)
X-Gm-Message-State: AC+VfDyioHlvnLLhtamZs9VTuQ8zxWeAva+biHHhE3UT7jB+A6ojhqO8
 6Y+TShJu9OTh2lpoEI46suH8IQ1BUuUNKfh8z/Y=
X-Google-Smtp-Source: ACHHUZ4IcS/uK4RXW2tyW1m7DAUQ3GEoTMjgmG69AS7/cN7rLIGE/3c7BzZwiYcGweIRFBB99UNFJaGN5kSjoH6bwns=
X-Received: by 2002:a05:6512:374d:b0:4b5:26f3:2247 with SMTP id
 a13-20020a056512374d00b004b526f32247mr3865336lfs.69.1683889007401; Fri, 12
 May 2023 03:56:47 -0700 (PDT)
MIME-Version: 1.0
References: <20230511120640.3518732-1-ardb@kernel.org>
 <20230511120640.3518732-2-ardb@kernel.org>
 <8b8ef9b94cb8ce54e24bb2d1954fa35af11636f4.camel@physik.fu-berlin.de>
 <CAMj1kXGTh531PL4sexOC2ERV=rAd=XBHc9fBdA0ZZq_6rVyPdA@mail.gmail.com>
 <d875f33881a025ad967fbbbe97db52c8504a4e52.camel@physik.fu-berlin.de>
 <CAMj1kXEy7d3WxP9ExR5puaVk0V9b7i9ezFY8QXBJEQnj-1PVEg@mail.gmail.com>
 <5c434d4d76f74a0f2ac2eb6e12d5fe56eb8a05b0.camel@physik.fu-berlin.de>
In-Reply-To: <5c434d4d76f74a0f2ac2eb6e12d5fe56eb8a05b0.camel@physik.fu-berlin.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Fri, 12 May 2023 12:56:36 +0200
X-Gmail-Original-Message-ID: <CAMj1kXFCxzWZQNzmCogoUTXB0yO0udb+6BfkAkGBK45wtUZAAA@mail.gmail.com>
Message-ID: <CAMj1kXFCxzWZQNzmCogoUTXB0yO0udb+6BfkAkGBK45wtUZAAA@mail.gmail.com>
Subject: Re: [PATCH v2 1/6] ia64: Remove support
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: dkiper@net-space.pl, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 12 May 2023 10:56:53 -0000

On Fri, 12 May 2023 at 12:42, John Paul Adrian Glaubitz
<glaubitz@physik.fu-berlin.de> wrote:
>
> Hello Ard!
>
> On Thu, 2023-05-11 at 16:29 +0200, Ard Biesheuvel wrote:
> > > > Feel free to keep using it, but please stop demanding that our people
> > > > keep wasting their time on it. If you want to support it in Debian,
> > > > you can carry it as a downstream patch and shoulder the maintenance
> > > > burden.
> > >
> > > Who is "our people"? Do you think that you are part of the community and
> > > I am not? I don't think this kind of hostility is justified. Neither you
> > > nor I own this project.
> > >
> >
> > Apologies - I had meant to type 'other people' not 'our people'. I
> > rarely contribute to GRUB myself, so I wouldn't consider myself more a
> > part of this community than anyone else.
> >
> > But my point remains: I have inferred from your response (and your
> > involvement in similar discussions around the Linux kernel) that you
> > would prefer Itanium support to be retained, right?
>
> Not necessarily. I am generally not opposed to removing ia64 support, but it
> should happen in a coordinated form where downstreams and users are involved.
>

Are you aware of any actual users?

> Just dropping support from random projects without prior coordination seems
> like the wrong approach to me. I would suggest posting your plans to the
> distributions mailing list [1], Debian's ia64 mailing list [2], the Gentoo
> developer mailing list [3], the Linux ia64 mailing list [4] and maybe the
> NetBSD ia64 mailing list [5].
>

Fair enough

> If you don't get any objections there, I am not going to object either. I just
> want this to happen in an ordered manner.
>

I already sent a similar patch to the linux-ia64 a while ago, and the
only person that objected was you :-)

> > So could you explain who you think should carry the maintenance
> > burden? IA64 will be the only EFI architecture in GRUB that does not
> > boot via an EFI stub in Linux, and this deviation means that retaining
> > support for it is going to take actual developer and maintainer
> > bandwidth. GRUB gets very little of that as it is, which means that
> > keeping IA64 support alive comes at the cost of worse support for
> > other architectures and platforms. (The series that this patch is part
> > of breaks the ia64 build, and i i struggle to see why i should care
> > about that)
> >
> > Very few of those people have access to such systems to begin with
> > (probably none), and the companies that manufactured them stopped
> > supporting them in the open source years ago, so testing these changes
> > is not straight-forward, making it unreasonable to demand this from
> > contributors. Also, it is unclear to me why the needs of the few
> > people that do still run such a system are not served by a build based
> > on today's GRUB tree, and why ia64 support needs to be retained going
> > forward.
>
> Well, that's why I am suggesting to coordinate this properly and ask potential
> users of the code whether they are okay with the removal.
>

That is reasonable - let's see how other people feel about this.

-- 
Ard.

