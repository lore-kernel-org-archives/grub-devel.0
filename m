Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VwNln-0006YS-8n
	for mharc-grub-devel@gnu.org; Thu, 26 Dec 2013 22:07:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48782)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VwNlk-0006Xd-Qe
	for grub-devel@gnu.org; Thu, 26 Dec 2013 22:07:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VwNlk-0003hK-1N
	for grub-devel@gnu.org; Thu, 26 Dec 2013 22:07:24 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:50768
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VwNlj-0003hD-S0
	for grub-devel@gnu.org; Thu, 26 Dec 2013 22:07:23 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VwNli-0000b0-Pd
	for grub-devel@gnu.org; Fri, 27 Dec 2013 03:07:22 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VwNli-0006Uf-0M
	for grub-devel@gnu.org; Fri, 27 Dec 2013 03:07:22 +0000
Date: Fri, 27 Dec 2013 03:07:20 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: NEWS (Re: grub-2.02~beta2 happened)
Message-ID: <20131227030720.GB24618@riva.ucam.org>
References: <52B9F91D.6040602@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52B9F91D.6040602@gmail.com>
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
X-List-Received-Date: Fri, 27 Dec 2013 03:07:25 -0000

On Tue, Dec 24, 2013 at 10:14:05PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> - NEWS needs contents.

I've just waded through a little over 8000 lines of ChangeLog, and
distilled that down into NEWS entries as best as I could; see commit
30a338460ad97c190502a1067979dac2fc548f16.  The things I've chosen to
document here probably reflect my interests somewhat, so please do look
it over and see if I've left out anything important.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

