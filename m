Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cDvig-0005VA-U4
	for mharc-grub-devel@gnu.org; Mon, 05 Dec 2016 11:02:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34108)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cDvie-0005Tk-M8
	for grub-devel@gnu.org; Mon, 05 Dec 2016 11:02:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1cDvia-0006ID-Vt
	for grub-devel@gnu.org; Mon, 05 Dec 2016 11:02:20 -0500
Received: from boksu.net-space.pl ([185.15.1.105]:59269)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1cDvia-0006HY-KV
	for grub-devel@gnu.org; Mon, 05 Dec 2016 11:02:16 -0500
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1684094AbcLEQCO (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 5 Dec 2016 17:02:14 +0100
Date: Mon, 5 Dec 2016 17:02:14 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: stanislav.kholmanskikh@oracle.com, grub-devel@gnu.org
Cc: vasily.isaenko@oracle.com
Subject: Re: [PATCH V2 3/4] ofnet: free memory on module unload
Message-ID: <20161205160214.GD6024@router-fw-old.local.net-space.pl>
References: <1480691405-15118-1-git-send-email-stanislav.kholmanskikh@oracle.com>
	<1480691405-15118-4-git-send-email-stanislav.kholmanskikh@oracle.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1480691405-15118-4-git-send-email-stanislav.kholmanskikh@oracle.com>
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
X-List-Received-Date: Mon, 05 Dec 2016 16:02:21 -0000

On Fri, Dec 02, 2016 at 06:10:04PM +0300, Stanislav Kholmanskikh wrote:
> On module unload each of its network cards are unregistered,
> but corresponding memory areas are not freed.
>
> This commit is to fix this situation.
>
> Freeing the transmit buffer goes via a special function, since
> it is allocated via ofnet_alloc_netbuf().
>
> Signed-off-by: Stanislav Kholmanskikh <stanislav.kholmanskikh@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

