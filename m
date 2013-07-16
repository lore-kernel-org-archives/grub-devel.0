Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Uz0DT-0007ji-Px
	for mharc-grub-devel@gnu.org; Tue, 16 Jul 2013 04:02:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43883)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1Uz0DQ-0007jb-3z
	for grub-devel@gnu.org; Tue, 16 Jul 2013 04:02:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1Uz0DL-0002zf-G3
	for grub-devel@gnu.org; Tue, 16 Jul 2013 04:02:32 -0400
Received: from collab.rosalab.ru ([195.19.76.181]:35283)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1Uz0DL-0002zI-6Q
	for grub-devel@gnu.org; Tue, 16 Jul 2013 04:02:27 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id 2052829C23A
	for <grub-devel@gnu.org>; Tue, 16 Jul 2013 12:02:25 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 5IEbKivGby+b for <grub-devel@gnu.org>;
	Tue, 16 Jul 2013 12:02:24 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [217.199.216.178])
	by collab.rosalab.ru (Postfix) with ESMTPSA id BE25B29C234
	for <grub-devel@gnu.org>; Tue, 16 Jul 2013 12:02:24 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: Re: [PATCH] [4/?] grub-core/gfxmenu/gui_list.c - baseline centering
	bug
Date: Tue, 16 Jul 2013 12:02:24 +0400
Message-ID: <10332722.bR4xqn1392@icedphoenix>
User-Agent: KMail/4.10.2 (Linux/3.8.0-19-generic; KDE/4.10.2; x86_64; ; )
In-Reply-To: <1673590.C5H8tbIV1b@icedphoenix>
References: <1673590.C5H8tbIV1b@icedphoenix>
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 195.19.76.181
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
X-List-Received-Date: Tue, 16 Jul 2013 08:02:34 -0000

2013-07-16  Vladimir Testov <vladimir.testov@rosalab.ru>

	* grub-core/gfxmenu/gui_list.c: Baseline misalignment bugfix.

On Monday, July 15, 2013 05:35:15 PM Vladimir Testov wrote:
> See screenshots included.
> 
> If the selected entry font is specified and the font has different size than
> non-selected entry's font size (e.g. selected entry has larger font) then
> the baseline of the font will be misaligned.
> 
> --
> With best regards,
> _______________________________
> Vladimir Testov, ROSA Laboratory.
> www.rosalab.ru
-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

