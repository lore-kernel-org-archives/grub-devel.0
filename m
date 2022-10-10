Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohv46-00042L-4f
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 11:51:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49792)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1ohv44-0003zB-Sb
 for grub-devel@gnu.org; Mon, 10 Oct 2022 11:51:36 -0400
Received: from ams.source.kernel.org ([145.40.68.75]:42328)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1ohv43-0002Xa-5v
 for grub-devel@gnu.org; Mon, 10 Oct 2022 11:51:36 -0400
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by ams.source.kernel.org (Postfix) with ESMTPS id 98861B80FAF
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 15:51:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF451C43145
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 15:51:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1665417088;
 bh=1+LpxCg3DLhsaeZtdF81Ugh4kk+A5zCbW/wMZgJxMKI=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=H8oW7JjRXa2IcBBQUTYrtl2JhInmQXgzCr3UnnEPu/mt0CkIIhq9xbTAUrDQYDhDu
 p2CzXc7Sz84+bsJGgqfk2J4kaOPVD2OoFX36yGhUWoTiCyCHAJF62C6PWH02bZ1zAA
 /bmUhR9wTNAp/++i652kFF7KuhvmF3p7gf7KPA3SZBwgBGu+B8DW8QFRoQDglk6gzM
 0k6ulbI0stDe1HxYhj5HbjHANekpHZfuJOOF/GLy7jW+cGetAayf4u5CwRgPsfMSk3
 pO2mbiDT7pQufrmt4TnBeQucMh+cTBG49Xz8zMkrM4nAJ+I/FNKt8GW2FlVM3MnW6y
 JnDmbiUMcQvxA==
Received: by mail-lf1-f45.google.com with SMTP id j4so17321254lfk.0
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 08:51:28 -0700 (PDT)
X-Gm-Message-State: ACrzQf18ui/MFG46d7kzZS3l46mMv38u3Mfa2AfkUR9hcpV2hnH6iZWH
 q6aFgS1i1ObMEKjtPldU3WOBRTSOXp5iaEaf2QE=
X-Google-Smtp-Source: AMsMyM6Wusv7D9sGlsSdC4Jy1/9B2I1tvVQ1swY8oOMU76f8fvsbr7rRpLGcfnoWDlRKLkvhhOyss4QtSz7PpRCVqnM=
X-Received: by 2002:a05:6512:104a:b0:4a2:9c7b:c9c with SMTP id
 c10-20020a056512104a00b004a29c7b0c9cmr5927814lfb.122.1665417086618; Mon, 10
 Oct 2022 08:51:26 -0700 (PDT)
MIME-Version: 1.0
References: <20221007085030.341045-1-atishp@rivosinc.com>
 <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
In-Reply-To: <20221010145324.zxuoasdiojx3qx6m@tomti.i.net-space.pl>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Mon, 10 Oct 2022 17:51:15 +0200
X-Gmail-Original-Message-ID: <CAMj1kXE2exvp9nZeT+o5v5C8jUQKfQ+q5Xj--Fvqq6OK94+OLg@mail.gmail.com>
Message-ID: <CAMj1kXE2exvp9nZeT+o5v5C8jUQKfQ+q5Xj--Fvqq6OK94+OLg@mail.gmail.com>
Subject: Re: [v5 PATCH 0/3] Unify ARM64 & RISC-V Linux Loader
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Atish Patra <atishp@rivosinc.com>, grub-devel@gnu.org, 
 Daniel Kiper <daniel.kiper@oracle.com>, Fu Wei <tekkamanninja@gmail.com>, 
 Leif Lindholm <quic_llindhol@quicinc.com>, Nikita Ermakov <arei@altlinux.org>, 
 Atish Patra <atishp@atishpatra.org>, 
 Heinrich Schuchardt <heinrich.schuchardt@canonical.com>, 
 Julian Andres Klode <julian.klode@canonical.com>,
 Andreas Schwab <schwab@linux-m68k.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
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
X-List-Received-Date: Mon, 10 Oct 2022 15:51:37 -0000

On Mon, 10 Oct 2022 at 16:58, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Oct 07, 2022 at 01:50:27AM -0700, Atish Patra wrote:
> > This series unifies the linux loader for ARM64 & RISC-V. The linux loader
> > for ARM64 is pretty much arch independent. Thus, this series just moves
> > it to the common directory and update the make files.
> >
> > This series is rebased on top of Ard's LoadFile2 series[1].
> >
> > The unification effort was a little mess and I was to blame :(.
> > I started the effort but couldn't follow up after. Nikita picked it up
> > and rebased all the patches along with LoadFile2.
> >
> > However, Nikita did not follow up after v3 as well. Ard revised his
> > LoadFile2 series few weeks back. As the ocotober deadline for next grub
> > release is closing, I decided to rebase the patches so that RISC-V support
> > can be officially part of the release. Sorry for the mess/confusion.
>
> No worries, I know how it works. Thank you for rebase.
>
> Ard, Atish, your patch series seem to conflict. I think I would review
> and take Atish first. Then Ard would need to rebase. Any objections?
>

Why would you do that? You told me 2 months ago that you were going to
review the patches in september. Now you are telling me you are first
going to review and merge a series that Atish sent out on 7 october,
forcing me to put in additional work to do the rebase?

