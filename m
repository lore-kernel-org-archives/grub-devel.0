Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cDvW3-0006Py-8p
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2016 10:49:19 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51973)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cDvW1-0006Pb-Ps
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:49:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cDvVw-0007aS-8C
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:49:17 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:59156)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cDvVv-0007Z9-Ql
	for grub-devel@gnu.org; Mon, 05 Dec 2016 10:49:12 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1684032AbcLEPtJ (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Dec 2016 16:49:09 +0100
Date: Mon, 5 Dec 2016 16:49:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: stanislav.kholmanskikh@oracle.com, grub-devel@gnu.org
Cc: vasily.isaenko@oracle.com
Subject: Re: [PATCH V2 1/4] ofnet: add error check for grub_netbuff_reserve
Message-ID: <20161205154909.GB6024@router-fw-old.local.net-space.pl>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1480691405-15118-2-git-send-email-stanislav.kholmanskikh@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1480691405-15118-2-git-send-email-stanislav.kholmanskikh@oracle.com>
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
X-List-Received-Date: Mon, 05 Dec 2016 15:49:18 -0000

On Fri, Dec 02, 2016 at 06:10:02PM +0300, Stanislav Kholmanskikh wrote:
> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>

Could you explain in a few words why it is needed?

Daniel

