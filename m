Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RQxwh-0000ik-M1
	for mharc-grub-devel@gnu.org; Thu, 17 Nov 2011 04:07:47 -0500
Received: from eggs.gnu.org ([140.186.70.92]:41533)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1RQxwc-0000eK-4d
	for grub-devel@gnu.org; Thu, 17 Nov 2011 04:07:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1RQxwW-0004Ui-FA
	for grub-devel@gnu.org; Thu, 17 Nov 2011 04:07:42 -0500
Received: from solo.fdn.fr ([80.67.169.19]:58461)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1RQxwW-0004UZ-5j
	for grub-devel@gnu.org; Thu, 17 Nov 2011 04:07:36 -0500
Received: from type.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTPS id 972BC443FF;
	Thu, 17 Nov 2011 10:07:34 +0100 (CET)
Received: from samy by type.ipv6 with local (Exim 4.77)
	(envelope-from <samuel.thibault@ens-lyon.org>)
	id 1RQxwO-0002G4-UJ; Thu, 17 Nov 2011 10:07:28 +0100
Date: Thu, 17 Nov 2011 10:07:28 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: [Grub2] Xen branches
Message-ID: <20111117090728.GX4275@type.famille.thibault.fr>
Mail-Followup-To: Samuel Thibault <samuel.thibault@ens-lyon.org>,
	Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>, 
	The development of GRUB 2 <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com
References: <4EC45B57.80602@gmail.com>
	<20111117005949.GR4275@type.famille.thibault.fr>
	<4EC4681E.1070104@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4EC4681E.1070104@gmail.com>
User-Agent: Mutt/1.5.21+34 (58baf7c9f32f) (2010-12-30)
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 80.67.169.19
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com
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
X-List-Received-Date: Thu, 17 Nov 2011 09:07:46 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Thu 17 Nov 2011 02:49:18 +=
0100, a =C3=A9crit :
> On 17.11.2011 01:59, Samuel Thibault wrote:
> > Nice!
> Thanks.
> > Vladimir '=CF=86-coder/phcoder' Serbinenko, le Thu 17 Nov 2011 01:54:=
47 +0100, a =C3=A9crit :
> >> -network
> >> -disks
> > It can be useful to just re-use the drivers from Mini-OS, but you may
> > want to reimplement them.
> >
> They don't seem to be difficult to implement judging from the spec.

Well, the evil lies in the details :)

> On the other hand making MiniOS building system work nicely with ours
> sounds like hell.

Probably, indeed. Grub1 was not too hard because its building system was
quite simple.

> >> -loaders
> > I strongly recommend to re-use libxc's code, and use my kexec code to
> > actually switch from within the PV domain.
> >
> I'm not that far yet. But I've seen kexec call and I suppose it can be
> used pretty straighforwardely.

Ok.

Samuel

