Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxuGt-0007PI-As
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 09:24:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60297)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxuGq-0007Os-Nf
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:24:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxuGn-0000BM-IO
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:24:28 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49037)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxuGn-00006N-4T
	for grub-devel@gnu.org; Thu, 06 Sep 2018 09:24:25 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1796973AbeIFNVZ (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 6 Sep 2018 15:21:25 +0200
Date: Thu, 6 Sep 2018 15:21:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Paul Menzel <paulepanter@users.sourceforge.net>,
	Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3] Makefile.am: Add `all_video` to `default_payload.elf`
Message-ID: <20180906132124.GB29770@router-fw-old.i.net-space.pl>
References: <1492251954.3639.117.camel@users.sourceforge.net>
	<fc8e835b-b518-4d9c-711e-bc9a4a862722@gmail.com>
	<1492371090.2561.114.camel@users.sourceforge.net>
	<1492379105.2561.128.camel@users.sourceforge.net>
	<1521620881.7171.736.camel@users.sourceforge.net>
	<6015a3c54b12e48c50387beb335e4b5c06ed1df0.camel@users.sourceforge.net>
	<20180424102006.GB13459@router-fw-old.local.net-space.pl>
	<fc81b9617c1d19ca386b7d759dfbb789380c1596.camel@users.sourceforge.net>
	<20180906125819.GA29770@router-fw-old.i.net-space.pl>
	<CAEaD8JNz2EOs9zxRW5Kt9s4czkS8TawL=xo9nbwG=3-EoPLM0g@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JNz2EOs9zxRW5Kt9s4czkS8TawL=xo9nbwG=3-EoPLM0g@mail.gmail.com>
User-Agent: Mutt/1.3.28i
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
X-List-Received-Date: Thu, 06 Sep 2018 13:24:29 -0000

On Thu, Sep 06, 2018 at 03:07:57PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Unfortunately this pulls in some problematic graphics drivers that
> shouldn't be in default payload

Which ones?

Daniel

