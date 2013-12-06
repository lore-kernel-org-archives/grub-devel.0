Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VovCe-0001hJ-6y
	for mharc-grub-devel@gnu.org; Fri, 06 Dec 2013 08:12:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40948)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VovCb-0001cx-Hx
	for grub-devel@gnu.org; Fri, 06 Dec 2013 08:12:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VovCZ-0008Rk-Ur
	for grub-devel@gnu.org; Fri, 06 Dec 2013 08:12:17 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:52226
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VovCZ-0008RW-Pf
	for grub-devel@gnu.org; Fri, 06 Dec 2013 08:12:15 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VovCY-0000wh-Il
	for grub-devel@gnu.org; Fri, 06 Dec 2013 13:12:14 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VovCX-0002B3-Ri
	for grub-devel@gnu.org; Fri, 06 Dec 2013 13:12:13 +0000
Date: Fri, 6 Dec 2013 13:12:12 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Make grub-mkconfig fail if GRUB_FS cannot be determined
Message-ID: <20131206131212.GB7654@riva.ucam.org>
References: <20131206125048.GA7654@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20131206125048.GA7654@riva.ucam.org>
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
X-List-Received-Date: Fri, 06 Dec 2013 13:12:18 -0000

On Fri, Dec 06, 2013 at 12:50:48PM +0000, Colin Watson wrote:
> Commit c0f90770b89e05730919e7d97cc9abeb84232777 caused grub-mkconfig
> to carry on anyway if "grub-probe --target=fs /" fails.  However,
> this was in 2007 when GRUB's filesystem support was much less
> complete.  Nowadays this can be expected to only fail in bad
> situations, and will almost certainly lead to the generated grub.cfg
> being useless, so it makes no sense for grub-mkconfig to succeed.

Vladimir makes the reasonable argument on IRC that this will break if
you have a / that GRUB doesn't understand but a /boot that it does,
which in general is supposed to be supported.  I withdraw this patch.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

