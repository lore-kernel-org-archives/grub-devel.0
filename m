Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUPQO-0004Wv-PP
	for mharc-grub-devel@gnu.org; Tue, 21 Feb 2023 04:59:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pUPQN-0004Wn-By
 for grub-devel@gnu.org; Tue, 21 Feb 2023 04:59:03 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pUPQL-0008LF-3o
 for grub-devel@gnu.org; Tue, 21 Feb 2023 04:59:03 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.95)
 for grub-devel@gnu.org with esmtps (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1pUPPz-002Eoc-Ig; Tue, 21 Feb 2023 10:58:39 +0100
Received: from tmo-082-88.customers.d1-online.com ([80.187.82.88]
 helo=[IPv6:2a01:598:b9a2:3fca:fe76:4b76:93a9:5dda])
 by inpost2.zedat.fu-berlin.de (Exim 4.95)
 for grub-devel@gnu.org with esmtpsa (TLS1.3)
 tls TLS_AES_256_GCM_SHA384
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1pUPPz-0039Kz-5y; Tue, 21 Feb 2023 10:58:39 +0100
Message-ID: <5f32a88d7994c228c2b024f41426a2b74be8c74e.camel@physik.fu-berlin.de>
Subject: Re: Running bootstrap script fails on Debian unstable
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: grub-devel@gnu.org
Date: Tue, 21 Feb 2023 10:58:38 +0100
In-Reply-To: <20230220212948.62907269@crass-HP-ZBook-15-G2>
References: <f66182718e428603039400756f5a98bd80f4b2c4.camel@physik.fu-berlin.de>
 <7a3073b5-387b-0ea7-704f-4fa1d9b65a79@ionic.de>
 <681a6034eae9d1c4ff74b70c4100bbc626ad3def.camel@physik.fu-berlin.de>
 <20230220113453.622a1347@crass-HP-ZBook-15-G2>
 <fac2829e44f223253138fe515aa7f04a6fa696b2.camel@physik.fu-berlin.de>
 <20230220212948.62907269@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.46.4 
MIME-Version: 1.0
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 80.187.82.88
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
X-List-Received-Date: Tue, 21 Feb 2023 09:59:03 -0000

Hi Glenn!

On Mon, 2023-02-20 at 21:29 -0600, Glenn Washburn wrote:
> It looks like the debian build log[1] for sid has the same messages, up
> to here. The package goes on to build successfully.

Yes, but the Debian build does not seem to run the bootstrap script which
is probably why the problem doesn't show there.

> > configure.ac:423: error: possibly undefined macro: AC_CHECK_HEADERS
> >       If this token and others are legitimate, please use
> > m4_pattern_allow. See the Autoconf documentation.
> > configure.ac:514: error: possibly undefined macro: AC_LINK_IFELSE
> > configure.ac:1608: error: possibly undefined macro: AC_LANG_CALL
> > autoreconf: error: /usr/bin/autoconf failed with exit status: 1
> > ./bootstrap: autoreconf failed
>=20
> Do you have installed all the packages that are installed in that build
> log? Are you applying all the patches or just building from 2.06 git?

Building from git, no patches applied. Will try openSUSE Tumbelweed later t=
oday.

Adrian

--=20
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer
`. `'   Physicist
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913

