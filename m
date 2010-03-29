Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NwO9Q-0003tg-Mx
	for mharc-grub-devel@gnu.org; Mon, 29 Mar 2010 19:13:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NwO9P-0003st-H9
	for grub-devel@gnu.org; Mon, 29 Mar 2010 19:13:43 -0400
Received: from [140.186.70.92] (port=46585 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwO9N-0003r9-Je
	for grub-devel@gnu.org; Mon, 29 Mar 2010 19:13:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1NwO9M-0007Tq-EP
	for grub-devel@gnu.org; Mon, 29 Mar 2010 19:13:41 -0400
Received: from solo.fdn.fr ([80.67.169.19]:60731)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1NwO9M-0007TA-9o
	for grub-devel@gnu.org; Mon, 29 Mar 2010 19:13:40 -0400
Received: from const.ipv6 (youpi.is-a-geek.org [80.67.176.89])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(Client did not present a certificate)
	by solo.fdn.fr (Postfix) with ESMTP id 3E07C44727
	for <grub-devel@gnu.org>; Tue, 30 Mar 2010 01:13:28 +0200 (CEST)
Received: from samy by const.ipv6 with local (Exim 4.71)
	(envelope-from <samuel.thibault@ens-lyon.org>) id 1NwO98-0005Ud-4n
	for grub-devel@gnu.org; Tue, 30 Mar 2010 01:13:26 +0200
Date: Tue, 30 Mar 2010 01:13:26 +0200
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100329231326.GJ4852@const.famille.thibault.fr>
References: <4BB12C23.6020300@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4BB12C23.6020300@gmail.com>
User-Agent: Mutt/1.5.12-2006-07-14
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Possible ports
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 29 Mar 2010 23:13:43 -0000

Vladimir '=CF=86-coder/phcoder' Serbinenko, le Tue 30 Mar 2010 00:39:31 +=
0200, a =C3=A9crit :
> 6) Paravirtualized environments are often used for security reasons. In
> this context it's preferable to have a bootloader inside virtual machin=
e
> rather than outside. Some paravirtualized environments are carbon copy
> of some real machines. Those need no special support but other platform=
s do
> Interesting platforms: xen
> Interesting ISAs: i386, x86_64, ppc, ia64

It is worth noting that in the case of Xen, GRUB1 was already ported and
is called "PV-GRUB" in the Xen source, so much of that work could be
re-used (in particular the kexec mechanism to switch from the GRUB PV
guest to the booted PV kernel).

Samuel


