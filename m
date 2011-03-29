Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q4abH-0005PC-8q
	for mharc-grub-devel@gnu.org; Tue, 29 Mar 2011 11:12:55 -0400
Received: from [140.186.70.92] (port=52209 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q4abE-0005OS-TD
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:12:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q4abD-0001rY-1H
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:12:52 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:36190)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q4abC-0001rS-Of
	for grub-devel@gnu.org; Tue, 29 Mar 2011 11:12:50 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q4ab8-0002oI-86; Tue, 29 Mar 2011 15:12:49 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Q4aaq-0006So-Nf; Tue, 29 Mar 2011 16:12:28 +0100
Date: Tue, 29 Mar 2011 16:12:27 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: =?iso-8859-1?Q?P=E1draig?= Brady <P@draigBrady.com>
Message-ID: <20110329151227.GL9163@riva.ucam.org>
References: <20110329124031.GK9163@riva.ucam.org>
	<4D91DA91.4090108@draigBrady.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4D91DA91.4090108@draigBrady.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.142
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Improve documentation of BIOS installation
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
X-List-Received-Date: Tue, 29 Mar 2011 15:12:54 -0000

On Tue, Mar 29, 2011 at 02:11:45PM +0100, Pádraig Brady wrote:
> On 29/03/11 13:40, Colin Watson wrote:
> > +@node BIOS installation
> > +@section BIOS installation
> 
> This is a good summary.

Thanks.  I've incorporated some feedback from Vladimir and committed
this.

Vladimir and I disagreed a bit over what the traditional partition table
scheme should be called.  Other parts of the GRUB manual describe it as
"msdos", which is also the identifier used in GNU Parted's UI; and he
pointed out that MBR is also used to refer to sector 0.  I'm
uncomfortable with the lower case there, and I also don't like
attributing the scheme to a single company and (proprietary) operating
system in a GNU manual.

The GNU Parted manual uses "MS-DOS" in a number of places where prose is
more suitable than the identifier, although some of the documentation it
should have has "moved" to the non-existent "GNU Storage Guide".

http://en.wikipedia.org/wiki/Master_Boot_Record talks about the "MBR
partition table scheme", although I haven't checked to see whether
that's long-lived terminology on Wikipedia.

The GPT specification uses MBR in both senses: it refers to the "MBR
disk layout", and also to the MBR which may be located at LBA 0.  I like
this terminology because it's company- and OS-neutral, although it does
require careful phrasing in order to be clear.

Does anyone have preferences here?  I left it as "MBR" in my commit for
the time being, although there may well be scope for a rephrasing
through the whole manual.

> > +(called by
> > +various names, such as the "boot track", "MBR gap", or "embedding area", and
> > +which is usually at least 31 KiB),
> 
> Maybe mention the original name/reason; "DOS compatibility region"

Vladimir's reaction was that a casual reader might think "Huh?  What
does this have to do with compatibility".  Do you have a reference for
this being the original name?

> I'll link to this node from http://www.pixelbeat.org/docs/disk/
> when it appears on line.

  http://www.gnu.org/software/grub/manual/grub.html#BIOS-installation

You might like to link to (or contribute to!)
http://www.gnu.org/software/grub/manual/grub.html#Images as well, in the
context of your document.

Cheers,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

