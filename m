Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAtFu-0007ZI-31
	for mharc-grub-devel@gnu.org; Thu, 19 Sep 2019 06:01:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48858)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iAtFq-0007W6-M3
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:01:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iAtFp-0005Q4-NO
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:01:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:40024)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iAtFp-0005OV-BT
 for grub-devel@gnu.org; Thu, 19 Sep 2019 06:01:37 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52886 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1925163AbfISKBY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 19 Sep 2019 12:01:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 19 Sep 2019 12:01:22 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Colin Watson <cjwatson@ubuntu.com>
Cc: grub-devel@gnu.org, Aaron Schaal <112358@gmx.net>,
 935504-forwarded@bugs.debian.org
Subject: Re: [PATCH] grub-mkconfig: Fix typo in --help output
Message-ID: <20190919100122.tx5ihfdtiykgbmew@tomti.i.net-space.pl>
References: <156655645176.3763.2912999334835138278.reportbug@server1.aaron-schaal.de>
 <20190823110030.GE3829@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190823110030.GE3829@riva.ucam.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 19 Sep 2019 10:01:40 -0000

On Fri, Aug 23, 2019 at 12:00:30PM +0100, Colin Watson wrote:
> The short form of "--version" that grub-mkconfig accepts is "-V", not
> "-v".
>
> Fixes Debian bug #935504.
>
> Signed-off-by: Colin Watson <cjwatson@ubuntu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

