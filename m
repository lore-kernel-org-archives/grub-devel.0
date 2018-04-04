Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f3pbN-0003pC-JB
	for mharc-grub-devel@gnu.org; Wed, 04 Apr 2018 17:05:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52789)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f3pbL-0003o1-1l
	for grub-devel@gnu.org; Wed, 04 Apr 2018 17:05:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f3pbG-00055x-1a
	for grub-devel@gnu.org; Wed, 04 Apr 2018 17:05:51 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:53345)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f3pbF-00052a-Lj
	for grub-devel@gnu.org; Wed, 04 Apr 2018 17:05:45 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1834802AbeDDVDe (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 4 Apr 2018 23:03:34 +0200
Date: Wed, 4 Apr 2018 23:03:34 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: paulepanter@users.sourceforge.net
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] F2FS support
Message-ID: <20180404210334.GD1721@router-fw-old.local.net-space.pl>
References: <76ef281d-68e7-6e0f-5607-ea6eb82c5949@akeo.ie>
	<20180328120452.GB31516@router-fw-old.local.net-space.pl>
	<a9f0a1a6-4dc2-bed2-0bd3-b613e1c0a857@akeo.ie>
	<7b880435b17b172ac3d562203a0a5ceddeebb726.camel@users.sourceforge.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7b880435b17b172ac3d562203a0a5ceddeebb726.camel@users.sourceforge.net>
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
X-List-Received-Date: Wed, 04 Apr 2018 21:05:52 -0000

On Sat, Mar 31, 2018 at 10:47:29PM +0200, Paul Menzel wrote:
> Dear Pete,
>
> Am Donnerstag, den 29.03.2018, 17:08 +0100 schrieb Pete Batard:
> > Thanks for reviewing the patch.
> > Here's a v2 that takes your comments into account.
>
> Could you please make the commit message title a statement by adding a
> verb?
>
> > Add F2FS support

I will take that into account.

> Could you additionally add an example to the commit message, how to
> test the support with QEMU? That would help me, test your patch.

I am not sure what do you mean by that. Anyway, IMO this request
does not block patch itself. However, if you wish to provide an
example I am happy to take it.

Daniel

