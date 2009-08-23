Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfArL-0004Ql-Hu
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 07:03:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfArK-0004Ps-2D
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:03:38 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfArF-0004NO-1G
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:03:37 -0400
Received: from [199.232.76.173] (port=57070 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfArE-0004NC-SR
	for grub-devel@gnu.org; Sun, 23 Aug 2009 07:03:32 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:57850 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1MfAr7-0006Vn-MD; Sun, 23 Aug 2009 07:03:26 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MfAr3-0007jA-V4; Sun, 23 Aug 2009 13:03:22 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1MfAr3-0001x5-DR; Sun, 23 Aug 2009 13:03:21 +0200
Date: Sun, 23 Aug 2009 13:03:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823110321.GM4130@thorin>
References: <1244022215.3429.17.camel@fz.local> <1244062540.20653.11.camel@mj>
	<1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
	<1251015769.3612.3.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1251015769.3612.3.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Pavel Roskin <proski@gnu.org>
Subject: Re: grub-mkconfig fails on every non i386-pc because of gfxterm/vbe
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 23 Aug 2009 11:03:38 -0000

On Sun, Aug 23, 2009 at 10:22:49AM +0200, Felix Zielcke wrote:
> Am Donnerstag, den 20.08.2009, 18:18 -0400 schrieb Pavel Roskin:
> > On Wed, 2009-08-19 at 17:18 +0200, Robert Millan wrote:
> > 
> > > The eye candy is nice but not so important.  For me, gfxterm should be
> > > default on platforms where it's available, because it implements UTF-8,
> > > which is necessary to support l10n.
> > 
> > Fine with me.   Just please don't rely on existence of modules.
> > 
> 
> Here's now a patch which moves the check for vbe.mod from 00_header to
> grub-mkconfig and enables gfxterm if it's found.

Just a min, I think Pavel's concern about reliing on existence of modules was
resolved with this commit:

2009-08-21  Pavel Roskin  <proski@gnu.org>

        * Makefile.in (install-local): When checking if a file is in the
        build directory, use "test -e" to detect symlinks.

        * Makefile.in (install-local): Remove all files in
        $(DESTDIR)$(pkglibdir) before installing new files there.

Pavel, if you could confirm that you're ok with checking for module
existance, maybe Felix' patch can be made simpler.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


