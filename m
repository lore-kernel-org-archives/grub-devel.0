Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hVYBY-0005yl-IN
	for mharc-grub-devel@gnu.org; Tue, 28 May 2019 05:14:20 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34915)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVYBS-0005yc-Ol
	for grub-devel@gnu.org; Tue, 28 May 2019 05:14:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1hVYBS-0008OP-2K
	for grub-devel@gnu.org; Tue, 28 May 2019 05:14:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:50508)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1hVYBR-0008JD-PD
	for grub-devel@gnu.org; Tue, 28 May 2019 05:14:14 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41142 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1909427AbfE1JOK (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 28 May 2019 11:14:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Tue, 28 May 2019 11:14:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: StevenDoesStuffs <stevendoesstuffs@protonmail.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	philip.b.tricca@intel.com
Subject: Re: LUKS 2 support
Message-ID: <20190528091406.hyectzyqrlitlgz3@tomti.i.net-space.pl>
References: <TzJZcH9rCmfg_DY82lVioqnU1ykfK9l0CJ3t73Re2oDiFJnTjWrexL_IiElZg0Eg4F8-nby8Rq1ILasksQhynXVWH3pYGkYxpFoLv7gNRUo=@protonmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <TzJZcH9rCmfg_DY82lVioqnU1ykfK9l0CJ3t73Re2oDiFJnTjWrexL_IiElZg0Eg4F8-nby8Rq1ILasksQhynXVWH3pYGkYxpFoLv7gNRUo=@protonmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Tue, 28 May 2019 09:14:15 -0000

On Tue, May 28, 2019 at 03:04:09AM +0000, StevenDoesStuffs wrote:
> I was just wondering would y'all be open to taking patches for luks2
> support (and maybe a few other crypto enhancements), or if someone

Yes, please...

> else was already working on those things.

CC-ing Philip. AFAICT he was thinking about LUKS support at some point.

Daniel

