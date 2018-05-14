Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fII1W-0004el-DY
	for mharc-grub-devel@gnu.org; Mon, 14 May 2018 14:16:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54242)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fII1T-0004eO-Q2
	for grub-devel@gnu.org; Mon, 14 May 2018 14:16:36 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fII1P-0001nZ-SU
	for grub-devel@gnu.org; Mon, 14 May 2018 14:16:35 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:53363)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fII1P-0001l8-HF
	for grub-devel@gnu.org; Mon, 14 May 2018 14:16:31 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1839481AbeENSQ2 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 14 May 2018 20:16:28 +0200
Date: Mon, 14 May 2018 20:16:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Goffredo Baroncelli <kreijack@inwind.it>, dkiper@net-space.pl
Subject: Re: [PATCH 3/8] Move the error logging logic from find_device() to
	the callee.
Message-ID: <20180514181628.GD8760@router-fw-old.local.net-space.pl>
References: <20180511192446.15942-1-kreijack@inwind.it>
	<20180511192446.15942-4-kreijack@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180511192446.15942-4-kreijack@inwind.it>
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
X-List-Received-Date: Mon, 14 May 2018 18:16:36 -0000

On Fri, May 11, 2018 at 09:24:41PM +0200, Goffredo Baroncelli wrote:
> This is a preparatory patch. The callee knows better if this
> error is fatal, or if it exists another available disk.

WRT the subject:
  s/Move the error logging logic from find_device() to the callee./
    Move the error logging from find_device() to its caller/?

And it seems to me that every email's subject should start with "btrfs: ",
e.g. "btrfs: Move the error logging from find_device() to its caller".

s/error is fatal, or if it exists another available disk/
  error is fatal or not, i.e. another disk is available./

Otherwise LGTM.

Daniel

