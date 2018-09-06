Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxtrh-0004es-AJ
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 08:58:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52431)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxtrf-0004el-US
	for grub-devel@gnu.org; Thu, 06 Sep 2018 08:58:28 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fxtra-0004S7-Vj
	for grub-devel@gnu.org; Thu, 06 Sep 2018 08:58:27 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:48755)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fxtra-0004Lo-Is
	for grub-devel@gnu.org; Thu, 06 Sep 2018 08:58:22 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1787282AbeIFM6T (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 6 Sep 2018 14:58:19 +0200
Date: Thu, 6 Sep 2018 14:58:19 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <paulepanter@users.sourceforge.net>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3] Makefile.am: Add `all_video` to `default_payload.elf`
Message-ID: <20180906125819.GA29770@router-fw-old.i.net-space.pl>
References: <1492251954.3639.117.camel@users.sourceforge.net>
	<fc8e835b-b518-4d9c-711e-bc9a4a862722@gmail.com>
	<1492371090.2561.114.camel@users.sourceforge.net>
	<1492379105.2561.128.camel@users.sourceforge.net>
	<1521620881.7171.736.camel@users.sourceforge.net>
	<6015a3c54b12e48c50387beb335e4b5c06ed1df0.camel@users.sourceforge.net>
	<20180424102006.GB13459@router-fw-old.local.net-space.pl>
	<fc81b9617c1d19ca386b7d759dfbb789380c1596.camel@users.sourceforge.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <fc81b9617c1d19ca386b7d759dfbb789380c1596.camel@users.sourceforge.net>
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
X-List-Received-Date: Thu, 06 Sep 2018 12:58:28 -0000

On Thu, Aug 09, 2018 at 08:20:07AM +0200, Paul Menzel wrote:
> Date: Sun, 16 Apr 2017 21:02:58 +0200
>
> The module `all_video` is used in `util/grub.d/00_header.in`, and
> included for grub-pc by default.
>
> To make it easier to load such a GRUB configuration from disk with a
> GRUB built as a coreboot payload, add this module also to
> `default_payload.elf` by default. That avoids a missing module error by
> GRUB, forcing the user to hit enter during the start process.
>
>     error: file `/boot/grub/i386-coreboot/all_video.mod' not found.
>

Lack of of SOB... :-((( Otherwise LGTM. If I get your SOB in a reply
to this email or something like that then I will get this patch...

Daniel

