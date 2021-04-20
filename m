Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYvFC-0005pP-21
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 14:37:06 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37542)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1lYvF9-0005ol-Ky
 for grub-devel@gnu.org; Tue, 20 Apr 2021 14:37:03 -0400
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:49551)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1lYvF3-0000dM-81
 for grub-devel@gnu.org; Tue, 20 Apr 2021 14:37:03 -0400
Received: by mail-yb1-f179.google.com with SMTP id p3so23519011ybk.0
 for <grub-devel@gnu.org>; Tue, 20 Apr 2021 11:36:54 -0700 (PDT)
X-Gm-Message-State: AOAM5304JCWBbJYAGCl1pX2VLNsc3N+zhRgKLlvpuZbETyPbgUC+2efJ
 R4wbtne1h+Wxe48WzJ0/t4D+fd/3qfYappFh7I4=
X-Google-Smtp-Source: ABdhPJzStdQRgvfbrCj/DnarQSqemcjb5pkrDgw1ToO5bm5eqm1IhdQ1LlhGEUOtDw+uiN6z9nNMpmEl3timykq6nOQ=
X-Received: by 2002:a25:1181:: with SMTP id 123mr26289727ybr.374.1618943812673; 
 Tue, 20 Apr 2021 11:36:52 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1617235760.git.development@efficientek.com>
 <20210408165349.otipx6gohm64bsud@tomti.i.net-space.pl>
 <aaa36793-cf9b-2539-f614-f9e24232eb8f@slint.fr>
 <ab89f445-2c34-436b-11a5-943f07046de1@slint.fr>
 <20210420135316.z5y4hukixhgkkp6w@tomti.i.net-space.pl>
 <3159d36f-be1c-5d8e-e5f5-3a1a5acac4a2@slint.fr>
 <CAJ0EP40uH3fWYDEj=PSLH8_9DNHfZ_yBDK8bfbXaerxTXei_5g@mail.gmail.com>
 <2a2c6741-1762-6d0d-2438-fca86b1b33c7@gmail.com>
In-Reply-To: <2a2c6741-1762-6d0d-2438-fca86b1b33c7@gmail.com>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 20 Apr 2021 14:36:41 -0400
X-Gmail-Original-Message-ID: <CAJ0EP42d0fpneSrD3TQ=STK1hvWDMytscG+ym4Hdbr16Z4k+WQ@mail.gmail.com>
Message-ID: <CAJ0EP42d0fpneSrD3TQ=STK1hvWDMytscG+ym4Hdbr16Z4k+WQ@mail.gmail.com>
Subject: Re: GRUB 2.06
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2001:470:ea4a:1:5054:ff:fec7:86e4;
 envelope-from=floppym@gentoo.org; helo=smtp.gentoo.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Apr 2021 18:37:04 -0000

On Tue, Apr 20, 2021 at 2:21 PM Bruce Dubbs <bruce.dubbs@gmail.com> wrote:
>
> On 4/20/21 12:50 PM, Mike Gilbert wrote:
> > On Tue, Apr 20, 2021 at 1:34 PM Didier Spaier <didier@slint.fr> wrote:
> >> So, it's hard to understand for many end users that:
> >>
> >> 1. The issue appeared after gcc-10 began to be used, well after the
> >> release of grub 2.04.
> >> 2. It has been fixed long ago.
> >> 3. But for the fix to be effective one of these conditions should be met:
> >> a. A new grub version has been released and is provided by the
> >> distribution they use.
> >> b. The distributon they use patches the source of GRUB 2.04 to bring the
> >> fix.
> >> c. The distribution they use provides a package build from a source
> >> pulled from with the patch already committed.
> >>
> >> Unfortunately if none of these conditions is met many users tend
> >> to blame GRUB instead of the distributions and go saying in fora "I'll
> >> avoid to use GRUB, it's broken"
> >
> > My 2 cents:
> >
> > If a distro starts shipping a new version of GCC, they should really
> > test their packages first and patch them as needed.
> >
> > If an end user installs a new version of GCC manually, I would hope
> > they are smart enough to know that it might break things.
> >
> > If an end user builds GRUB manually, they are also responsible for
> > applying any patches that are necessary for their toolchain.
>
> And my two cents:
>
> Actively maintained packages like GRUB should make releases more often
> than every 2-4 years.  GCC is on a schedule to produce stable releases
> twice a year.  GRUB should release new stable releases at least as often.

I would also like to see more frequent releases.

However, I recognize that GRUB has a very conservative release/testing
process, and the developers have limited time available.

