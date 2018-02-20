Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eoBzM-0007Ja-KU
	for mharc-grub-devel@gnu.org; Tue, 20 Feb 2018 12:46:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48282)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoBzI-0007H5-S7
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1eoBzF-0004gN-N9
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:56 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:42326)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1eoBzF-0004f5-BA
	for grub-devel@gnu.org; Tue, 20 Feb 2018 12:45:53 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1828019AbeBTRpv (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 20 Feb 2018 18:45:51 +0100
Date: Tue, 20 Feb 2018 18:45:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: nvinson234@gmail.com
Cc: grub-devel@gnu.org
Subject: Re: [GRUB PARTUUID PATCH V5 3/3] Update grub script template files
Message-ID: <20180220174551.GH29532@router-fw-old.local.net-space.pl>
References: <20180204194737.22662-1-nvinson234@gmail.com>
	<20180204194737.22662-4-nvinson234@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180204194737.22662-4-nvinson234@gmail.com>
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
X-List-Received-Date: Tue, 20 Feb 2018 17:45:59 -0000

On Sun, Feb 04, 2018 at 11:47:37AM -0800, Nicholas Vinson wrote:
> Update grub-mkconfig.in and 10_linux.in to support grub-probe's new
> partuuid target.  Update grub.texi documenation.

As earlier lack of SOB. Otherwise LGTM.

Daniel

