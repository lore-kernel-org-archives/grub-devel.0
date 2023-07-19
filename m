Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qM08x-00077y-Ej
	for mharc-grub-devel@gnu.org; Wed, 19 Jul 2023 01:54:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qM08t-00077T-If
 for grub-devel@gnu.org; Wed, 19 Jul 2023 01:54:31 -0400
Received: from mail-lj1-x22f.google.com ([2a00:1450:4864:20::22f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xxc3ncoredxx@gmail.com>)
 id 1qM08q-0007mG-R8
 for grub-devel@gnu.org; Wed, 19 Jul 2023 01:54:30 -0400
Received: by mail-lj1-x22f.google.com with SMTP id
 38308e7fff4ca-2b6f97c7115so96539711fa.2
 for <grub-devel@gnu.org>; Tue, 18 Jul 2023 22:54:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689746065; x=1690350865;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date:from:to:cc
 :subject:date:message-id:reply-to;
 bh=XaydWIm0hhqTY/Vmz0/+iBC3BzlZqHchRCXW+wLkaPw=;
 b=NQGH8BXgcBCByRIZj7nyhqxEvP5Neuli2iVIsFmqqD2SBC4iSlUnythMaMYEKfI3t9
 mAQQehJU3PeOQzt9hm89WWzHSgmDp8HL+8M8REkw+R9GAnLfOYs6SEgY2RIPb++Zfnds
 1pvpvrW7l+8Cm9R3TJQzBaUvG2ltdGDcQPaiD9prggdY+Mt/NEtZrMCSP8ISjmQoiuYC
 gGir2YMr1zM0RAfyihEffzGOoJ7EtokAjb30qwB24uT9KaL76QGuSwAxQqxRLDtv8AVZ
 VF1zU/fQ477LU4NaEfd8ZAruPSAm97MXY/e4W2gm0V3liUi5fT/dCnOs/gtp1e89CwnO
 EhJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689746065; x=1690350865;
 h=in-reply-to:content-disposition:mime-version:references
 :mail-followup-to:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=XaydWIm0hhqTY/Vmz0/+iBC3BzlZqHchRCXW+wLkaPw=;
 b=AyJg6Zjc+sMk/vmZkzTxpXfSxQTJFE6ZZgSglHNons1pA81m+SK4dnqsD26h8YlAtf
 Tqjt3NIEfHTpTBNCUyNmQsI78k6nJcrlnOxtH8GQrgHXq+28jzGAzEwFJ7v7RDh60j/Q
 N5SatF/Lftb7aBkJDSqaeU1CWhXmE1yJ/Va1VgkxKrhk3seBE/zCpY0+XYW5NGArXwF2
 Qox5d5KHlvwbS6pFh6IcUvG/1Pd/8JALURplkHZ/1NrANdFIyvgCANwakDY9WSttPyzo
 T/LhVBzSdcF6zfWi3ea6Gog56O7DTtjA6joTgp+Ey4gIQ/PPATBMlT7ivjRz17JeLrWk
 vnFg==
X-Gm-Message-State: ABy/qLal4agR7PotdeiqBuv/OFbqLvDokS7gk68ubETVjPtG4gCpCXvZ
 W7Xz2LrQoGKYPAtVOWAd5bKuvT0ARo0=
X-Google-Smtp-Source: APBJJlHvtN7SKasECfqgHDyQ9kxjp1p0YShoY9uJ+zJD+Oe1amkkJ3/lnYBqEXgG/Ps2MIHrDMKfxg==
X-Received: by 2002:a2e:9d4b:0:b0:2b9:4811:2b6 with SMTP id
 y11-20020a2e9d4b000000b002b9481102b6mr4171298ljj.48.1689746065131; 
 Tue, 18 Jul 2023 22:54:25 -0700 (PDT)
Received: from dj3ntoo (140.sub-75-226-201.myvzw.com. [75.226.201.140])
 by smtp.gmail.com with ESMTPSA id
 o21-20020a17090637d500b0098e025cda3bsm1848232ejc.141.2023.07.18.22.54.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 18 Jul 2023 22:54:24 -0700 (PDT)
Date: Wed, 19 Jul 2023 00:54:19 -0500
From: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
To: Glenn Washburn <development@efficientek.com>
Cc: Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
Subject: Re: backtrace command broken on x86_64-efi in QEMU
Message-ID: <ZLd6iyHNFBMMAFxW@dj3ntoo>
Mail-Followup-To: Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <dkiper@net-space.pl>, grub-devel@gnu.org
References: <20230717160709.768f2396@crass-HP-ZBook-15-G2>
 <ZLYSy-wm6qhKFgCy@dj3ntoo>
 <20230718163044.50cf52af@crass-HP-ZBook-15-G2>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature"; boundary="/xkotsKVD7U2KwQg"
Content-Disposition: inline
In-Reply-To: <20230718163044.50cf52af@crass-HP-ZBook-15-G2>
Received-SPF: pass client-ip=2a00:1450:4864:20::22f;
 envelope-from=xxc3ncoredxx@gmail.com; helo=mail-lj1-x22f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 19 Jul 2023 05:54:32 -0000


--/xkotsKVD7U2KwQg
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Jul 18, 2023 at 16:30:44 -0500, Glenn Washburn wrote:
> On Mon, 17 Jul 2023 23:19:23 -0500
> Oskari Pirhonen <xxc3ncoredxx@gmail.com> wrote:
>=20
> > On Mon, Jul 17, 2023 at 16:07:09 -0500, Glenn Washburn wrote:
> > > I haven't run this on real hardware, but I would guess it would exhib=
it
> > > the same behavior. Here's the output I get:
> > >=20
> > > grub> insmod backtrace
> > > grub> backtrace
> > > 0x41: 0x0 (0x0,0x0,0x0)
> > > Invalid stack frame at 0x41 (0xc00002)
> > >=20
> >=20
> > I rebooted into the GRUB console on my machine and ran the same set of
> > commands. It seems to just hang. I left it for about 10 minutes before I
> > force rebooted.
>=20
> Thanks for verifying this on real hardware. To be clear, you get no
> output and it just hangs, or you get the output above and then it
> hangs?
>=20

Correct, no output.

> It doesn't hang in QEMU (maybe just by chance). I initially thought this
> was partially related to this code not taking stack smashing
> instrumentation into account. But it doesn't look like GCC is
> instrumenting any of those module functions, and I got similar behavior
> when built without stack smashing support. I think the root issue as
> I'm seeing it is that %rbp is being used by GCC as a general register,
> not as the base pointer for a frame, but this code assumes it does.
>=20
> I'm guessing that for you grub_backtrace_pointer() was called with a
> NULL argument (%rbp was 0) or something else random that caused a
> read fault which is not handled by GRUB.
>=20

That was my hunch as well when I looked at the backtrace.c. Didn't think
about GCC maybe using it for itself, but I did figure it was probably
getting messed up somehow.

> >=20
> > Running 2.12~rc1 on x86_64-efi installed through Gentoo.
>=20
> Out of curiosity, what configure options is Gentoo building GRUB with?
>=20

This is what it seems to be:

/var/tmp/portage/sys-boot/grub-2.12_rc1-r1/work/grub-2.12~rc1/configure
    --prefix=3D/usr
    --build=3Dx86_64-pc-linux-gnu
    --host=3Dx86_64-pc-linux-gnu
    --mandir=3D/usr/share/man
    --infodir=3D/usr/share/info
    --datadir=3D/usr/share
    --sysconfdir=3D/etc
    --localstatedir=3D/var/lib
    --disable-dependency-tracking
    --disable-silent-rules
    --docdir=3D/usr/share/doc/grub-2.12_rc1-r1
    --htmldir=3D/usr/share/doc/grub-2.12_rc1-r1/html
    --disable-werror
    --program-prefix=3D
    --libdir=3D/usr/lib
    --disable-device-mapper
    --disable-grub-mount
    --enable-nls
    --enable-grub-themes
    --disable-grub-mkfont
    --disable-libzfs
    --disable-grub-emu-sdl
    --with-platform=3Defi
    --disable-efiemu

Similar for i386-pc (it gets built for both by default). Some of the
options are set based on USE flags.

For some additional reading, you can find the `emerge --info` output for
GRUB [1], the ebuild itself [2], and the build.log (only the configure
stage) [3] linked below.

In the build.log, feel free to ignore any mention of "Connection
refused". That is simply due to the Portage job server not being
accessible because this was done manually and not as part of a normal
package installation.

- Oskari

[1]: https://gist.github.com/xxc3nsoredxx/af58c17e392d4bcbfb2aee6fc501ee3d
[2]: https://gitweb.gentoo.org/repo/gentoo.git/tree/sys-boot/grub/grub-2.12=
_rc1-r1.ebuild?id=3D71cf29063b3a3fb9d7b548d7ed50d62f1e8845a5
[3]: https://gist.github.com/xxc3nsoredxx/db543d21e9c6bdf666bc58ab4215c59c

--/xkotsKVD7U2KwQg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYIAB0WIQQfOU+JeXjo4uxN6vCp8he9GGIfEQUCZLd6hgAKCRCp8he9GGIf
ESa0AQDxn0tVbeMJJK0PJQ0e7GX3sJ2GDJcoiPyiQTxNz5fymgD+I18HDQIxqX/3
VOteRP9bcy68rzeqnBy1lyRyoIw0igg=
=ceIx
-----END PGP SIGNATURE-----

--/xkotsKVD7U2KwQg--

