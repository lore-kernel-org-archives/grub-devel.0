Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c9qHp-0000jf-UN
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2016 04:25:45 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42235)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c9qHo-0000jY-7z
	for grub-devel@gnu.org; Thu, 24 Nov 2016 04:25:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c9qHk-0001HV-VD
	for grub-devel@gnu.org; Thu, 24 Nov 2016 04:25:44 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:37955)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c9qHk-0001G1-IE
	for grub-devel@gnu.org; Thu, 24 Nov 2016 04:25:40 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1674840AbcKXJZi (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 24 Nov 2016 10:25:38 +0100
Date: Thu, 24 Nov 2016 10:25:38 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: vasily.isaenko@oracle.com, grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: Re: [PATCH 2/2] ofnet: implement a receive buffer
Message-ID: <20161124092538.GB6886@router-fw-old.local.net-space.pl>
References: <1460464796-24738-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1460464796-24738-2-git-send-email-stanislav.kholmanskikh@oracle.com>
	<20161115223417.GI16470@router-fw-old.local.net-space.pl>
	<582F0234.1080400@oracle.com>
	<20161121214803.GD22877@router-fw-old.local.net-space.pl>
	<58345159.3030709@oracle.com>
	<20161123111654.GA23218@router-fw-old.local.net-space.pl>
	<5835B140.60804@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5835B140.60804@oracle.com>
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
X-List-Received-Date: Thu, 24 Nov 2016 09:25:45 -0000

On Wed, Nov 23, 2016 at 06:09:52PM +0300, Stanislav Kholmanskikh wrote:

[...]

> I'll do this for ieee1275. As for efi/uboot, I think I can also do this,
> but later, since testing this may take some time. I'd prefer to play
> with efi/uboot after finishing with this series :)

No problem.

> Regarding this series. It seems we have all questions answered and the
> ball is on my side. I'll try to come up with V2 someday next week.

Great!

> Thank you for your time reviewing this!

You are welcome!

Daniel

