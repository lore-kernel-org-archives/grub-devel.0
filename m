Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vpz9R-0007Zy-T8
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 06:37:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37985)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vpz9P-0007YD-CE
	for grub-devel@gnu.org; Mon, 09 Dec 2013 06:37:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vpz9K-0007IQ-QY
	for grub-devel@gnu.org; Mon, 09 Dec 2013 06:37:23 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:58238
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vpz9K-0007IJ-KN
	for grub-devel@gnu.org; Mon, 09 Dec 2013 06:37:18 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Vpz9J-00085F-5M
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:37:17 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vpz9I-00068R-4m
	for grub-devel@gnu.org; Mon, 09 Dec 2013 11:37:16 +0000
Date: Mon, 9 Dec 2013 11:37:14 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Behaviour if GRUB_ENABLE_CRYPTODISK is unset?
Message-ID: <20131209113714.GA23493@riva.ucam.org>
References: <20131207132726.GA28299@riva.ucam.org> <52A32779.9030604@gmail.com>
	<20131207140058.GB28299@riva.ucam.org>
	<8DA92A3A-4743-4924-932E-CDD51EAE9303@colorremedies.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8DA92A3A-4743-4924-932E-CDD51EAE9303@colorremedies.com>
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
X-List-Received-Date: Mon, 09 Dec 2013 11:37:24 -0000

On Sat, Dec 07, 2013 at 04:42:02PM -0700, Chris Murphy wrote:
> Encrypted /boot seems to be an edge case, at least for x86 UEFI
[...]

GRUB supports many platforms; an issue with a single one, even if it's
common, doesn't in general mean we shouldn't take straightforward
measures to improve things for others.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

