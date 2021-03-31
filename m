Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lRc5B-00046s-Cd
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 10:44:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38568)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <guilherme.piccoli@canonical.com>)
 id 1lRc59-00046T-D0
 for grub-devel@gnu.org; Wed, 31 Mar 2021 10:44:31 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:41713)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <guilherme.piccoli@canonical.com>)
 id 1lRc53-0007Mt-8T
 for grub-devel@gnu.org; Wed, 31 Mar 2021 10:44:31 -0400
Received: from mail-pl1-f198.google.com ([209.85.214.198])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <guilherme.piccoli@canonical.com>) id 1lRc50-0001NP-2a
 for grub-devel@gnu.org; Wed, 31 Mar 2021 14:44:22 +0000
Received: by mail-pl1-f198.google.com with SMTP id b13so1239277plh.19
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 07:44:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=u1h4ehhtNKKISOe5D4OwlDXRwthFdjcXtzDNWWnXonQ=;
 b=m2h+bLXX615lBGgrxWDeQ9bnOixf5b6BH1J+Gfr872q9q5tYENKY4lfpQAxBli2vpy
 rEM72+kuh381QND1f3wJqQRLWOxX1uC9jfe6UOWPWk2JtGfjdWkhoqBKilRR7Dwi5HW5
 9Zre0dDD58idavRGGAVKL5i1wiENHB/jZq4RJ80LlmwUAFjyw+PW1BEChOu7HOU9abVv
 or37gKBcYN1yTX66x9Y9XfoROzjUZUJD/hKvNcQqz7tuySTnBs+O97f+GPzrMKFoZdo7
 WQ6P0EShV2olGcD9oUecohUDjWDmEs35kDxpbYvHc3IRj9yQ3MVome3qK1XUReBCBWYz
 o2Jw==
X-Gm-Message-State: AOAM532I2HB7Loj9mk3TkciVGKH0EC1Ornj8VR8E605ZWB72aHmUQI74
 aGt8z7AnhHNOG1IhL4sxPWnCoxwcSExXgHb+ERVhYJoRKB6rqKgwHZ8IspitWk4fxY7SWPNQ5yd
 YOctsVmJuQ5i0XHRnKoCWIeVnzKUkFBZd+SdZNeByfsA/
X-Received: by 2002:a63:1562:: with SMTP id 34mr3457483pgv.71.1617201860731;
 Wed, 31 Mar 2021 07:44:20 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwRArbGYeatVN/KNpMGITCk3E15UPdeRpQDPUXG5E1+9idhfAvajijpoS6CZC9qtxwtldgelnedLkCYeHbyPZA=
X-Received: by 2002:a63:1562:: with SMTP id 34mr3457452pgv.71.1617201860357;
 Wed, 31 Mar 2021 07:44:20 -0700 (PDT)
MIME-Version: 1.0
References: <aa4ab0c5-76b3-7b0d-ee61-f2df4e28b689@canonical.com>
 <SA1PR19MB4926F137272CF5AB3FB788A6FAA09@SA1PR19MB4926.namprd19.prod.outlook.com>
 <CAHD1Q_ymyoN5rFmmcA4JseGsb_2sesHCwPoAcBPrdYDFvXWfGQ@mail.gmail.com>
 <BYAPR19MB47111EEF68658E9E3B1AFED1817D9@BYAPR19MB4711.namprd19.prod.outlook.com>
In-Reply-To: <BYAPR19MB47111EEF68658E9E3B1AFED1817D9@BYAPR19MB4711.namprd19.prod.outlook.com>
From: Guilherme Piccoli <gpiccoli@canonical.com>
Date: Wed, 31 Mar 2021 11:43:44 -0300
Message-ID: <CAHD1Q_wtOh-+4EYZ7MzOS_sW16k+QhuG04nan5duJsdo-0s0tg@mail.gmail.com>
Subject: Re: Dell BIOS issue reading Disk Extended data
To: "K, Narendra" <Narendra.K@dell.com>
Cc: "Limonciello, Mario" <Mario.Limonciello@dell.com>, 
 "Barabash, Alexander" <Alexander.Barabash@dell.com>, "Engel,
 Amit" <Amit.Engel@dell.com>, "Guilherme G. Piccoli" <kernel@gpiccoli.net>,
 "halves@canonical.com" <halves@canonical.com>, 
 Jay Vosburgh <jay.vosburgh@canonical.com>,
 Dan Streetman <ddstreet@canonical.com>, 
 Gavin Guo <gavin.guo@canonical.com>, "x86@kernel.org" <x86@kernel.org>, 
 "grub-devel@gnu.org" <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=guilherme.piccoli@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 31 Mar 2021 14:44:31 -0000

On Tue, Mar 30, 2021 at 2:43 PM K, Narendra <Narendra.K@dell.com> wrote:
> > On Fri, Jan 22, 2021 at 3:41 PM Limonciello, Mario
> > <Mario.Limonciello@dell.com> wrote:
> > >
> > > >
> > > > Hello Dell folks, I'm Guilherme Piccoli from Canonical - first of
> > > > all, apologies for the out-of-nowhere communication. We've been
> > > > investigating an issue that seems to date long time ago, and
> > > > eventually we could narrow it to what appears to be a Dell BIOS bug.
> > > > Notice I'm also looping a kernel x86 ML and grub-devel, just for the
> > > > purpose of archiving such discussion in public lists, to help others
> > > > that may find such an issue in the future.
> > > >
> > > > Since I don't have contacts of Dell representatives, I've just
> > > > raised a list of people from Dell contributing to kernel in the last
> > > > 2 years - maybe one of you could point me towards the path of a
> > > > proper contact/channel to discuss such an issue. If not, I'm sorry for the
> > noise.
> > > > Let me detail the problem we're observing - notice all of this is
> > > > about legacy BIOS mode, not UEFI.
> > >
> > > Most of the guys you CC'ed from Dell work on client related things,
> > > not servers.  So I'll move some of the client guys off of this thread into BCC.
> > > @K, Narendra can you please raise this with the appropriate team?
> > >
> >
> > Thanks Mario and K, Narendra - do we have any news about that?
> > Cheers,
>
> Hi Guilherme,
>
> Sorry for the delay in responding.
>

No problem Narendra K, thanks for your response!

> I checked with the team about the findings shared in this thread. Please find the details -
>
> The behavior seems to be working as designed. Legacy BIOS Option ROM implements logical block addressing support only up to 2TB.
> The option ROM will respond with 2TB as the size when queried by INT13h function 48h. For booting from volumes > 2TB, UEFI is needed.

So, just confirming, Dell doesn't support > 2TB offsets even using the
extended 64-bit offset from service 48h? I just want to confirm that
is a support limitation from Dell, I've tested another vendor and that
works in their machine, I could address > 2TB devices.

In case this is unsupported by Dell, do you have an official
documentation I can refer, to our customer?
Thanks again,

Guilherme

