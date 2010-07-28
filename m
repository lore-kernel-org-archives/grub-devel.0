Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OeDkL-0008Dh-V8
	for mharc-grub-devel@gnu.org; Wed, 28 Jul 2010 17:01:01 -0400
Received: from [140.186.70.92] (port=60088 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OeDkG-0007lg-GZ
	for grub-devel@gnu.org; Wed, 28 Jul 2010 17:01:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeDhp-00083b-3h
	for grub-devel@gnu.org; Wed, 28 Jul 2010 16:58:26 -0400
Received: from solo.fdn.fr ([80.67.169.19]:46197)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1OeDho-000839-UX
	for grub-devel@gnu.org; Wed, 28 Jul 2010 16:58:25 -0400
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 48965254219;
	Wed, 28 Jul 2010 22:58:23 +0200 (CEST)
Received: from samy by const.ipv6 with local (Exim 4.72)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1OeDhl-0003JU-HW; Wed, 28 Jul 2010 22:58:21 +0200
Date: Wed, 28 Jul 2010 22:58:20 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: "Informal discussion between users and developers of BRLTTY."
	<brltty@mielke.cc>
Message-ID: <20100728205820.GC5863@const.famille.thibault.fr>
Mail-Followup-To: "Informal discussion between users and developers of
	BRLTTY." <brltty@mielke.cc>, 
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>
References: <4C4774BF.9060009@gmail.com> <87iq3zqqkl.fsf@x4.delysid.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <87iq3zqqkl.fsf@x4.delysid.org>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [BRLTTY] Fwd: [RFC] GRUB2 and braille support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 28 Jul 2010 21:01:00 -0000

Mario Lang, le Wed 28 Jul 2010 22:50:02 +0200, a =E9crit :
> I guess another approach could be to treat GRUB2 as a platform
> supported by brltty, but I really dont know anything about
> GRUBs support for plugins or externally compiled code...

That was also something I had considered.  One advantage of copying
the code into GRUB is to make sure that it's shipped by default in all
distributions.  With USB autodetection, that'd be a great systematic
progress in GRUB accessibility!

Samuel

