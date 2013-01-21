Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TxIb9-0008OD-CM
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2013 09:43:43 -0500
Received: from eggs.gnu.org ([208.118.235.92]:49832)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxIb5-0008Ll-0w
	for grub-devel@gnu.org; Mon, 21 Jan 2013 09:43:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxIb3-0001dR-Qk
	for grub-devel@gnu.org; Mon, 21 Jan 2013 09:43:38 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:53478
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxIb3-0001cH-KO
	for grub-devel@gnu.org; Mon, 21 Jan 2013 09:43:37 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TxIb2-0001vF-9U
	for grub-devel@gnu.org; Mon, 21 Jan 2013 14:43:36 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxIb1-0002Ef-C2
	for grub-devel@gnu.org; Mon, 21 Jan 2013 14:43:35 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 97F303E417A
	for <grub-devel@gnu.org>; Mon, 21 Jan 2013 14:43:32 +0000 (GMT)
Date: Mon, 21 Jan 2013 14:43:31 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] add context for alloc_mem() in ppc linux loader
Message-ID: <20130121144331.GA1692@riva.dynamic.greenend.org.uk>
References: <1358776995-29609-1-git-send-email-arvidjaar@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1358776995-29609-1-git-send-email-arvidjaar@gmail.com>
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
X-List-Received-Date: Mon, 21 Jan 2013 14:43:41 -0000

On Mon, Jan 21, 2013 at 06:03:15PM +0400, Andrey Borzenkov wrote:
> alloc_mem() was accessing parameters of grub_linux_claimmap_iterate()

I fixed this (and a similar sparc64 failure) independently following a
report from Vladimir on IRC, before seeing your mail.  Sorry for the
inconvenience.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

