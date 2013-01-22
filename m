Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TxhOb-0006KH-Nb
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2013 12:12:25 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43857)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxhOZ-0006K0-0W
	for grub-devel@gnu.org; Tue, 22 Jan 2013 12:12:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxhOX-0006jH-V2
	for grub-devel@gnu.org; Tue, 22 Jan 2013 12:12:22 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:47663
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxhOX-0006j6-P1
	for grub-devel@gnu.org; Tue, 22 Jan 2013 12:12:21 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TxhOW-0003c8-Ez
	for grub-devel@gnu.org; Tue, 22 Jan 2013 17:12:20 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TxhOV-0004xB-Mx
	for grub-devel@gnu.org; Tue, 22 Jan 2013 17:12:19 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 789EB3E454A
	for <grub-devel@gnu.org>; Tue, 22 Jan 2013 17:12:19 +0000 (GMT)
Date: Tue, 22 Jan 2013 17:12:18 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Command documentation policy
Message-ID: <20130122171218.GA9543@riva.dynamic.greenend.org.uk>
References: <20130122170851.1bb50f87@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20130122170851.1bb50f87@opensuse.site>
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
X-List-Received-Date: Tue, 22 Jan 2013 17:12:24 -0000

On Tue, Jan 22, 2013 at 05:08:51PM +0400, Andrey Borzenkov wrote:
> Quit a number of commands are not documented. Is it intentional
> (because they are not considered "user level API")? Should
> documentation for them go into grub or grub-dev?

I spent some time documenting the list of commands a while back, but I
never completed the project: what you're seeing is simply how far I got
before getting distracted by other things.  IMO all commands should be
documented in grub.texi.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

