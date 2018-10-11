Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gAeGR-0005if-92
	for mharc-grub-devel@gnu.org; Thu, 11 Oct 2018 12:56:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gAeGQ-0005iZ-98
	for grub-devel@gnu.org; Thu, 11 Oct 2018 12:56:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gAeGM-000513-TU
	for grub-devel@gnu.org; Thu, 11 Oct 2018 12:56:42 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55223)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gAeGM-00050p-Fh
	for grub-devel@gnu.org; Thu, 11 Oct 2018 12:56:38 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@dibed.net-space.pl)) by router-fw-old.i.net-space.pl
	id S1874961AbeJKQ4h (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 11 Oct 2018 18:56:37 +0200
Date: Thu, 11 Oct 2018 18:56:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Goffredo Baroncelli <kreijack@libero.it>
Cc: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH V8] Add support for BTRFS raid5/6 to GRUB
Message-ID: <20181011165637.GC30679@router-fw-old.i.net-space.pl>
References: <20180927183504.18078-1-kreijack@libero.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180927183504.18078-1-kreijack@libero.it>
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
X-List-Received-Date: Thu, 11 Oct 2018 16:56:43 -0000

On Thu, Sep 27, 2018 at 08:34:55PM +0200, Goffredo Baroncelli wrote:
>
> i All,
>
> the aim of this patches set is to provide support for a BTRFS raid5/6
> filesystem in GRUB.

I have sent you updated comment and commit message. Please double check it.
If everything is OK please repost whole series.

Daniel

