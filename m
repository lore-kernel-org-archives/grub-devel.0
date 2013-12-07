Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VpIRN-0007sZ-3h
	for mharc-grub-devel@gnu.org; Sat, 07 Dec 2013 09:01:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VpIRK-0007sR-CC
	for grub-devel@gnu.org; Sat, 07 Dec 2013 09:01:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VpIRJ-0004nb-Fr
	for grub-devel@gnu.org; Sat, 07 Dec 2013 09:01:02 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:49970
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VpIRJ-0004nT-9h
	for grub-devel@gnu.org; Sat, 07 Dec 2013 09:01:01 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VpIRI-0007PH-D2
	for grub-devel@gnu.org; Sat, 07 Dec 2013 14:01:00 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VpIRH-0007bI-Ld
	for grub-devel@gnu.org; Sat, 07 Dec 2013 14:00:59 +0000
Date: Sat, 7 Dec 2013 14:00:58 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Behaviour if GRUB_ENABLE_CRYPTODISK is unset?
Message-ID: <20131207140058.GB28299@riva.ucam.org>
References: <20131207132726.GA28299@riva.ucam.org> <52A32779.9030604@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52A32779.9030604@gmail.com>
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
X-List-Received-Date: Sat, 07 Dec 2013 14:01:03 -0000

On Sat, Dec 07, 2013 at 02:49:45PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 07.12.2013 14:27, Colin Watson wrote:
> > I've never totally understood why GRUB_ENABLE_CRYPTODISK is optional to
> > begin with; it seems like a bit of a "do you want things to work? [y/N]"
> > option to me.  My preferred approach would be to delete the option. 
> 
> Cryptodisk support is allowed to ask user for password which is not
> possible for unattended systems.
> E.g. in old config GRUB was looking for unifont under /usr/share. If you
> make cryptodisk default a server doing this would stop in password
> prompt rather than skipping unifont and going to text mode and
> continuing booting.

OK.  I get that we don't necessarily want to be noisy if it's just for
something optional.  But if somebody's /boot is on LUKS, it would be
nice to tell them how to enable support for that rather than just having
grub-mkconfig fail, right?  I think grub-install already gives specific
instructions, so we could do that in grub-mkconfig too.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

