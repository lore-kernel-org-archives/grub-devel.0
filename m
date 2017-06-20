Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dNHx8-0001UW-TJ
	for mharc-grub-devel@gnu.org; Tue, 20 Jun 2017 08:08:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37335)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dNHx6-0001T1-Eb
	for grub-devel@gnu.org; Tue, 20 Jun 2017 08:08:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1dNHx0-0006pt-Uq
	for grub-devel@gnu.org; Tue, 20 Jun 2017 08:08:12 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:51382)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1dNHx0-0006mY-IW
	for grub-devel@gnu.org; Tue, 20 Jun 2017 08:08:06 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1787558AbdFTMIC (ORCPT <rfc822;grub-devel@gnu.org>);
	Tue, 20 Jun 2017 14:08:02 +0200
Date: Tue, 20 Jun 2017 14:08:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: leif.lindholm@linaro.org, grub-devel@gnu.org
Cc: ard.biesheuvel@linaro.org, lersek@redhat.com, agraf@suse.de,
	kraxel@redhat.com
Subject: Re: [PATCH 0/7] efi: improved correctness, arm unification,
	and cleanup
Message-ID: <20170620120802.GA13278@router-fw-old.local.net-space.pl>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170612145341.3351-1-leif.lindholm@linaro.org>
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
X-List-Received-Date: Tue, 20 Jun 2017 12:08:13 -0000

On Mon, Jun 12, 2017 at 03:53:34PM +0100, Leif Lindholm wrote:
> This patch series is really three different ones, but they unite around
> the need for (and the implementation) of more flexible control of memory
> allocation on UEFI systems.

Thanks for posting this. If nobody takes care then I will take a look in
2-4 weeks. I am busy with other stuff right now. Sorry for delays.

Daniel

PS Next time please CC me.

