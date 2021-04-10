Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lV8pR-00015b-G2
	for mharc-grub-devel@gnu.org; Sat, 10 Apr 2021 04:18:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33504)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lV8pP-00015R-65
 for grub-devel@gnu.org; Sat, 10 Apr 2021 04:18:51 -0400
Received: from air.basealt.ru ([194.107.17.39]:50624)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <arei@altlinux.org>) id 1lV8pM-0002jA-Sm
 for grub-devel@gnu.org; Sat, 10 Apr 2021 04:18:50 -0400
Received: by air.basealt.ru (Postfix, from userid 490)
 id 0C96858951D; Sat, 10 Apr 2021 08:18:44 +0000 (UTC)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com
 [209.85.167.48])
 by air.basealt.ru (Postfix) with ESMTPSA id 6259C589517
 for <grub-devel@gnu.org>; Sat, 10 Apr 2021 08:18:41 +0000 (UTC)
Received: by mail-lf1-f48.google.com with SMTP id v140so13367987lfa.4
 for <grub-devel@gnu.org>; Sat, 10 Apr 2021 01:18:41 -0700 (PDT)
X-Gm-Message-State: AOAM533ZZynd1GNMi78LI1340n0cd8jWMRbSKDnOcUwc58GbSFZnex7B
 O3WLast/hNQ46B/oUOZ8uHan/ypn/j/P/iSDw6M=
X-Google-Smtp-Source: ABdhPJxqUyfMZasNF39k4kw/pptdUKexq/bRdhhHxEEAOn6ldwb/uBFda2hSx3eF6kgFvyHZK22D6rANZYwljTNKzf0=
X-Received: by 2002:ac2:5f71:: with SMTP id c17mr9339862lfc.400.1618042721074; 
 Sat, 10 Apr 2021 01:18:41 -0700 (PDT)
MIME-Version: 1.0
References: <38C8B1A2-FCC0-4472-BE47-2A4AABD355F7@wdc.com>
 <CANA1cB+8yO-T-GMU7naFf2PozZjoyM-0zzAQL+Bz1tZL8VjyWg@mail.gmail.com>
 <20210408152621.vnmteb3v7wzzl5i7@tomti.i.net-space.pl>
In-Reply-To: <20210408152621.vnmteb3v7wzzl5i7@tomti.i.net-space.pl>
From: Nikita Ermakov <arei@altlinux.org>
Date: Sat, 10 Apr 2021 11:18:05 +0300
X-Gmail-Original-Message-ID: <CANA1cBLs5rSpCYL971=3eBxb5h-wEMwZdPWkt_WA_+EDmc01Lg@mail.gmail.com>
Message-ID: <CANA1cBLs5rSpCYL971=3eBxb5h-wEMwZdPWkt_WA_+EDmc01Lg@mail.gmail.com>
Subject: Re: GRUB loader support for RISC-V Linux
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Atish Patra <Atish.Patra@wdc.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>,
 GRUB development mailing list <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Sat, 10 Apr 2021 08:18:51 -0000

Hei,

On Thu, 8 Apr 2021 at 18:26, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Hey,
>
> On Wed, Apr 07, 2021 at 06:48:54PM +0300, Nikita Ermakov wrote:
> > Hi Atish,
> >
> > Thank you for the answer.
> >
> > On Sun, 4 Apr 2021 at 18:42, Atish Patra <Atish.Patra@wdc.com> wrote:
> > > Hi Nikita,
> > > Yes. It was discussed earlier that we should consolidate riscv &
> > > ARM64 implementation as the ARM64 has a very generic implementation.
> > > RISC-V should also use LOAD_FILE2 always.
>
> I was going to ask about it at some point. So, I am happy that you
> brought this up guys.
>
> > > However, I couldn=E2=80=99t get time to revise the patches. I am on l=
eave
> > > until May. Is it possible to revise your patch series based on above
> > > suggestions ? You can takeover my patches if you want or just start
> > > from the scratch.
> >
> > Yes, I will try to implement these suggestions.
>
> May I ask you to take a look at [1] too? This patch set waits for review
> but I think it is good starting point. Or at least reference point...
>
Sure!

> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2020-10/msg00124.html



--=20
Thanks,
Nikita
B8 00 4C CD 21

