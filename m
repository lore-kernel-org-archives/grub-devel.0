Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RKAjc-0007lI-AF
	for mharc-grub-devel@gnu.org; Sat, 29 Oct 2011 11:22:12 -0400
Received: from eggs.gnu.org ([140.186.70.92]:38888)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <demetrioussharpe@netscape.net>) id 1RKAjZ-0007l0-EE
	for grub-devel@gnu.org; Sat, 29 Oct 2011 11:22:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <demetrioussharpe@netscape.net>) id 1RKAjY-0007ZV-EV
	for grub-devel@gnu.org; Sat, 29 Oct 2011 11:22:09 -0400
Received: from imr-da01.mx.aol.com ([205.188.105.143]:40236)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <demetrioussharpe@netscape.net>) id 1RKAjY-0007ZE-C4
	for grub-devel@gnu.org; Sat, 29 Oct 2011 11:22:08 -0400
Received: from mtaout-db04.r1000.mx.aol.com (mtaout-db04.r1000.mx.aol.com
	[172.29.51.196])
	by imr-da01.mx.aol.com (8.14.1/8.14.1) with ESMTP id p9TFM3jr029219
	for <grub-devel@gnu.org>; Sat, 29 Oct 2011 11:22:03 -0400
Received: from [192.168.1.102] (cpe-24-242-51-135.hot.res.rr.com
	[24.242.51.135])
	by mtaout-db04.r1000.mx.aol.com (MUA/Third Party Client Interface) with
	ESMTPA id AACC5E000100
	for <grub-devel@gnu.org>; Sat, 29 Oct 2011 11:22:02 -0400 (EDT)
Subject: Re: AFS and BFS removed. Unacceptable license.
References: <4EABC96A.70904@gmail.com>
From: Dee Sharpe <demetrioussharpe@netscape.net>
Content-Type: text/plain;
	charset=utf-8
X-Mailer: iPhone Mail (8L1)
In-Reply-To: <4EABC96A.70904@gmail.com>
Message-Id: <E653F58A-12EE-411D-96D8-B6F033508D5C@netscape.net>
Date: Sat, 29 Oct 2011 10:22:00 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Mime-Version: 1.0 (iPhone Mail 8L1)
x-aol-global-disposition: G
X-AOL-SCOLL-SCORE: 0:2:407546368:93952408  
X-AOL-SCOLL-URL_COUNT: 0  
x-aol-sid: 3039ac1d33c44eac1a1a5a61
X-AOL-IP: 24.242.51.135
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 205.188.105.143
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 29 Oct 2011 15:22:11 -0000

Ok, so I'd assume that the AFS driver needs to be rewritten. Is it absolutel=
y mandatory that copyright be assigned to the FSF?

A. Demetrious Sharpe

It's not a question of why I'm better than you,
it's a question of why you're not as good as me.
The fact that you fail to see the difference between the two, answers both q=
uestions!

Sent from my iPhone4

On Oct 29, 2011, at 4:37 AM, Vladimir '=CF=86-coder/phcoder' Serbinenko<phco=
der@gmail.com> wrote:

> An unfortunate discovery has been done: our AFS code is based on
> fsys_afs.c and afs.h from Syllable GRUB Legacy. The files in question
> are not under FSF copyright, not licence-compatible and it wasn't
> announced what's the code based on when the patch was sent or committed.
> While first one is a minor issue I could grant exception for, the 2
> other ones are fatal. I remind to all of you that a license-incompatible
> can put the whole project in jeopardy and the need of both announcing
> where code came from (refer to your copyright assignment if you have
> one) and proper acknowledgement and traceability. The later is very
> important if the code can come from several possible sources. In this
> case if the code has been based on Haiku's BFS it would have been fine,
> unfortunately it wasn't, without proper traceability it's hard to
> differentiate between such cases.
>=20
> --=20
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>=20
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

