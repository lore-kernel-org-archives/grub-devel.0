Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dorha-0004dJ-V0
	for mharc-grub-devel@gnu.org; Mon, 04 Sep 2017 09:46:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35872)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dorgs-0004E3-S0
	for grub-devel@gnu.org; Mon, 04 Sep 2017 09:46:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dorgA-00058I-VL
	for grub-devel@gnu.org; Mon, 04 Sep 2017 09:45:26 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:48068)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dorgA-00055z-JS
	for grub-devel@gnu.org; Mon, 04 Sep 2017 09:44:42 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1804811AbdIDNoh (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 4 Sep 2017 15:44:37 +0200
Date: Mon, 4 Sep 2017 15:44:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, elliott@hpe.com, mchang@suse.com,
	Daniel Kiper <dkiper@net-space.pl>, phcoder@gmail.com,
	Leif Lindholm <leif.lindholm@linaro.org>
Subject: Re: [PATCH v7 0/2] efi: Free memory on exit
Message-ID: <20170904134437.GA18174@router-fw-old.local.net-space.pl>
References: <20170831144019.65588-1-agraf@suse.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170831144019.65588-1-agraf@suse.de>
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
X-List-Received-Date: Mon, 04 Sep 2017 13:46:10 -0000

On Thu, Aug 31, 2017 at 04:40:17PM +0200, Alexander Graf wrote:
> When exiting grub, we currently leave the heap allocated. This means that if we
> exit and rerun grub, after a few iterations we can run into memory shortage.
>
> This patch set frees the heap on exit. That way we can rerun grub many times
> without much problem.

Whole patchset LGTM. If there are no objections then I will apply it by
the end of this week.

Daniel

