Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lmaZU-0007bS-Nr
	for mharc-grub-devel@gnu.org; Fri, 28 May 2021 07:22:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54314)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lmaZS-0007Xq-C9
 for grub-devel@gnu.org; Fri, 28 May 2021 07:22:30 -0400
Received: from air.basealt.ru ([194.107.17.39]:54140)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lmaZO-0003CN-QB
 for grub-devel@gnu.org; Fri, 28 May 2021 07:22:30 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 675F0589882; Fri, 28 May 2021 11:22:21 +0000 (UTC)
Received: from mail-lj1-f173.google.com (mail-lj1-f173.google.com
 [209.85.208.173])
 by air.basealt.ru (Postfix) with ESMTPSA id 15764589849
 for <grub-devel@gnu.org>; Fri, 28 May 2021 11:22:17 +0000 (UTC)
Received: by mail-lj1-f173.google.com with SMTP id f12so4807380ljp.2
 for <grub-devel@gnu.org>; Fri, 28 May 2021 04:22:17 -0700 (PDT)
X-Gm-Message-State: AOAM530aXELZAJ0IoUT7HsbbYWUtD/WveZZQ+J/4cUnj3g3LVYrj3vA3
 lMQz+rT2kCOMuvGur7RTUgKS9xpC79aPMnnOd3c=
X-Google-Smtp-Source: ABdhPJwJnML8TRggZ08k/A6SG2CcP/VoNL2CLnOSa9Bp37SPcoihXZsT/P38GwdSJ1hvAsSp6xzU+i5td5OMbGyBnM0=
X-Received: by 2002:a05:651c:2cd:: with SMTP id
 f13mr6139113ljo.76.1622200936784; 
 Fri, 28 May 2021 04:22:16 -0700 (PDT)
MIME-Version: 1.0
References: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
 <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
 <20210408152621.vnmteb3v7wzzl5i7@tomti.i.net-space.pl>
 <CANA1cBLs5rSpCYL971=3eBxb5h-wEMwZdPWkt_WA_+EDmc01Lg@mail.gmail.com>
 <CANA1cBL7cL2KbyJyfh_D9y+0DX+Y16y7_7totZcJ6kKTcaCZ3A@mail.gmail.com>
 <20210527154611.2dua52mb2n5at2zv@tomti.i.net-space.pl>
In-Reply-To: <20210527154611.2dua52mb2n5at2zv@tomti.i.net-space.pl>
From: Nikita Ermakov <arei@altlinux.org>
Date: Fri, 28 May 2021 14:21:40 +0300
X-Gmail-Original-Message-ID: <CANA1cBJq-fH++iNQodvLpAn8Uq+JZgNvvttNJtEwQ4n5PnSk3A@mail.gmail.com>
Message-ID: <CANA1cBJq-fH++iNQodvLpAn8Uq+JZgNvvttNJtEwQ4n5PnSk3A@mail.gmail.com>
Subject: Re: GRUB loader support for RISC-V Linux
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Heinrich Schuchardt <xypron.glpk@gmx.de>,
 GRUB development mailing list <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=194.107.17.39; envelope-from=arei@altlinux.org;
 helo=air.basealt.ru
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 28 May 2021 11:22:30 -0000

Hi!

On Thu, 27 May 2021 at 18:46, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Hi Nikita,
>
> On Wed, May 19, 2021 at 06:26:42PM +0300, Nikita Ermakov wrote:
> > Hi!
> >
> > I'm sorry for such a long delay.
>
> No worries. We are still busy with the release...
>
> > I rebased Ard's patches to the current master branch and then rebased
> > Atish's patches on top of the Ard's patches. It almost worked, except
> > that load_file2 and device_path GUIDs were allocated on a stack and
> > therefore were overridden outside of the function scope. This [1]
> > commit fixes that.
> > The branch with the work could be found here [2].
>
> Nice to hear that. May I ask you to post the patches to the grub-devel
> and CC Ard, Atish, Heinrich, Leif and me?
>
Sure!

-- 
Thanks,
Nikita
B8 00 4C CD 21

