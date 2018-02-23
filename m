Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epLRk-0005A3-7O
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 17:04:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32801)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epLRi-000584-3N
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:04:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epLRf-0004do-05
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:04:02 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50836)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1epLRe-0004by-L8
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:03:58 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828759AbeBWWDz (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Feb 2018 23:03:55 +0100
Date: Fri, 23 Feb 2018 23:03:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: hjl.tools@gmail.com
Subject: Re: [PATCH] x86-64: Treat R_X86_64_PLT32 as R_X86_64_PC32
Message-ID: <20180223220355.GI29566@router-fw-old.local.net-space.pl>
References: <20180217144728.GA8637@gmail.com>
	<20180220171603.GD29532@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180220171603.GD29532@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 185.15.1.105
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
X-List-Received-Date: Fri, 23 Feb 2018 22:04:03 -0000

On Tue, Feb 20, 2018 at 06:16:03PM +0100, Daniel Kiper wrote:
> On Sat, Feb 17, 2018 at 06:47:28AM -0800, H.J. Lu wrote:
> > Starting from binutils commit bd7ab16b4537788ad53521c45469a1bdae84ad4a:
> >
> > https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=bd7ab16b4537788ad53521c45469a1bdae84ad4a
> >
> > x86-64 assembler generates R_X86_64_PLT32, instead of R_X86_64_PC32, for
> > 32-bit PC-relative branches.  Grub2 should treat R_X86_64_PLT32 as
> > R_X86_64_PC32.
> >
> > Signed-off-by: H.J. Lu <hjl.tools@gmail.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Applied!

FYI, this is last time when I sent commit confirmation.
If I send one in the future then this will be rather
exception than rule. So, if you receive my reviewed-by
and patch is not committed in a week or two then it means
that it fallen into abyss and you have to ping me.

Have a nice weekend,

Daniel

