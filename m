Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Qjfel-0005Hu-Ak
	for mharc-grub-devel@gnu.org; Wed, 20 Jul 2011 18:54:19 -0400
Received: from eggs.gnu.org ([140.186.70.92]:37061)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1Qjfei-0005Hl-Vp
	for grub-devel@gnu.org; Wed, 20 Jul 2011 18:54:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1Qjfeg-0007PR-1R
	for grub-devel@gnu.org; Wed, 20 Jul 2011 18:54:16 -0400
Received: from solo.fdn.fr ([80.67.169.19]:35074)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1Qjfef-0007PF-CY
	for grub-devel@gnu.org; Wed, 20 Jul 2011 18:54:13 -0400
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id B27FB442F2;
	Thu, 21 Jul 2011 00:54:11 +0200 (CEST)
Received: from samy by const.ipv6 with local (Exim 4.76)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1Qjfed-0007xo-52; Thu, 21 Jul 2011 00:54:11 +0200
Date: Thu, 21 Jul 2011 00:54:11 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: grub2 claims grub.cfg is out of partition
Message-ID: <20110720225411.GH7303@const.famille.thibault.fr>
References: <1311198605.2740.58.camel@x60> <4E27506F.6040702@gmail.com>
	<1311200227.2740.60.camel@x60>
	<20110720222808.GE7303@const.famille.thibault.fr>
	<4E275757.6010601@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4E275757.6010601@gmail.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 80.67.169.19
Cc: The development of GNU GRUB <grub-devel@gnu.org>, 634799@bugs.debian.org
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
X-List-Received-Date: Wed, 20 Jul 2011 22:54:18 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Thu 21 Jul 2011 00:31:51 +=
0200, a =C3=A9crit :
> On 21.07.2011 00:28, Samuel Thibault wrote:
> > tags 634799 + upstream patch
> > thanks
> >
> > Hello,
> >
> I've looked into it and arrived to the similar conclusion that the
> grub.cfg.new with inode =3D 0 is the problem. However I think no such
> entries should be there in the first place.

Mmm, the following spec seems to say it is valid:

http://www.nongnu.org/ext2-doc/ext2.html#IFDIR-INODE

A value of 0 indicate that the entry is not used.

Samuel

