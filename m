Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8Tq6-0007ZF-MF
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 13:56:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56642)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8Tq4-0007RH-Mi
	for grub-devel@gnu.org; Mon, 25 Mar 2019 13:56:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8Tit-0005ba-Ck
	for grub-devel@gnu.org; Mon, 25 Mar 2019 13:49:25 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56777)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8Tir-0005Zk-Q9
	for grub-devel@gnu.org; Mon, 25 Mar 2019 13:49:23 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59582 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000498AbfCYRtQ (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 18:49:16 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 18:49:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Cc: phcoder@gmail.com
Subject: [dkiper@net-space.pl: Re: [PATCH] POTFILES: Don't include gnulib in
	grub.pot]
Message-ID: <20190325174913.kwmuefk6fnbmbbat@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Mar 2019 17:56:49 -0000

----- Forwarded message from Daniel Kiper <dkiper@net-space.pl> -----

Date: Mon, 25 Mar 2019 15:29:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] POTFILES: Don't include gnulib in grub.pot
User-Agent: NeoMutt/20170113 (1.7.2)

On Mon, Mar 25, 2019 at 03:22:21PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, Mar 25, 2019 at 12:58 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> > Sadly this patch does not look complete. ./grub-core/lib/gnulib is still
> > included. And as Colin pointed out missing SOB.
> This directory still exists, at least in my copy. I didn't spend any
> time figuring out if this is intended or stale. In either case I don't
> want those file to accidently end up in POTFILES

I wanted to say that both ./gnulib and ./grub-core/lib/gnulib should be
excluded from search. Your patch excludes ./gnulib only. IMO this is not
sufficient.

Daniel


----- End forwarded message -----

