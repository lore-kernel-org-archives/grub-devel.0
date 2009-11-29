Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NEfxc-0005oB-Cw
	for mharc-grub-devel@gnu.org; Sun, 29 Nov 2009 04:20:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NEfxa-0005mf-9Z
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:20:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NEfxV-0005lb-Hm
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:20:49 -0500
Received: from [199.232.76.173] (port=51146 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NEfxV-0005lY-D9
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:20:45 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:52319)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NEfxV-00038c-2b
	for grub-devel@gnu.org; Sun, 29 Nov 2009 04:20:45 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NEfxU-0005wE-Hz
	for grub-devel@gnu.org; Sun, 29 Nov 2009 09:20:44 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NEfxS-0005e1-00; Sun, 29 Nov 2009 09:20:42 +0000
Date: Sun, 29 Nov 2009 09:20:41 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091129092036.GZ6439@riva.ucam.org>
References: <20091125223104.GA1032@pina.cat> <20091126015335.GB32241@thorin>
	<20091126123144.GL6439@riva.ucam.org>
	<20091126125238.GA3511@nubol.oskuro.net>
	<20091128190247.GB25683@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091128190247.GB25683@thorin>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: --no-hash in msgmft
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Nov 2009 09:20:50 -0000

On Sat, Nov 28, 2009 at 08:02:47PM +0100, Robert Millan wrote:
> On Thu, Nov 26, 2009 at 01:52:38PM +0100, Jordi Mallach wrote:
> > On Thu, Nov 26, 2009 at 12:31:45PM +0000, Colin Watson wrote:
> > > If nothing else, one could use something like 'msgunfmt - | msgfmt
> > > --no-hash -'; but I'd expect that we'd want to generate separate .mo
> > > files for /boot/grub anyway, since we don't need strings from util/ in
> > > there.
> > 
> > Yes, we'd probably want to make two domains: grub and grub-kernel or
> > whatever.
> 
> Are you sure we want that?  Some strings are shared.

Having two domains for the output .mo files doesn't necessarily mean
that you have to have separate .po files. I agree that we ought to have
a single domain for the .po files.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


