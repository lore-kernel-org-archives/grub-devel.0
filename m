Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epLVL-0006Si-5i
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 17:07:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33577)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epLVJ-0006SY-24
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:07:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1epLVF-0001Xz-S8
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:07:45 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:50865)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1epLVF-0001Tx-Fc
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:07:41 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828864AbeBWWHk (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 23 Feb 2018 23:07:40 +0100
Date: Fri, 23 Feb 2018 23:07:40 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: cjwatson@ubuntu.com
Subject: Re: [PATCH] libgcrypt: Import replacement CRC operations
Message-ID: <20180223220740.GK29566@router-fw-old.local.net-space.pl>
References: <20180211001812.iznus6iw7hxs423r@riva.ucam.org>
	<20180220172017.GE29532@router-fw-old.local.net-space.pl>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180220172017.GE29532@router-fw-old.local.net-space.pl>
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
X-List-Received-Date: Fri, 23 Feb 2018 22:07:46 -0000

On Tue, Feb 20, 2018 at 06:20:17PM +0100, Daniel Kiper wrote:
> On Sun, Feb 11, 2018 at 12:18:12AM +0000, Colin Watson wrote:
> > The CRC implementation imported from libgcrypt 1.5.3 is arguably
> > non-free, due to being encumbered by the restrictive Internet Society
> > licence on RFCs (see e.g. https://wiki.debian.org/NonFreeIETFDocuments).
> > Fortunately, libgcrypt has since replaced it with a version that is both
> > reportedly better-optimised and doesn't suffer from this encumbrance.
> >
> > The ideal solution would be to update to a new version of libgcrypt, and
> > I spent some time trying to do that.  However, util/import_gcry.py
> > requires complex modifications to cope with the new version, and I
> > stalled part-way through; furthermore, GRUB's libgcrypt tree already
> > contains some backports of upstream changes.  Rather than allowing the
> > perfect to be the enemy of the good, I think it's best to backport this
> > single change to at least sort out the licensing situation.  Doing so
> > won't make things any harder for a future wholesale upgrade.
> >
> > This commit is mostly a straightforward backport of
> > https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgcrypt.git;a=commitdiff;h=06e122baa3321483a47bbf82fd2a4540becfa0c9,
> > but I also imported bufhelp.h from libgcrypt 1.7.0 (newer versions
> > required further changes elsewhere).
> >
> > I've tested that "hashsum -h crc32" still produces correct output for a
> > variety of files on both i386-pc and x86_64-emu targets.
> >
> > Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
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

