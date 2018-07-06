Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbUgL-0005Ty-Na
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 13:38:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55973)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbUgJ-0005Sv-VQ
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:38:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fbUgF-0005rv-Tf
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:38:07 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:45230)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fbUgF-0005oz-HT
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:38:03 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1849002AbeGFRiA (ORCPT <rfc822;grub-devel@gnu.org>);
	Fri, 6 Jul 2018 19:38:00 +0200
Date: Fri, 6 Jul 2018 19:38:00 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: sleekmason@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: Where does grub receive initial screen settings?
Message-ID: <20180706173800.GC14342@router-fw-old.local.net-space.pl>
References: <20180704083300.6ee67fd0@ai.ai.net>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180704083300.6ee67fd0@ai.ai.net>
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
X-List-Received-Date: Fri, 06 Jul 2018 17:38:08 -0000

On Wed, Jul 04, 2018 at 08:33:00AM -0500, David Wyckoff wrote:
> Good day and howdy,
>
> I am interested in knowing how grub gets its initial screen size.
> The example:
>
> insert live cd (et al)
> install distro
> install grub to mbr   ---
>
>  Does grub get it's initial framebuffer/screen settings from the
>  running kernel during install? and from which kernel process/file does
>  this information come?

Look for GRUB_GFXMODE/gfxmode variables and you will now.

Daniel

