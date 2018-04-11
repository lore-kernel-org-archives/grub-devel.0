Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f6B2F-0000on-8J
	for mharc-grub-devel@gnu.org; Wed, 11 Apr 2018 04:23:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36346)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f6B2A-0000oA-9O
	for grub-devel@gnu.org; Wed, 11 Apr 2018 04:23:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1f6B26-00047t-4f
	for grub-devel@gnu.org; Wed, 11 Apr 2018 04:23:14 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:38751)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1f6B25-00046W-OM
	for grub-devel@gnu.org; Wed, 11 Apr 2018 04:23:10 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1835614AbeDKIWy (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 11 Apr 2018 10:22:54 +0200
Date: Wed, 11 Apr 2018 10:22:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Cao jin <caoj.fnst@cn.fujitsu.com>
Cc: grub-devel@gnu.org, dkiper@net-space.pl
Subject: Re: [PATCH] diskboot: trivial correction on stale comments
Message-ID: <20180411082254.GA2642@router-fw-old.local.net-space.pl>
References: <20180411032310.3667-1-caoj.fnst@cn.fujitsu.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180411032310.3667-1-caoj.fnst@cn.fujitsu.com>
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
X-List-Received-Date: Wed, 11 Apr 2018 08:23:18 -0000

On Wed, Apr 11, 2018 at 11:23:10AM +0800, Cao jin wrote:
> diskboot.img now is loaded at 0x8000 and is jumped to with 0:0x8000.
>
> Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thanks a lot! I will apply this patch together with other
patches in a week or so.

Daniel

