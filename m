Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTQNQ-0007VY-VF
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 07:25:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45721)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTQNP-0007Ty-E6
	for grub-devel@gnu.org; Thu, 14 Jun 2018 07:25:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTQNM-0004iW-8I
	for grub-devel@gnu.org; Thu, 14 Jun 2018 07:25:15 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:37796)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fTQNL-0004f6-TA
	for grub-devel@gnu.org; Thu, 14 Jun 2018 07:25:12 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1844822AbeFNLZJ (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 14 Jun 2018 13:25:09 +0200
Date: Thu, 14 Jun 2018 13:25:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: Re: [PATCH 2/9] btrfs: Add helper to check the btrfs header.
Message-ID: <20180614112509.GB6436@router-fw-old.local.net-space.pl>
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180603185348.1780-3-kreijack@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180603185348.1780-3-kreijack@inwind.it>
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
X-List-Received-Date: Thu, 14 Jun 2018 11:25:16 -0000

On Sun, Jun 03, 2018 at 08:53:41PM +0200, Goffredo Baroncelli wrote:
> This helper will be used in a few places to help the debugging. As
> conservative approach, in case of error it is only logged. This is

s/, in case of error it/ the error/

> because I am not sure if this can change something in the error
> handling of the currently existing code.

s/code/code or not/

Otherwise LGTM.

Daniel

