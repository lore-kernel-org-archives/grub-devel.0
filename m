Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pGfKB-0002y5-5r
	for mharc-grub-devel@gnu.org; Sat, 14 Jan 2023 07:07:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pGfK9-0002xk-SF
 for grub-devel@gnu.org; Sat, 14 Jan 2023 07:07:49 -0500
Received: from mail-4323.proton.ch ([185.70.43.23])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <maxim@fomin.one>) id 1pGfK5-0004pe-NI
 for grub-devel@gnu.org; Sat, 14 Jan 2023 07:07:49 -0500
Date: Sat, 14 Jan 2023 12:07:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fomin.one;
 s=protonmail2; t=1673698050; x=1673957250;
 bh=E/4l/PpnxUihBd6y0HHmngNPG9H7bCAa8Dbj1dcPwGw=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=HXXsdGe6Zdcoan9zxlw8QAO2PiW/MrTYI88f4Na9ZRMF/KwlbP0P2lV/KII9+mPTx
 v0QyvTwxszG6ym72X6Xzi03xvOL1zueVBrRr2lUbLCxEO1Mn71m77lMdAKG/Gyk3wp
 bpSb8PJJNoh52SMwbajpEv1lbArcMpLXhHbnQuWnlaB+oBMx/r7M9YML5gQ+d8/MAc
 OwQiJMT7ks7W5yjp2EzPssa1A2xMn+/kzoBq0ZsyMOtkTH2cySAY84jTWlEy7zPmbf
 HkrQ8cledI9mCgB0mWf7sIvt3Hocvr5dRVQhO1tUy/BGiry1RaiHu/zZ33mr6JpA6E
 4+RNDC8IkIVhw==
To: development@efficientek.com
From: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "dkiper@net-space.pl" <dkiper@net-space.pl>
Subject: Re: [PATCH v8 1/1] plainmount: Support plain encryption mode
Message-ID: <RfLoad4TFBGiMUHVq0rP9QInvQXtzRe48YcIQapnbQVkeVi3XJ-lxXLmpgmg6LVB1dPzkClq8KzfX8VAG1D5VLw7mYOD6AQPVtAHvPBpyaI=@fomin.one>
In-Reply-To: <20230110121953.1bee258e@crass-HP-ZBook-15-G2>
References: <Pian8HpJegzocpJKHjWe98E1W8p1DlME3xI7znFsEdSHczFuhwxc9MpDvocwBzn7F1mFW0D2Lz3ak_Udhq7zguuw2CJ_Ntgy9Z6pVVCW7fY=@fomin.one>
 <20221201150046.093d61f4@crass-HP-ZBook-15-G2>
 <3fIZJQVSGi0Q_eyZ7CvJppLpelCcx9lgm1OeHzGjU2Va9mdeCH-J9TXdebbdgE7PN4s_qDesWKgbXHItgrnT6_HlhUvRt_wYtYEDgnmvjsY=@fomin.one>
 <20221223195447.2c340af9@crass-HP-ZBook-15-G2>
 <20221223200933.3deeaf81@crass-HP-ZBook-15-G2>
 <0Qcs75cDPyZfsiuxG6njat8bl8S2RLSEPOyQNBGr3vGUBziWT8GCHRUMp9nrKqqR2J9ThXBQys_UQ21Zkm61j2RNO1fDJp_LttHDm2eqjfI=@fomin.one>
 <20230110121953.1bee258e@crass-HP-ZBook-15-G2>
Feedback-ID: 10594471:user:proton
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.43.23; envelope-from=maxim@fomin.one;
 helo=mail-4323.proton.ch
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Sat, 14 Jan 2023 12:07:50 -0000

------- Original Message -------
On Tuesday, January 10th, 2023 at 6:19 PM, Glenn Washburn <development@effi=
cientek.com> wrote:
>
> On Wed, 28 Dec 2022 18:05:11 +0000
> Maxim Fomin maxim@fomin.one wrote:
>
> > ------- Original Message -------
> > On Saturday, December 24th, 2022 at 2:09 AM, Glenn Washburn
> > development@efficientek.com wrote:
> >
> > > On Fri, 23 Dec 2022 19:54:47 -0600
> > > Glenn Washburn development@efficientek.com wrote:
> > >
> > > > On Fri, 02 Dec 2022 17:11:23 +0000
> > > > Maxim Fomin maxim@fomin.one wrote:
> > > >
> > > > > ------- Original Message -------
> > > > > On Friday, December 2nd, 2022 at 0:00, Glenn Washburn
> > > > > development@efficientek.com wrote:
> > > > >
> > > > > > I'm now compiling this patch and found a few compile issues
> > > > > > below. You're compile testing this right?
> > > > >
> > > > > First versions of the patch were tested in pure grub src
> > > > > directory. Later I switched to directly making and installing
> > > > > GRUB package for my distro using its source script syntax. It
> > > > > seems this process was affected by environment options which
> > > > > hided these errors/warnings.
> > > > >
> > > > > I test the patch on my two old laptops - one with UEFI BIOS
> > > > > (x86_64-efi) and one is pre-UEFI (i386-pc). I was compiling
> > > > > i386-pc target too, because otherwise the second laptop was
> > > > > unbootable. During i386-pc compilation I noticed some warnings
> > > > > related to 'PRIuGRUB_XXX' macros which were absent during efi
> > > > > target compilation. I noticed that there are similar warnings
> > > > > in other modules and decided that there are issues with
> > > > > 'PRIuGRUB_XXX' macros at i386-pc platform at global level. In
> > > > > any case, these issues didn't cause compilation fail in my
> > > > > working environment because I would not be able to compile and
> > > > > boot pre-UEFI lap. Do you use -Werror?
> > > >
> > > > I didn't see this until just now. In case you're still
> > > > interested, no I don't use -Werror or any special compiler flags.
> > > > And I'm using gcc version 10.2.1 from a Debian 11 container.
> > >
> > > Correction, -Werror is being used. Perhaps that's a default compiler
> > > flag on Debian systems.
> > >
> > > Glenn
> >
> > This explains why you have found these issues. However, it does not
> > explain how you can compile grub with -Werror because currently there
> > are following warnings in x86_64-efi mode:
> > grub-core/lib/libgcrypt-grub/mpi/mpi-internal.h:150:24: warning:
> > variable =E2=80=98_ql=E2=80=99 set but not used [-Wunused-but-set-varia=
ble]
> > grub-core/lib/libgcrypt-grub/mpi/mpih-div.c:53:9: warning: variable
> > =E2=80=98dummy=E2=80=99 set but not used [-Wunused-but-set-variable]
>
>
> Ok I looked at this a little more, I'm getting these warnings when
> compiling the speedtest module. They are not being treated as errors.
> By default GRUB will use -Werror when building the target, unless
> --disable-werror is specified. However, the gcc command for the
> speedtest module doesn't have -Werror but a bunch of -W* and does not
> include -Wunused-but-set-variable, which is why the compile doesn't
> error. So it seems that -Werror is being changed to constituent -W*
> options and some -W* are left out in my case (haven't found where this
> happens yet). I'm not setting any CFLAGS that might affect this, are
> you? Since, I've not seen anyone else complaining about it here, I
> suspect this is something odd about your build environment.
>
> What is your build environment? (distro, GCC version)

It has two steps. Firstly I compile GRUB sources in local git folder
to see errors and warnings. Then I make GRUB package for my linux
distro. Until October I was building GRUB package with custom archlinux
PKGBUILD which approximately follows this script:
https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=3Dgrub-luks-keyfile-=
git

CFLAGS in local makepkg.conf were CFLAGS=3D"-march=3Dsandybridge -mtune=3Dg=
eneric
-O2 -pipe -fno-plt -fexceptions -Wp,-D_FORTIFY_SOURCE=3D2 -Wformat -Werror=
=3Dformat-security
-fstack-clash-protection -fcf-protection"

Since October I used a local copy of this gentoo ebuild to build GRUB:
https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/grub/grub-9999.ebui=
ld

CFLAGS in make.conf is set to "-O2 -pipe -march=3Dsandybridge"

In both local scripts src uri was changed from mainstream to local git repo
which hosted plainmount commits. Both scripts enable --disable-Werror
configure option, which means several warnings (including 'libgcrypt-grub/m=
pi/')
were ignored.

gcc -v on current build environment:

Using built-in specs.
COLLECT_GCC=3Dgcc
COLLECT_LTO_WRAPPER=3D/usr/libexec/gcc/x86_64-pc-linux-gnu/12/lto-wrapper
Target: x86_64-pc-linux-gnu
Thread model: posix
Supported LTO compression algorithms: zlib
gcc version 12.2.1 20221231 (Gentoo 12.2.1_p20221231 p8)

> > When I was working with the patch earlier this year I remember having
> > these and several more warnings which prevented me from using
> > -Werror. Back then I have removed the switch and have forgotten about
> > this issue completely.
>
>
> Did you remove the switch by using the --disable-werror configure
> option? If not, how?
>
> Glenn

In my build environment --disable-werror is set in local src folder and
in GRUB package scripts.

It seems I have these mpi warnings because in my build environment some
macros are left undefined which makes variables '_ql' and 'dummy' left
unused. I did not investigate these warnings deeper.

Best regards,
Maxim Fomin

