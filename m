Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lReap-0000a3-TK
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2021 13:25:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34964)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jordan.uggla@gmail.com>)
 id 1lReak-0000Yr-T4
 for grub-devel@gnu.org; Wed, 31 Mar 2021 13:25:19 -0400
Received: from mail-il1-x129.google.com ([2607:f8b0:4864:20::129]:36550)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jordan.uggla@gmail.com>)
 id 1lReai-00074I-3v
 for grub-devel@gnu.org; Wed, 31 Mar 2021 13:25:18 -0400
Received: by mail-il1-x129.google.com with SMTP id t14so17810793ilu.3
 for <grub-devel@gnu.org>; Wed, 31 Mar 2021 10:25:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=DejjqouvT/8BwC6buUX21H+NJkpYJEaG3xtV4vX6Qnk=;
 b=AT/ahC/7GFgc5piCTaiOije9Agdwk5Bf/6kM8EOw8prmMrpytUzwWjG7YR5FLxkZm3
 FZY8toZTdIKKtKPBLyvnx+YQFq9L6l+4hgmK/ID1jkPB7uD+/WahlVxwZOT0zas5FOXU
 +qMbEwpSpDWrFt9F+63AxFbIo0xd/A7e6leabA7bdjsSpKWSeq+KZ1jmpDFc+CDhVIPC
 tn8TRux8tycqUtlmro1SoGtMOWSl5G2AEmPoBZJn6RZaglzNv5Djn+p7Xa9LmfxoaS40
 rvZnBqNLYxGqvTjw/vu+SSmZFNW3vHiEQo6d49M66CucemzbdttEhdPGkdY4Faqsi6M+
 VcIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=DejjqouvT/8BwC6buUX21H+NJkpYJEaG3xtV4vX6Qnk=;
 b=eDZx+Mtc11qAOsquy+XLEFjyeqFWbtm25qBchmyc2hswxtknfvKO9LKCL/AyeFslb7
 HY3K9FaTUflcqGACJHnzmUT9Cod+Zdy14FfHaZxw/yQSSFnDpCDlSZkG1p9XlmNxrda8
 vdE8seffma52Pi/gwsNxeYSMmQdVRELUgGdCcl5iCy15pG5rHfEU0zWbC/Y/dR/ZoZVg
 UQJnv06+I/393ElVbkdRY3Y9wyP7UT3Oa7WpPA7X0Un5B9P3rXsnvUGaTnvmB66gfiuZ
 Zarome1//QoOPfnczNobn5zI1Ns2KFuby6V8UjAinlJlcgighthOmui5keLlUYFUTzPK
 ebEQ==
X-Gm-Message-State: AOAM532wozgVwMPJyGiIx8YxzDgHpHnl3iD0V6KvdEOSJxEW6uBG5nne
 Zm0Kp5fszl8YLGoanzcTn2t1jHUvqPTJBdu7o09aIdIFOkf+vYDi
X-Google-Smtp-Source: ABdhPJwY3pr/k1KrY17CxuIsDA4f1eNcfAwWiFgNDO9MGEMtAf7hMnMOm44dcxt1HAxChrPlkjoUT6wvIOdo23KxfB4=
X-Received: by 2002:a05:6e02:1aaf:: with SMTP id
 l15mr3156912ilv.293.1617211513738; 
 Wed, 31 Mar 2021 10:25:13 -0700 (PDT)
MIME-Version: 1.0
References: <aa4ab0c5-76b3-7b0d-ee61-f2df4e28b689@canonical.com>
 <SA1PR19MB4926F137272CF5AB3FB788A6FAA09@SA1PR19MB4926.namprd19.prod.outlook.com>
 <CAHD1Q_ymyoN5rFmmcA4JseGsb_2sesHCwPoAcBPrdYDFvXWfGQ@mail.gmail.com>
 <BYAPR19MB47111EEF68658E9E3B1AFED1817D9@BYAPR19MB4711.namprd19.prod.outlook.com>
 <CAHD1Q_wtOh-+4EYZ7MzOS_sW16k+QhuG04nan5duJsdo-0s0tg@mail.gmail.com>
In-Reply-To: <CAHD1Q_wtOh-+4EYZ7MzOS_sW16k+QhuG04nan5duJsdo-0s0tg@mail.gmail.com>
From: Jordan Uggla <jordan.uggla@gmail.com>
Date: Wed, 31 Mar 2021 10:24:37 -0700
Message-ID: <CAHh2SOTKTYL-9+_72ta_Kyw1wGpkPxcWrpTXUMjPE4WTCyKUXw@mail.gmail.com>
Subject: Re: Dell BIOS issue reading Disk Extended data
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: "K, Narendra" <Narendra.K@dell.com>, "Limonciello,
 Mario" <Mario.Limonciello@dell.com>, 
 "Barabash, Alexander" <Alexander.Barabash@dell.com>, "Engel,
 Amit" <Amit.Engel@dell.com>, 
 "Guilherme G. Piccoli" <kernel@gpiccoli.net>, halves@canonical.com, 
 Jay Vosburgh <jay.vosburgh@canonical.com>,
 Dan Streetman <ddstreet@canonical.com>, 
 Gavin Guo <gavin.guo@canonical.com>, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::129;
 envelope-from=jordan.uggla@gmail.com; helo=mail-il1-x129.google.com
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
X-List-Received-Date: Wed, 31 Mar 2021 17:25:19 -0000

This should *not* be made default because grub's native drivers don't
get very much testing, and they do cause grub to hang on some
hardware, but you can likely get around this limitation with:

grub-install --target=i386-pc --disk-module native /dev/sdX

If you want to test it without installing grub in this way to your
primary drive(s), you can boot from a grub USB and run "nativedisk" at
the grub shell. This will switch from firmware based disk access to
entirely grub native driver access (while accounting for the device
name changes and updating $prefix accordingly). For safety reasons,
this will disable firmware based access to all drives.

This works by including grub's native drivers in the embedded
core.img. For GPT disks (or arrays), which I assume you're using with
8TB capacity, grub's core.img is embedded in the BIOS Boot Partition.
As long as the BIOS Boot Partition is within 2TB of the beginning of
the disk (usually, it's just the first partition, and is 1MiB large)
you'll be able to load it just fine through INT13 and from that point
on (if your hardware is supported) you'll no longer be depending on
the boot firmware or be affected by its disk access bugs.


On Wed, Mar 31, 2021 at 7:45 AM Guilherme Piccoli
<gpiccoli@canonical.com> wrote:
>
> On Tue, Mar 30, 2021 at 2:43 PM K, Narendra <Narendra.K@dell.com> wrote:
> > > On Fri, Jan 22, 2021 at 3:41 PM Limonciello, Mario
> > > <Mario.Limonciello@dell.com> wrote:
> > > >
> > > > >
> > > > > Hello Dell folks, I'm Guilherme Piccoli from Canonical - first of
> > > > > all, apologies for the out-of-nowhere communication. We've been
> > > > > investigating an issue that seems to date long time ago, and
> > > > > eventually we could narrow it to what appears to be a Dell BIOS bug.
> > > > > Notice I'm also looping a kernel x86 ML and grub-devel, just for the
> > > > > purpose of archiving such discussion in public lists, to help others
> > > > > that may find such an issue in the future.
> > > > >
> > > > > Since I don't have contacts of Dell representatives, I've just
> > > > > raised a list of people from Dell contributing to kernel in the last
> > > > > 2 years - maybe one of you could point me towards the path of a
> > > > > proper contact/channel to discuss such an issue. If not, I'm sorry for the
> > > noise.
> > > > > Let me detail the problem we're observing - notice all of this is
> > > > > about legacy BIOS mode, not UEFI.
> > > >
> > > > Most of the guys you CC'ed from Dell work on client related things,
> > > > not servers.  So I'll move some of the client guys off of this thread into BCC.
> > > > @K, Narendra can you please raise this with the appropriate team?
> > > >
> > >
> > > Thanks Mario and K, Narendra - do we have any news about that?
> > > Cheers,
> >
> > Hi Guilherme,
> >
> > Sorry for the delay in responding.
> >
>
> No problem Narendra K, thanks for your response!
>
> > I checked with the team about the findings shared in this thread. Please find the details -
> >
> > The behavior seems to be working as designed. Legacy BIOS Option ROM implements logical block addressing support only up to 2TB.
> > The option ROM will respond with 2TB as the size when queried by INT13h function 48h. For booting from volumes > 2TB, UEFI is needed.
>
> So, just confirming, Dell doesn't support > 2TB offsets even using the
> extended 64-bit offset from service 48h? I just want to confirm that
> is a support limitation from Dell, I've tested another vendor and that
> works in their machine, I could address > 2TB devices.
>
> In case this is unsupported by Dell, do you have an official
> documentation I can refer, to our customer?
> Thanks again,
>
> Guilherme
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

