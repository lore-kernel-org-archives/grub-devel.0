Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTQQV-0000KZ-DV
	for mharc-grub-devel@gnu.org; Thu, 14 Jun 2018 07:28:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46227)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTQQT-0000KM-L9
	for grub-devel@gnu.org; Thu, 14 Jun 2018 07:28:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1fTQQQ-0005SF-IN
	for grub-devel@gnu.org; Thu, 14 Jun 2018 07:28:25 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:37817)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1fTQQQ-0005Rw-52
	for grub-devel@gnu.org; Thu, 14 Jun 2018 07:28:22 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1844825AbeFNL2U (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 14 Jun 2018 13:28:20 +0200
Date: Thu, 14 Jun 2018 13:28:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: Re: [PATCH 3/9] btrfs: Move the error logging from find_device() to
	its caller.
Message-ID: <20180614112820.GC6436@router-fw-old.local.net-space.pl>
References: <20180603185348.1780-1-kreijack@inwind.it>
	<20180603185348.1780-4-kreijack@inwind.it>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180603185348.1780-4-kreijack@inwind.it>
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
X-List-Received-Date: Thu, 14 Jun 2018 11:28:26 -0000

On Sun, Jun 03, 2018 at 08:53:42PM +0200, Goffredo Baroncelli wrote:
> This is a preparatory patch. The caller knows better if this
> error is fatal or not, i.e. another disk is available or not.

Please make first sentence last one in separate line.
The same applies to other patches.

Otherwise LGTM.

Daniel

