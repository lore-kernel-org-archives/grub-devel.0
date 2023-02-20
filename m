Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pU77q-0007RG-LP
	for mharc-grub-devel@gnu.org; Mon, 20 Feb 2023 09:26:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pU77p-0007R4-4u
 for grub-devel@gnu.org; Mon, 20 Feb 2023 09:26:41 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pU77m-0006jF-94
 for grub-devel@gnu.org; Mon, 20 Feb 2023 09:26:40 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95)
 for grub-devel@gnu.org with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pU77j-001ZoY-Tf; Mon, 20 Feb 2023 15:26:35 +0100
Received: from dynamic-078-055-176-039.78.55.pool.telefonica.de
 ([78.55.176.39] helo=[192.168.1.11])
 by inpost2.zedat.fu-berlin.de (Exim 4.95)
 for grub-devel@gnu.org with esmtpsa (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1pU77j-000W70-NN; Mon, 20 Feb 2023 15:26:35 +0100
Message-ID: <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
Subject: Re: Running bootstrap script fails on Debian unstable
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Date: Mon, 20 Feb 2023 15:26:35 +0100
In-Reply-To: <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 78.55.176.39
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_MED=-2.3,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 20 Feb 2023 14:26:41 -0000

Hi Mihai!

On Mon, 2023-02-20 at 15:01 +0100, Mihai Moldovan wrote:
> * On 2/20/23 10:28, John Paul Adrian Glaubitz wrote:
> > I wanted to start the current GRUB master branch on various architectur=
es and it
> > turns out that the bootstrap script currently fails on Debian unstable =
due to
> > the autoconf syntax changes:
> >=20
> > running: AUTOPOINT=3Dtrue LIBTOOLIZE=3Dtrue autoreconf --verbose --inst=
all --force -I m4  --no-recursive
> > [...]
> > autoreconf: running: /usr/bin/autoconf --include=3Dm4 --force
> > configure.ac:429: error: possibly undefined macro: AC_CHECK_HEADERS
> >       If this token and others are legitimate, please use m4_pattern_al=
low.
> >       See the Autoconf documentation.
> > configure.ac:520: error: possibly undefined macro: AC_LINK_IFELSE
> > configure.ac:1631: error: possibly undefined macro: AC_LANG_CALL
> > autoreconf: error: /usr/bin/autoconf failed with exit status: 1
> > ./bootstrap: autoreconf failed
> >=20
> > Does anyone know how to address this issue?
>=20
> Nothing that would immediately stick out. How is this invoked? Are you us=
ing
> sbuild to build the package in an automatic fashion, maybe even via build=
d?

No. I am using a clean Debian unstable environment created with schroot wit=
h the
necessary build dependencies installed to perform a manual build.

> Can you reproduce it locally (but still in a clean chroot, like via passi=
ng
> --anything-failed-commands=3D'%SBUILD_SHELL' to the sbuild call and havin=
g an
> interactive shell) to easily debug this?

I'm performing a manual, local build.

> AC_CHECK_HEADERS should be defined in /usr/share/autoconf/autoconf/header=
s.m4
> (and additionally in the frozen m4 file at
> /usr/share/autoconf/autoconf/autoconf.m4f , but I've never really grasped=
 the
> concept of frozen m4 files) and AC_LINK_IFELSE in
> /usr/share/autoconf/autoconf/lang.m4 .
>=20
> These are standard macros, so if autoconf cannot find them, something rea=
lly
> weird must be going on. You'll probably have to strace autoreconf to figu=
re out
> what it's reading. Unfortunately, debugging autotools is a nightmare.

Well, autoconf was changed in incompatible ways with version 2.70 and I ass=
ume that
this is the problem. See for example [1].

Adrian

> [1] https://lwn.net/Articles/839395/

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

