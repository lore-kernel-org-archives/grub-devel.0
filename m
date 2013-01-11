Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TtmsQ-0001QG-DR
	for mharc-grub-devel@gnu.org; Fri, 11 Jan 2013 17:15:02 -0500
Received: from eggs.gnu.org ([208.118.235.92]:33525)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TtmsK-0001NL-Ks
	for grub-devel@gnu.org; Fri, 11 Jan 2013 17:15:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TtmsG-0008KT-P0
	for grub-devel@gnu.org; Fri, 11 Jan 2013 17:14:56 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:56884
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TtmsG-0008JN-JN
	for grub-devel@gnu.org; Fri, 11 Jan 2013 17:14:52 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1TtmsE-00039K-Rv
	for grub-devel@gnu.org; Fri, 11 Jan 2013 22:14:50 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1TtmsD-0006jK-SS
	for grub-devel@gnu.org; Fri, 11 Jan 2013 22:14:49 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 5B8C83E406B
	for <grub-devel@gnu.org>; Fri, 11 Jan 2013 22:14:49 +0000 (GMT)
Date: Fri, 11 Jan 2013 22:14:48 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: DSA GnuPG signatures
Message-ID: <20130111221447.GA26172@riva.dynamic.greenend.org.uk>
References: <50F07BFE.4050800@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <50F07BFE.4050800@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Fri, 11 Jan 2013 22:15:00 -0000

On Fri, Jan 11, 2013 at 09:54:22PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> 1) DSA keys only. RSA is more tricky since it needs padding and RSA
> should be progressively phased out, not put into new places due to some
> vulnerabilities (large classes of semiprimes are factorisable up to the
> point when a lot of care has to be taken to avoid them).

This is highly questionable.  DSA is particularly sensitive to
low-entropy situations and has various other systemic vulnerabilities
that RSA doesn't have, mainly to do with the extreme sensitivity of k.
For example, when Debian had its notorious OpenSSL vulnerability
involving poor random number generation, RSA keys that were generated on
a system with the vulnerability were indeed compromised; but DSA keys
were compromised even if they were only ever used to generate a single
signature on a system with the vulnerability!  Knowledge of even a few
bits of k is sufficient to recover a DSA private key if you collect a
relatively small number of signatures made by that key (say, rather less
than the number of modules shipped by GRUB).  This is the sort of thing
that makes me want to avoid a cipher, particularly for something like
GRUB where it's quite possible that you might find yourself needing to
sign things in situations where only limited entropy is available, even
though the key might well have been generated in better conditions.

RSA with a decent key length is perfectly fine and there is no call that
I'm aware of to phase it out.  Rather to the contrary, DSA is the one
that I would normally prefer to avoid except where dictated by
compatibility considerations.

Assuming that the semiprimes you're referring to are those in
https://en.wikipedia.org/wiki/RSA_numbers, nobody appears to have got
any further than 768 bits.  That would be a tiny key by modern
standards; I've been using 4096 bits everywhere for a few years now, and
of course the difficulty of factoring scales up much faster than
linearly in the key length.  I am not aware (and
https://en.wikipedia.org/wiki/RSA_%28algorithm%29#Integer_factorization_a=
nd_RSA_problem
would appear to agree) of any suggestions that >=3D4096-bit keys might be
considered weak any time soon.

Please reconsider.

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

