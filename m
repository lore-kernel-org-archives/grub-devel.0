Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NESZL-0003SA-U1
	for mharc-grub-devel@gnu.org; Sat, 28 Nov 2009 14:02:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NESZK-0003Rx-NL
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:02:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NESZG-0003OJ-65
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:02:54 -0500
Received: from [199.232.76.173] (port=51307 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NESZG-0003OC-3H
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:02:50 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41741 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NESZF-0007x5-HV
	for grub-devel@gnu.org; Sat, 28 Nov 2009 14:02:49 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NESZE-00019E-3E
	for grub-devel@gnu.org; Sat, 28 Nov 2009 20:02:48 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NESZD-0006gd-8g
	for grub-devel@gnu.org; Sat, 28 Nov 2009 20:02:47 +0100
Date: Sat, 28 Nov 2009 20:02:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091128190247.GB25683@thorin>
References: <20091125223104.GA1032@pina.cat> <20091126015335.GB32241@thorin>
	<20091126123144.GL6439@riva.ucam.org>
	<20091126125238.GA3511@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091126125238.GA3511@nubol.oskuro.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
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
X-List-Received-Date: Sat, 28 Nov 2009 19:02:55 -0000

On Thu, Nov 26, 2009 at 01:52:38PM +0100, Jordi Mallach wrote:
> On Thu, Nov 26, 2009 at 12:31:45PM +0000, Colin Watson wrote:
> > If nothing else, one could use something like 'msgunfmt - | msgfmt
> > --no-hash -'; but I'd expect that we'd want to generate separate .mo
> > files for /boot/grub anyway, since we don't need strings from util/ in
> > there.
> 
> Yes, we'd probably want to make two domains: grub and grub-kernel or
> whatever.

Are you sure we want that?  Some strings are shared.

(Btw, don't confuse non-util part with kernel part;  the GRUB kernel is just
a small part of the whole runtime)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


