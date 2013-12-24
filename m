Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VvGmw-0001gX-QI
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 20:28:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36212)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VvGmt-0001fW-JL
	for grub-devel@gnu.org; Mon, 23 Dec 2013 20:28:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VvGmq-0007WX-Rn
	for grub-devel@gnu.org; Mon, 23 Dec 2013 20:27:59 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:59117
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VvGmq-0007WQ-Lg
	for grub-devel@gnu.org; Mon, 23 Dec 2013 20:27:56 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VvGml-00051y-3v
	for grub-devel@gnu.org; Tue, 24 Dec 2013 01:27:55 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VvGmc-0007mK-BG
	for grub-devel@gnu.org; Tue, 24 Dec 2013 01:27:42 +0000
Date: Tue, 24 Dec 2013 01:27:41 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Breakage from grub-mkconfig changes for grub-file
Message-ID: <20131224012741.GA29846@riva.ucam.org>
References: <20131223220141.GA25169@riva.ucam.org> <52B8B772.9040007@gmail.com>
	<20131224003444.GA28338@riva.ucam.org> <52B8D77A.8070904@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52B8D77A.8070904@gmail.com>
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
X-List-Received-Date: Tue, 24 Dec 2013 01:28:00 -0000

On Tue, Dec 24, 2013 at 01:38:18AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 24.12.2013 01:34, Colin Watson wrote:
> > On Mon, Dec 23, 2013 at 11:21:38PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> >> The idea was that platform-independent scripts were still runnable,
> >> they'll just produce the same output N times and this list is just an
> >> optimisations, specially to avoid running os-prober N times.
> > 
> > Granted, but in some cases those scripts might not be idempotent:
> > consider a user-written "42_custom" (or whatever) script that adds a
> > menu entry, for instance.
> 
> Only one instance of it will be included on runtime.

Well, OK, but is there really no possible grub.cfg code that would be
non-idempotent?  Besides, people already complain about generated
grub.cfg files being noisy. :-)

> >> The alternative will be to have something along the lines of different
> >> hashbang or implementing this functionality as sh functions.
> > 
> > How about this simpler option: any script that needs to be run for each
> > platform could have a magic comment that we grep for in grub-mkconfig.
> 
> It's certainely a possibility even though I'm not a fan of magic comments.

Nor I, normally, but they seem like a reasonable option here.

> >>>   We should rationalise this before issuing anything as part of a stable
> >>>   release, perhaps by adopting the same target_cpu/platform terminology
> >>>   used in the build system.  Furthermore, if we made the namespaces
> >>>   match up then it would be fairly straightforward to only run grub.d
> >>>   scripts for platforms for which we have installed GRUB modules, which
> >>>   seems as though it would be sensible.
> >>
> >> GRUB platform names don't match with the OS compatibility. On x86 other
> >> than xen you can use the same kernel on all the platforms. On ARM, for
> >> what is arm-uboot platform for us may require different kernels for
> >> different hardware.
> > 
> > OK, but if it is a different concept then it should have a different
> > name, not "platform" - otherwise it just seems confusing.
> 
> Agreed. Do you have an idea for name?

Hmm.  Maybe GRUB_OS_KERNEL_TYPE or GRUB_EXPECTED_KERNEL or something?
(We would also want to avoid confusion with the GRUB kernel.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

