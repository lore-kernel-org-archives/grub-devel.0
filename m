Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PUHjb-0006KG-LB
	for mharc-grub-devel@gnu.org; Sun, 19 Dec 2010 06:47:27 -0500
Received: from [140.186.70.92] (port=58557 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PUHjZ-0006GQ-07
	for grub-devel@gnu.org; Sun, 19 Dec 2010 06:47:25 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PUHjX-0003cY-7a
	for grub-devel@gnu.org; Sun, 19 Dec 2010 06:47:24 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:39329)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PUHjW-0003cD-WA
	for grub-devel@gnu.org; Sun, 19 Dec 2010 06:47:23 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1PUHjQ-0000ns-L2; Sun, 19 Dec 2010 11:47:16 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1PUHjP-00065h-KP; Sun, 19 Dec 2010 11:47:15 +0000
Date: Sun, 19 Dec 2010 11:47:15 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: Thomas Schmidt <tschmidt@debian.org>, 606719-forwarded@bugs.debian.org
Message-ID: <20101219114715.GZ12396@riva.ucam.org>
Mail-Followup-To: Thomas Schmidt <tschmidt@debian.org>,
	606719-forwarded@bugs.debian.org, grub-devel@gnu.org,
	debian-release@lists.debian.org
References: <4D025316.4090300@debian.org>
	<20101210164002.GK2287@patate.is-a-geek.org>
	<20101211165102.GB7399@lupin.powdarrmonkey.net>
	<20101211170316.GN5063@radis.liafa.jussieu.fr>
	<4D04694F.5050706@debian.org> <1292150936.3881.15.camel@s710.lan>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1292150936.3881.15.camel@s710.lan>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: grub-devel@gnu.org, debian-release@lists.debian.org
Subject: Re: Bug#606719: "Normal" kernel being before the Xen hypervisor in
	Squeeze
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Dec 2010 11:47:26 -0000

On Sun, Dec 12, 2010 at 11:48:56AM +0100, Thomas Schmidt wrote:
> Am Sonntag, den 12.12.2010, 14:18 +0800 schrieb Thomas Goirand:
> > For me, it's a grave regression that can put a production environment
> > into big troubles, and it would deserved a RC for me, but because:
> > - of Julien's opinion
> > - that the RT should have the final word
> > - that I respect this view
> > - that delaying Squeeze just for this might not be a good idea
> > - not everyone really cares much about Xen in Debian
> > 
> > ... then I sent my report as a wishlist as requested.
> 
> I also agree that this needs to be resolved before the release and in my
> opinion this bugs severity should be at least important, if not critical
> because it will "break" Xen dom0 functionality of existing systems when
> they are upgraded from Lenny to Squeeze.
> 
> Of course this could be "fixed" by the user of the package by selecting
> an appropriate GRUB_DEFAULT value, but this is likely to break if new
> kernel versions are installed.
> 
> The appropriate fix is very simple, just rename /etc/grub.d/20_linux_xen
> to /etc/grub.d/09_linux_xen or some other number in the range of 06-09.

I'd prefer this to be decided upstream.  What do people on grub-devel
think?  It does make some sense that the default should be to use Xen if
it's present, IMO.

(See http://bugs.debian.org/606719 for the full history of this bug.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

