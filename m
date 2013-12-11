Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vqjfo-0007ha-15
	for mharc-grub-devel@gnu.org; Wed, 11 Dec 2013 08:17:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54889)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vqjfi-0007Z7-1T
	for grub-devel@gnu.org; Wed, 11 Dec 2013 08:17:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vqjfg-0008HU-Kl
	for grub-devel@gnu.org; Wed, 11 Dec 2013 08:17:49 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:34747
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vqjfg-0008HQ-EX
	for grub-devel@gnu.org; Wed, 11 Dec 2013 08:17:48 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1Vqjff-0005Hc-JM
	for grub-devel@gnu.org; Wed, 11 Dec 2013 13:17:47 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1Vqjfe-0003Hw-N4
	for grub-devel@gnu.org; Wed, 11 Dec 2013 13:17:46 +0000
Date: Wed, 11 Dec 2013 13:17:45 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Quick question?
Message-ID: <20131211131745.GA12547@riva.ucam.org>
References: <67BFA875989E5748A862DFF55409F2A21B14004F@IRSMSX104.ger.corp.intel.com>
	<20131209201036.17dc5a34@opensuse.site>
	<67BFA875989E5748A862DFF55409F2A21B1404E4@IRSMSX104.ger.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <67BFA875989E5748A862DFF55409F2A21B1404E4@IRSMSX104.ger.corp.intel.com>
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
X-List-Received-Date: Wed, 11 Dec 2013 13:17:54 -0000

On Tue, Dec 10, 2013 at 12:40:28PM +0000, Stojsavljevic, Zoran wrote:
> Version #5536. 

There isn't a direct equivalent of "bzr revno" in git (for what I've
always felt are spurious reasons, but anyway).  "git describe --tags
HEAD", or just the SHA-1 of the tip commit, are generally reasonable
approaches depending on what you're trying to do.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

