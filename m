Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ViT8O-0004Zi-J2
	for mharc-grub-devel@gnu.org; Mon, 18 Nov 2013 13:01:16 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViT8I-0004XU-9o
	for grub-devel@gnu.org; Mon, 18 Nov 2013 13:01:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViT8B-0001Sg-B8
	for grub-devel@gnu.org; Mon, 18 Nov 2013 13:01:10 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:46440
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViT8B-0001SX-5W
	for grub-devel@gnu.org; Mon, 18 Nov 2013 13:01:03 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1ViT89-0002GO-SI
	for grub-devel@gnu.org; Mon, 18 Nov 2013 18:01:01 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1ViT88-000702-QF
	for grub-devel@gnu.org; Mon, 18 Nov 2013 18:01:00 +0000
Date: Mon, 18 Nov 2013 18:00:59 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Broken gfxterm_menu tests
Message-ID: <20131118180059.GB22921@riva.ucam.org>
References: <20131118152359.GA22921@riva.ucam.org> <528A3BE5.1010507@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <528A3BE5.1010507@gmail.com>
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
X-List-Received-Date: Mon, 18 Nov 2013 18:01:15 -0000

On Mon, Nov 18, 2013 at 05:10:13PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Colin Watson wrote:
> > Is this specific to my environment, or is it happening for everyone?  In
> > the latter case I guess the checksums ought to be updated.
> 
> Judging by your other commits you don't have locales installed. The
> tests you point check for gettext among other things.

I certainly have locales installed in general, but since I'm running
from a clean git checkout I don't have po/*.po in place.  Are you saying
that that would cause this failure?

I think our tests should pass when run from a clean git checkout,
without needing to fetch translations from an external source.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

