Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg1ng-00052Q-R7
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 15:35:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg1nf-00052I-07
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:35:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg1na-00051h-I5
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:35:22 -0400
Received: from [199.232.76.173] (port=51558 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg1na-00051e-Ct
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:35:18 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:55731 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1Mg1nW-0006VP-Q3; Tue, 25 Aug 2009 15:35:15 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Mg1nU-0008LK-L3; Tue, 25 Aug 2009 21:35:12 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1Mg1nU-0005ci-1a; Tue, 25 Aug 2009 21:35:12 +0200
Date: Tue, 25 Aug 2009 21:35:12 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090825193512.GB21518@thorin>
References: <1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
	<1251015769.3612.3.camel@fz.local> <20090823110321.GM4130@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090823110321.GM4130@thorin>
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
X-List-Received-Date: Tue, 25 Aug 2009 19:35:23 -0000

On Sun, Aug 23, 2009 at 01:03:21PM +0200, Robert Millan wrote:
> On Sun, Aug 23, 2009 at 10:22:49AM +0200, Felix Zielcke wrote:
> > Am Donnerstag, den 20.08.2009, 18:18 -0400 schrieb Pavel Roskin:
> > > 
> > > Fine with me.   Just please don't rely on existence of modules.
> > 
> > Here's now a patch which moves the check for vbe.mod from 00_header to
> > grub-mkconfig and enables gfxterm if it's found.
> 
> Just a min, I think Pavel's concern about reliing on existence of modules was
> resolved with this commit:
> 
> 2009-08-21  Pavel Roskin  <proski@gnu.org>
> 
>         * Makefile.in (install-local): When checking if a file is in the
>         build directory, use "test -e" to detect symlinks.
> 
>         * Makefile.in (install-local): Remove all files in
>         $(DESTDIR)$(pkglibdir) before installing new files there.
> 
> Pavel, if you could confirm that you're ok with checking for module
> existance, maybe Felix' patch can be made simpler.

I checked Felix' patch, which checks for module existance, and I
believe that there's currently no problem with it.  This is based on
private conversation with Pavel, which led to the commit I'm quoting
in this mail (see above).

Felix, please go ahead and commit it.  I don't think there's anything
wrong, but if there is we can still fix it afterwards.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


