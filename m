Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlcwA-0006wP-BA
	for mharc-grub-devel@gnu.org; Wed, 27 Nov 2013 06:05:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:32988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vlcw6-0006vM-WC
	for grub-devel@gnu.org; Wed, 27 Nov 2013 06:05:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vlcw1-0006E7-Ko
	for grub-devel@gnu.org; Wed, 27 Nov 2013 06:05:38 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:38942
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vlcw0-0006E1-Vr
	for grub-devel@gnu.org; Wed, 27 Nov 2013 06:05:33 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Vlcw0-0004i1-47
	for grub-devel@gnu.org; Wed, 27 Nov 2013 11:05:32 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vlcvy-0004ao-TJ
	for grub-devel@gnu.org; Wed, 27 Nov 2013 11:05:31 +0000
Date: Wed, 27 Nov 2013 11:05:29 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: 2.02 Release roadmap
Message-ID: <20131127110529.GA17548@riva.ucam.org>
References: <52938FB1.3000108@gmail.com>
	<20131126224957.14063c3d@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20131126224957.14063c3d@opensuse.site>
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
X-List-Received-Date: Wed, 27 Nov 2013 11:05:40 -0000

On Tue, Nov 26, 2013 at 10:49:57PM +0400, Andrey Borzenkov wrote:
> What is the state of new-autogen branch? That's something I'd
> definitely welcome as autogen is not present in all distros which makes
> maintaining patches that touch build system rather unpleasant.

That's on master now following an ack from Vladimir on IRC.  Please let
me know of any build regressions resulting from this.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

