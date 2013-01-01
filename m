Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Tq9BK-0005OR-Q0
	for mharc-grub-devel@gnu.org; Tue, 01 Jan 2013 16:15:30 -0500
Received: from eggs.gnu.org ([208.118.235.92]:60744)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tq9BI-0005O3-5g
	for grub-devel@gnu.org; Tue, 01 Jan 2013 16:15:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tq9BH-0003YT-5f
	for grub-devel@gnu.org; Tue, 01 Jan 2013 16:15:28 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:36990
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tq9BH-0003YN-03
	for grub-devel@gnu.org; Tue, 01 Jan 2013 16:15:27 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Tq9BF-0006ot-Pg
	for grub-devel@gnu.org; Tue, 01 Jan 2013 21:15:25 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Tq9BE-0000Wm-QQ
	for grub-devel@gnu.org; Tue, 01 Jan 2013 21:15:24 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 3A5B63E5015
	for <grub-devel@gnu.org>; Tue,  1 Jan 2013 21:14:48 +0000 (GMT)
Date: Tue, 1 Jan 2013 21:14:46 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Removing nested functions, part one of lots
Message-ID: <20130101211446.GA18412@riva.dynamic.greenend.org.uk>
References: <20130101144204.GZ21216@riva.dynamic.greenend.org.uk>
	<6B24AAA7-66FE-43BF-AA87-599D4CD24C2E@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6B24AAA7-66FE-43BF-AA87-599D4CD24C2E@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Jan 2013 21:15:29 -0000

On Tue, Jan 01, 2013 at 10:31:52AM -0800, Seth Goldberg wrote:
> Yay!! Does this change the minimum GCC version needed to build?

As Vladimir said, it probably isn't worth the effort at this point for
us to wind back the version we recommend, as I suspect not enough of us
can conveniently test with older versions on a regular basis.  That
said, since I think the increased GCC requirement was due to a bug
related to nested functions, it may be that this improves the situation
for those who need to use older versions despite our documented
requirement.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

