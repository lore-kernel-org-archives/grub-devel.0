Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lA1s5-0007fM-Aq
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2021 21:38:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lA1s4-0007fF-4K
 for grub-devel@gnu.org; Wed, 10 Feb 2021 21:38:20 -0500
Received: from mail-qv1-xf33.google.com ([2607:f8b0:4864:20::f33]:40937)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1lA1s0-00034h-RI
 for grub-devel@gnu.org; Wed, 10 Feb 2021 21:38:19 -0500
Received: by mail-qv1-xf33.google.com with SMTP id v19so1932934qvl.7
 for <grub-devel@gnu.org>; Wed, 10 Feb 2021 18:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=U9Js9PwTObC6FriPmWFcBQSRAe5eZD3o6EgmvFO3Fsw=;
 b=l6oV0Q2wtW6AqdoFgZBtBE2LHlMwqhKMCIxMb2uTgGihtMs/zcxB8J61b6dmEc/S4R
 OO8RttBYmdeSW919AZe5K2uYj8BOI+oRI6Ry5yZQNbT3RU9s27fLiO/j404a6N/ckaT9
 ORP4tK0QCBvmTNljmLyaNXsX8obq6ugAZ5KGfC/xY8M62Wcoe9h5Y+oZcc3thSC2OwRg
 EUYcxGKx9qxHiwniGlWM3VJdEX1mGnO6ra3MW1ntpbru7W8z87Xp9bAnpE2QSYgqSsxq
 YdLNEELM9fLTqvujgKHSSlLWdRIbAMTp2T8OWjQiKBYK8UIuGXYiuhBl6usn9HW/QzL4
 FlSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=U9Js9PwTObC6FriPmWFcBQSRAe5eZD3o6EgmvFO3Fsw=;
 b=Pnypn+sv8825H+NEp3vRYK182vOAk3AM8cGIhuhoEPeohNQjZQYyNokM1sqlB7EFjC
 Ig2R49mcjsvfPyTVys+8RXBD8Xq1f+wZKl/fpX8/Z49xWSYYc22MUMCcwtrInlRN9YHK
 zaDvffUvMNJX6XzwxCJHM0a4UooekvDx7yFA6zVxBI+NSyrEz9O7qSVcBSVuEWw+scmF
 9utWlPaRuRkSS8cWR0pILV30NPqtWKtCuMTiONc61qhCT1adBCWAOiMOoTaJZvuvSlo/
 HDb1kNKDqrOaVacf0ucEhvGHfD+4jj0L4F2jRHlnH3NW5VpWLTZrIBoCrfGW2xTQvA1L
 +eFA==
X-Gm-Message-State: AOAM532LgTMvyVCRvrDbQVtuYWqM5zKTzsiScwYLAXqSUSVMJuBds6NF
 6/5SE7CSIHZklPzm9V4HGZqFbltY11Sfaw==
X-Google-Smtp-Source: ABdhPJzXAiwMfrDFOF3u/jFVTUpyhPo3awoqJ9hvsoHWlsjzUK+x0+eyzRPSYGgp435WvqXPM5qHWQ==
X-Received: by 2002:ad4:4209:: with SMTP id k9mr6015868qvp.8.1613011095437;
 Wed, 10 Feb 2021 18:38:15 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id n67sm2948250qkb.35.2021.02.10.18.38.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 10 Feb 2021 18:38:15 -0800 (PST)
Date: Wed, 10 Feb 2021 20:38:12 -0600
From: Glenn Washburn <development@efficientek.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Collecting GRUB 2.06 test results
Message-ID: <20210210203812.6e2e822a@crass-HP-ZBook-15-G2>
In-Reply-To: <ccb3a680-4f7b-2cca-f55e-95405e9243ce@physik.fu-berlin.de>
References: <8e104d39-daca-9e8f-a47a-124ed7e47085@physik.fu-berlin.de>
 <50631906-0e1a-7651-59db-f1c3c5b00cb2@physik.fu-berlin.de>
 <20210210132159.0d75a82a@crass-HP-ZBook-15-G2>
 <d593c97c-2192-d2e9-9a1a-b02f6bcfec7c@physik.fu-berlin.de>
 <20210210175700.6adffd52@crass-HP-ZBook-15-G2>
 <ccb3a680-4f7b-2cca-f55e-95405e9243ce@physik.fu-berlin.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::f33;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf33.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 11 Feb 2021 02:38:20 -0000

On Thu, 11 Feb 2021 01:18:38 +0100
John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de> wrote:

> Hi Glenn!
> 
> On 2/11/21 12:57 AM, Glenn Washburn wrote:
> > Ok, I'm glad you're running the tests on native hardware and in that
> > case I'm not surprised most of the qemu tests aren't running
> > because I assume that qemu is not on most of the non x86 platforms.
> > Perhaps we should have the tests show as SKIPPED when the
> > appropriate qemu binary can not be found.
> 
> OK. I wasn't aware of that.

Looks like I might have been wrong about my assumption that qemu is not
on our other supported architectures. If I'm reading this table
correctly, https://wiki.qemu.org/Documentation/Platforms, it looks like
qemu should be able to virtualize any supported platform for arm,
arm64, mips, powerpc, and sparc. I would guess that debian does build
all the supported qemu architectures for those platforms. That way you
could say run the make check tests on a powerpc host for the arm64
target. This would be a way of testing that GRUB cross-compiled on
powerpc for arm64 could in fact boot on an arm64 machine, and more
generally testing every host + target combinations that we support.

> >>> I'd like to note that it appears that these tests do not perform
> >>> most of the various filesystem tests.
> >>
> >> I ran the tests with "make check" (or "make test"), I did not make
> >> any modifications. If some tests were not run that's because GRUB
> >> does not enable them on the target in question.
> > 
> > That's technically true, but not the whole story. GRUB is not
> > enabling the filesystem tests because you don't have your target
> > environment setup such that the tests will be enabled. The
> > filesystem tests require filesystem tools (eg. e2fsprogs for ext*
> > fs tests). You might try installing the prerequisites needed by the
> > tests, and then seeing if they run.
> 
> I can re-run them with the fsprogs installed. Does that just concern
> e2fsprogs or other filesystems as well?

There's a lot more than e2fsprogs to get all the filesystems being
tested. I'm putting the final touches on a CI system I've made for GRUB
and here's the list of ubuntu packages I install for running the tests.
I think they should be the same for debian.

qemu-system
ovmf
openbios-ppc
openbios-sparc
wamerican
xorriso
locales
language-pack-en
mtools
tar
cpio
gzip
lzop
xz-utils
parted
util-linux
squashfs-tools
zfsutils-linux
dosfstools
exfat-utils
ntfs-3g
e2fsprogs
btrfs-progs
xfsprogs
hfsprogs
jfsutils
reiserfsprogs
udftools
nilfs-tools
f2fs-tools
genromfs
attr

> >> You can see that by looking at the configure.ac. It's basically all
> >> targets that build more than just the utilities.
> > 
> > Great, that's what I was thinking. I notice that it appears you're
> > not testing every supported target, just one target from each
> > architecture. For instance, you're not testing and i386 build of
> > the ieee1275 or efi platforms. 
> 
> Well, if ieee1275 or efi should be tested on i386, I think the
> testsuite should enable these tests by default. Although I'm not sure
> there is x86 hardware which uses OpenFirmware, is there?

GRUB is built for a particular target, which is an architecture,
platform combination. The test suite only runs for the built target. So
if you're not building for multiple targets on the same architecture,
then you're not testing all targets for that architecture. I'm not
familiar with the hardware of most of the targets GRUB supports, but I
do believe that i386-ieee1275 is supported.

> > Since you're not using qemu on the non-x86 platforms, I'm not sure
> > if testing the various platforms of other architectures would be
> > worth while (eg. arm-coreboot and arm-efi). Perhaps someone more
> > knowledgeable than I can weight in.
> 
> I can also test with QEMU installed if desired for certain
> architectures.

I think that would make for better quality test output. On ubuntu I
install qemu-system and get all the right binaries.

> Maybe you could make a list of target/architecture combinations you
> want me to test.

Take a look at the .travis.yml file in the matrix section. You'll see
the variable GRUB_TARGETS defined multiple times, once for each
architecture. GRUB_TARGETS is itself a list of targets. I believe, we
should ideally testing all those targets. In practice, I've had a hard
time getting quite a few of them to work (tests to run properly),
including i386-ieee1275 (haven't found a build of open firmware for
i386 qemu). 

Glenn

