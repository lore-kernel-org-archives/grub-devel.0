Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mWBj7-0000me-7r
	for mharc-grub-devel@gnu.org; Fri, 01 Oct 2021 02:08:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52092)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mWBj2-0000kq-1Z
 for grub-devel@gnu.org; Fri, 01 Oct 2021 02:08:52 -0400
Received: from mail-ed1-x529.google.com ([2a00:1450:4864:20::529]:38621)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1mWBj0-0001XD-6v
 for grub-devel@gnu.org; Fri, 01 Oct 2021 02:08:51 -0400
Received: by mail-ed1-x529.google.com with SMTP id dj4so31677099edb.5
 for <grub-devel@gnu.org>; Thu, 30 Sep 2021 23:08:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=wP9jtgXUODoVnAmZyxH6qBqzp05Fi5eKUcAIhik5vR4=;
 b=AlstiMZDCVBjr0GzKkuQAMa3k0UWitdsMWw/DZH0uDKgWUFGGCU69F0UoeEKaYtcn9
 PMvc+dn1NQ0V1PfPXdpGyBY/W3XCQoJXVIiuAX44uepS2BqjrvYqVMSyM0pChWQyGkTq
 OGN2Qs6Ls9VT5KBoINYDf6ru73KqWpW69ivql/kvD5ODOEnCQHTqKW15vZk4SxsucNYL
 DgociAYH2BZ9k5SQsKaEWr0uul0yZ2kGLgd1XiEYUkBVyqiN2g37uiDydk+sOzG4Glyg
 ETHdXxMmybJ++G65db94E3y0L3R2wyAybpDXQyESqiIzc9VLwFLcSMgeOGQJS49zB4Lv
 oBXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=wP9jtgXUODoVnAmZyxH6qBqzp05Fi5eKUcAIhik5vR4=;
 b=tshLW1+YxZAp62Lz2yv4lfQd72qMmA2gLrO0u8iux+7JfYIhLtx43mk/JjVpRHW7lN
 9wFlJ4eSAwmrYZPmiQtxzF6KtXKBFMF2tOVo5cnpdhyZS+1xX+rq9yPwFXV2eN99zt+l
 jP3Jc2GL5WrX+76qrJq4xm6gtbMegNsljH9vMRpjEWBv/Y6w+6dmMIUvlhUqFirlbdMT
 M/SEWQfBiI/L140wPKlvVoorbYOLyJMoEcAQoAHWk6+dxEd7sywvPEtIrq7f25hUudjI
 oZ9M4mf4wgu4QuBuZVH4wvwukNoBJ2NLt/0Pn/XERAH0N4vAM0WfSKTaaoLRXM39Yun+
 FrPg==
X-Gm-Message-State: AOAM5320+xaN81QTXrHIfMI6LiOfx3y2QCGmdEEx/DKaFUefm62rfYNR
 tiCsxNcKWM3e608Sg/Uh4OpTWgW9hTT167SeolA=
X-Google-Smtp-Source: ABdhPJxEDPiwCccyRWVagkBUqbU1CPO0hOtb9zmStj/OwtoOnzWm6WZvgs2T0zB0KCgD/E/dPciXYQMj6pPlKGZZ4CA=
X-Received: by 2002:a17:907:3e0f:: with SMTP id
 hp15mr4281685ejc.58.1633068527863; 
 Thu, 30 Sep 2021 23:08:47 -0700 (PDT)
MIME-Version: 1.0
References: <d7af6d9d-7178-f950-1934-3179e001e291@suse.com>
 <CAEaD8JMqOKwh4WByCjcxe-G65_V_t=ohaJ6FFGy2LeCpZ+SfGg@mail.gmail.com>
 <f512cad6-dff7-8a84-a971-10ea7b75d73c@suse.com>
 <20210929153823.GQ6676@csclub.uwaterloo.ca>
 <9b9583b0-4bf3-f1e7-3f05-6cd1eb23c4a7@suse.com>
 <CAEaD8JNeNV-8frJeA5qCig=SMsT3WOtBySZ1aBL0Vnm+Qa2YYw@mail.gmail.com>
 <be1bdb41-6541-3810-b36b-26231317ddef@suse.com>
 <ef50b770-442c-3f96-73b0-730c6ac5bd04@suse.com>
In-Reply-To: <ef50b770-442c-3f96-73b0-730c6ac5bd04@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 1 Oct 2021 08:08:36 +0200
Message-ID: <CAEaD8JMhWpVs2LS2PYO5isgsTh3BokGhRNuEK1L15=USNQa-Cw@mail.gmail.com>
Subject: Re: About the code style requirement
To: Qu Wenruo <wqu@suse.com>, The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::529;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x529.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Fri, 01 Oct 2021 06:08:53 -0000

On Fri, Oct 1, 2021 at 2:13 AM Qu Wenruo <wqu@suse.com> wrote:
>
>
>
> On 2021/9/30 18:51, Qu Wenruo wrote:
> >
> >
> > On 2021/9/30 18:20, Vladimir 'phcoder' Serbinenko wrote:
> >>
> >>
> >> Le jeu. 30 sept. 2021, 00:24, Qu Wenruo <wqu@suse.com
> >> <mailto:wqu@suse.com>> a =C3=A9crit :
> >>
> >>
> >>
> >>     On 2021/9/29 23:38, Lennart Sorensen wrote:
> >>      > On Wed, Sep 29, 2021 at 03:04:59PM +0800, Qu Wenruo via
> >>     Grub-devel wrote:
> >>      >> Oh, didn't know there would be license problem.
> >>      >
> >>      > There often is. :)
> >>      >
> >>      >> Then it would be complex.
> >>      >>
> >>      >> Quite some code is directly copied from kernel without
> >>     modification, those
> >>      >> should still be GPL-2.0 only.
> >>      >>
> >>      >> For code already cross-ported to U-boot, it's GPL-2.0+, I gues=
s
> >>     it would be
> >>      >> OK there.
> >>      >>
> >>      >> But from what I see in btrfs-progs, most of them is still GPL
> >> 2.0.
> >>      >>
> >>      >> I guess during the cross-port to U-boot, I have already broken
> >>     the GPL 2.0
> >>      >> requirement...
> >>      >>
> >>      >> Any advice on this problem?
> >>      >
> >>      > Does libbtrfsutils provide what you need?  It appears to be
> >>     LGPLv2.1+.
> >>      >
> >>
> >>     Unfortunately no.
> >>
> >>     BTW, U-boot is GPL v2.0+, would it be possible to cross port from
> >>     U-boot?
> >>
> >>     For the worst case I can craft a new interface from scratch, as GR=
UB
> >>     doesn't seem to need any write operation for the fs, thus quite so=
me
> >>     code can be truncated and all transaction related functionality
> >> can be
> >>     removed.
> >>
> >> Sorry but this still doesn't cut it.
> >
> > Isn't GPLv2.0+ of U-boot compatible with the GPLv3.0+ of GRUB?
> >
> >> If you use the code, even if you adapt it, you need permission from
> >> original authors, either as a license or as a relicensing permission.
> >> I sometimes get asked for relicensing of the code I wrote and I often
> >> grant this request. Asking original authors may be worth it.
> >
> > In this U-boot case, the code is cross-ported from btrfs-progs by
> > myself, I can think of 3 or 4 other authors involved doing small bug
> > fixes in U-boot realm, thus asking for permission of U-boot code should
> > be pretty simple.
> >
> > But there are still code copied from kernel into U-boot, without
> > modification.
> >
> > Does it still prevent those kernel code from being used in GRUB?
> >
> >> Otherwise you're allowed to study the documentation and write code
> >> based from it. What you're allowed more than this depends on
> >> jurisdiction.
> >
> > Sure, in fact since GRUB doesn't require write support for the fs, I ca=
n
> > craft a different interface and start from scratch.
> >
> > But I still hope to get the license thing more clear, other than
> > starting a new (and less functional) btrfs code.
>
> After some chats with guys in SUSE, it's definitely a no-no to share any
> code from those projects.
>
> So I'll just start from scratch to craft a read-only btrfs
> implementation inside GRUB.

GRUB already has a btrfs implementation. Writing new one from scratch
instead of existing one is unwelcome. From scratch means new bugs.
Do you have problems with existing implementation? If so I prefer you
to fix the exact bugs rather than attempt to rewrite the entire thing
from scratch

