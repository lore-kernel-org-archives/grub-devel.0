Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jn4gm-0004Lv-1j
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2020 14:27:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43684)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jn4gk-0004LZ-HA
 for grub-devel@gnu.org; Sun, 21 Jun 2020 14:27:30 -0400
Received: from smtp.gentoo.org ([140.211.166.183]:38408)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1jn4gh-00081I-22
 for grub-devel@gnu.org; Sun, 21 Jun 2020 14:27:29 -0400
Received: by mail-il1-f178.google.com with SMTP id l6so14052816ilo.2
 for <grub-devel@gnu.org>; Sun, 21 Jun 2020 11:27:12 -0700 (PDT)
X-Gm-Message-State: AOAM531jlpmNE6MxLokBiALU7YW5zJHeU81Ci0QYyZCWrPp1/18RMmu2
 t9OA5t7KKIQQYM9kVwBkz/kXfroPIm4wa7dbBqM=
X-Google-Smtp-Source: ABdhPJwMQ3xXELO2VAAHRyZdYmG8AGiutK1nLH9O7atJunJ+nevmoDCsH/jyZtwdU4sor7rzkJ75EzMRsadDcKtR0Ro=
X-Received: by 2002:a92:dc8e:: with SMTP id c14mr12491860iln.114.1592764030293; 
 Sun, 21 Jun 2020 11:27:10 -0700 (PDT)
MIME-Version: 1.0
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
 <20191107045504.GA4084@mazu>
 <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
 <fd0473e6-c0be-d927-10b0-1f1bfa7b1b82@archlinux.org>
In-Reply-To: <fd0473e6-c0be-d927-10b0-1f1bfa7b1b82@archlinux.org>
From: Mike Gilbert <floppym@gentoo.org>
Date: Sun, 21 Jun 2020 14:26:59 -0400
X-Gmail-Original-Message-ID: <CAJ0EP40iRcS2sL2yROYY8SHww3i7GJupao9Bh6qJc1uYNjSTtA@mail.gmail.com>
Message-ID: <CAJ0EP40iRcS2sL2yROYY8SHww3i7GJupao9Bh6qJc1uYNjSTtA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/21 14:27:13
X-ACL-Warn: Detected OS   = ???
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=-0.01, RCVD_IN_MSPIKE_WL=-0.01, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Sun, 21 Jun 2020 18:27:30 -0000

On Thu, Jun 11, 2020 at 6:58 PM Eli Schwartz <eschwartz@archlinux.org> wrote:
>
> On 11/7/19 12:08 AM, Vladimir 'phcoder' Serbinenko wrote:
> > On Wed, 6 Nov 2019, 20:55 Michael Chang, <MChang@suse.com> wrote:
> >
> >> On Wed, Nov 06, 2019 at 11:15:04AM -0800, Vladimir 'phcoder' Serbinenko
> >> wrote:
> >>> Please don't do it this way. The right solution is to move it to separate
> >>> module and include zstd module when needed.
> >>
> >> I fully agree to work out a proper solution, but before that I think it
> >> is necessary to stop it from spread out going forward, as the running
> >> system upgrading to new version could be affected and the consequence is
> >> fatal - an unbootable system, qualified to be show stopper imho.
> >>
> > We don't do a release right now, so I don't think it's justified. Also
> > increase in size can easily come from a compiler. If an increase in size
> > can make system unbootable on upgrade, I'd rather be fixing this than just
> > pepper over it.
>
> Given grub 2.06 is on the horizon, is it time to re-evaluate this and
> disable something known to be badly broken?

If I have read the thread correctly, this only breaks if you try to
install grub in an undersized embedding area. This would really only
affect new grub installs; existing ones can keep using the currently
installed code.

I think it would be better to hold out for a real fix than to disable
a feature for an entire platform where only a subset of configurations
would not work.

