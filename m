Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pHtIa-0000e8-8X
	for mharc-grub-devel@gnu.org; Tue, 17 Jan 2023 16:15:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1pHtIY-0000do-7t
 for grub-devel@gnu.org; Tue, 17 Jan 2023 16:15:14 -0500
Received: from woodpecker.gentoo.org ([140.211.166.183] helo=smtp.gentoo.org)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_CHACHA20_POLY1305:256)
 (Exim 4.90_1) (envelope-from <floppym@gentoo.org>)
 id 1pHtIW-0007yo-9X
 for grub-devel@gnu.org; Tue, 17 Jan 2023 16:15:13 -0500
Received: by mail-yw1-f179.google.com with SMTP id
 00721157ae682-4e9adf3673aso104773977b3.10
 for <grub-devel@gnu.org>; Tue, 17 Jan 2023 13:15:09 -0800 (PST)
X-Gm-Message-State: AFqh2kp0UOL3V0nkaPe022g0vRpBTvkastHDLZkDkE8+mxl22dEIX2Uv
 Y+k/YYg3zOUSXxaNuKrcfPzqhCh6zdJMTWwchKI=
X-Google-Smtp-Source: AMrXdXsn10Gm5vEHsv+vEikTaMzHwNZF9K0150mXLGpk3TNbfhgPJYpsPjqc5tCWYIA+9Z6GYxSUGn0wVyFlH3NCUAo=
X-Received: by 2002:a81:d346:0:b0:4dd:d43e:3c8c with SMTP id
 d6-20020a81d346000000b004ddd43e3c8cmr618181ywl.206.1673990107281; Tue, 17 Jan
 2023 13:15:07 -0800 (PST)
MIME-Version: 1.0
References: <CAHfWF5=Y1e177DfkD4X2dmdynng=uigeFAxS=crsoJf5YDpk9w@mail.gmail.com>
 <20230117175052.5ppm2m3r2vilcplv@tomti.i.net-space.pl>
In-Reply-To: <20230117175052.5ppm2m3r2vilcplv@tomti.i.net-space.pl>
From: Mike Gilbert <floppym@gentoo.org>
Date: Tue, 17 Jan 2023 16:14:56 -0500
X-Gmail-Original-Message-ID: <CAJ0EP40P8t2AnXPhh1OOGAeusufT-HNJPS2Km3XXZCAyochc3g@mail.gmail.com>
Message-ID: <CAJ0EP40P8t2AnXPhh1OOGAeusufT-HNJPS2Km3XXZCAyochc3g@mail.gmail.com>
Subject: Re: clang appends an extra string to Grub2 making it not work with
 MBR systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: immoloism@googlemail.com
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=140.211.166.183; envelope-from=floppym@gentoo.org;
 helo=smtp.gentoo.org
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Tue, 17 Jan 2023 21:15:14 -0000

On Tue, Jan 17, 2023 at 12:50 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Tue, Jan 03, 2023 at 01:15:46AM +0000, Immolo via Grub-devel wrote:
> > Using Gentoo with clang on a MBR system I have come across an extra string the
> > content /lib/ld-linux.so.2 is being added to /usr/lib/grub/i386-pc/diskboot.img
> > and /usr/lib/grub/i386-pc/boot.img taking it over 512 bytes meaning it can't be
> > used on a MBR system.
> > You can use truncate to remove the extra string then it will install and boot
> > correctly but I am highlighting this here in hopes of a better fix.
> > Steps to reproduce in Gentoo:
> >    1. Use a clang stage3 on a MBR system.
> >    2. emerge -va sys-boot/grub
> >    3. grub-install /dev/sda
> > Error:
> > Installing for i386-pc platform.
> > grub-install: error: diskboot.img size must be 512 bytes.
> > Workaround:
> > 1. truncate -s 512 /usr/lib/grub/i386-pc/diskboot.img
> > 2. truncate -s 512 /usr/lib/grub/i386-pc/boot.img
> > 3. grub-install /dev/sda
> > I'm not really sure what files I can attach to help debugging this one but if
> > you can think of any please ask for them.
>
> It looks we will have a fix for this soon [1]...
>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00085.html

I applied the fix in Gentoo earlier today.

https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=c382388940b194bf1a8bb1c4392394a699108165

