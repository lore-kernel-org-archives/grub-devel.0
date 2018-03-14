Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ew66X-0005Vn-GW
	for mharc-grub-devel@gnu.org; Wed, 14 Mar 2018 09:06:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ew66S-0005T9-8Y
	for grub-devel@gnu.org; Wed, 14 Mar 2018 09:06:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1ew66M-0007Nn-Ny
	for grub-devel@gnu.org; Wed, 14 Mar 2018 09:06:00 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:37718)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1ew66M-0007My-Am
	for grub-devel@gnu.org; Wed, 14 Mar 2018 09:05:54 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1831718AbeCNNFv (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 14 Mar 2018 14:05:51 +0100
Date: Wed, 14 Mar 2018 14:05:51 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: John Lane <john@lane.uk.net>
Subject: Re: [PATCH 1/7] Cryptomount support LUKS detached header
Message-ID: <20180314130551.GC21143@router-fw-old.local.net-space.pl>
References: <20180314094504.6177-1-grub@jelmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180314094504.6177-1-grub@jelmail.com>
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
X-List-Received-Date: Wed, 14 Mar 2018 13:06:04 -0000

On Wed, Mar 14, 2018 at 09:44:58AM +0000, John Lane wrote:
> From: John Lane <john@lane.uk.net>

I have just skimmed through the series. First of all, most if not
all patches beg for full blown commit messages. Just vague statements
in the subject are insufficient for me. And please add patch 0 which
introduces the series. git send-email --compose is your friend.

Daniel

