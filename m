Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jnYEq-0006x7-9P
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2020 22:00:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46264)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jnYEo-0006wY-9T
 for grub-devel@gnu.org; Mon, 22 Jun 2020 22:00:38 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:57056)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jnYEl-0001Oe-Bq
 for grub-devel@gnu.org; Mon, 22 Jun 2020 22:00:37 -0400
Received: by mail-il1-f169.google.com with SMTP id t85so8480833ili.5
 for <grub-devel@gnu.org>; Mon, 22 Jun 2020 19:00:32 -0700 (PDT)
X-Gm-Message-State: AOAM531VmtkGKP9w5U46UhEGOv51EOeGIuJH2+EUJKx0IQk1TOBdmJv8
 3cF1xiDtTC0/Zpo0P/+fjvKeOJikv+/aBGnF6u4=
X-Google-Smtp-Source: ABdhPJy8CcuQA8zqZeJUCKLSl139wGZpLl3OIjbyUPQLQ4OTnExmuxTp8JrnaoNaYV3m9JJ27PIAJbffWMShehRCfuc=
X-Received: by 2002:a92:6e11:: with SMTP id j17mr20108365ilc.54.1592877611163; 
 Mon, 22 Jun 2020 19:00:11 -0700 (PDT)
MIME-Version: 1.0
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
 <20191107045504.GA4084@mazu>
 <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
 <fd0473e6-c0be-d927-10b0-1f1bfa7b1b82@archlinux.org>
 <CAJ0EP40iRcS2sL2yROYY8SHww3i7GJupao9Bh6qJc1uYNjSTtA@mail.gmail.com>
 <6f2be4c8-e90a-d16a-1604-dacb1571cf8a@archlinux.org>
In-Reply-To: <6f2be4c8-e90a-d16a-1604-dacb1571cf8a@archlinux.org>
From: Mike Gilbert <floppym@gentoo.org>
Date: Mon, 22 Jun 2020 21:59:59 -0400
X-Gmail-Original-Message-ID: <CAJ0EP436HX2DBeOD0agOwQr84iLdA560GKo+-dzHKev+q_zS3Q@mail.gmail.com>
Message-ID: <CAJ0EP436HX2DBeOD0agOwQr84iLdA560GKo+-dzHKev+q_zS3Q@mail.gmail.com>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/22 22:00:33
X-ACL-Warn: Detected OS   = ???
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 23 Jun 2020 02:00:38 -0000

On Sun, Jun 21, 2020 at 2:56 PM Eli Schwartz <eschwartz@archlinux.org> wrote:
>
> On 6/21/20 2:26 PM, Mike Gilbert wrote:
> > On Thu, Jun 11, 2020 at 6:58 PM Eli Schwartz <eschwartz@archlinux.org> wrote:
> >>
> >> On 11/7/19 12:08 AM, Vladimir 'phcoder' Serbinenko wrote:
> >>> On Wed, 6 Nov 2019, 20:55 Michael Chang, <MChang@suse.com> wrote:
> >>>
> >>>> On Wed, Nov 06, 2019 at 11:15:04AM -0800, Vladimir 'phcoder' Serbinenko
> >>>> wrote:
> >>>>> Please don't do it this way. The right solution is to move it to separate
> >>>>> module and include zstd module when needed.
> >>>>
> >>>> I fully agree to work out a proper solution, but before that I think it
> >>>> is necessary to stop it from spread out going forward, as the running
> >>>> system upgrading to new version could be affected and the consequence is
> >>>> fatal - an unbootable system, qualified to be show stopper imho.
> >>>>
> >>> We don't do a release right now, so I don't think it's justified. Also
> >>> increase in size can easily come from a compiler. If an increase in size
> >>> can make system unbootable on upgrade, I'd rather be fixing this than just
> >>> pepper over it.
> >>
> >> Given grub 2.06 is on the horizon, is it time to re-evaluate this and
> >> disable something known to be badly broken?
> >
> > If I have read the thread correctly, this only breaks if you try to
> > install grub in an undersized embedding area. This would really only
> > affect new grub installs; existing ones can keep using the currently
> > installed code.
>
> "changing grub only affects people who newly run the grub-install
> command" therefore it's not worth considering whether to make sure
> grub-install completes without errors? I don't comprehend this logic.
> Who ever suggested we care about people who aren't the target audience
> of new grub versions to begin with?
>
> But anyway this isn't true. There are valid reasons to reinstall grub on
> old systems, in which case you are most likely not benefiting from zstd
> support one way or another, but in this case, rerunning grub-install
> destroys the working bootloader code and fails to replace.
>
> https://bugs.archlinux.org/task/63656 our infrastructure apparently
> somehow ended up mismatching core.img and /boot modules, and had to
> rerun grub-install (it's not clear what happened exactly, possibly
> grub-install accidentally got rerun in a broken manner?) and then this
> remote server would not boot, and could not be fixed without hunting for
> the right old version of grub via the rescue system, reinstalling it,
> and using it to restore the boring (working) old pre-zstd bootloader
> code, after a lot of painful debugging.
>
> > I think it would be better to hold out for a real fix than to disable
> > a feature for an entire platform where only a subset of configurations
> > would not work.
>
> I'm astonished that "it's better to hold out for a real fix than to
> ensure users' systems actually work".
>
> Why is the benefit of enabling zstd support in situations where it very
> often breaks everything, worth more than the disadvantage of, in fact,
> breaking everything? The feature was broken out of the gate, no proper
> fix seems imminent, let's bandage the wound before more people get hurt.

If the feature is "broken", it should be reverted fully, not disabled
on a single platform. That might encourage the original contributor to
implement it properly next time.

