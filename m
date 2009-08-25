Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg23T-0001Um-9f
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 15:51:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg23R-0001S0-6g
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:51:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg23N-0001MT-4L
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:51:40 -0400
Received: from [199.232.76.173] (port=55329 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg23M-0001M3-Mi
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:51:36 -0400
Received: from mx20.gnu.org ([199.232.41.8]:37294)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <fzielcke@z-51.de>) id 1Mg1zf-0002OI-Lx
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:47:47 -0400
Received: from moutng.kundenserver.de ([212.227.17.8])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mg1ze-0002Ee-RE
	for grub-devel@gnu.org; Tue, 25 Aug 2009 15:47:47 -0400
Received: from [85.180.29.247] (e180029247.adsl.alicedsl.de [85.180.29.247])
	by mrelayeu.kundenserver.de (node=mrbap0) with ESMTP (Nemesis)
	id 0MKsym-1Mg1zb2BBD-000lcI; Tue, 25 Aug 2009 21:47:43 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20090825193512.GB21518@thorin>
References: <1244062540.20653.11.camel@mj> <1244067102.3407.51.camel@fz.local>
	<d7ead6de0906110909s32ad2c4awdbeff98d9efbf3ca@mail.gmail.com>
	<1248260661.3517.7.camel@fz.local> <1250617493.3810.15.camel@mj>
	<d7ead6de0908181053l6118a575va407959826cd7339@mail.gmail.com>
	<20090819151821.GC7859@thorin> <1250806721.2668.62.camel@mj>
	<1251015769.3612.3.camel@fz.local> <20090823110321.GM4130@thorin>
	<20090825193512.GB21518@thorin>
Content-Type: text/plain
Date: Tue, 25 Aug 2009 21:47:42 +0200
Message-Id: <1251229662.30754.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.27.90 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19WrdaXD0hJdJibX4ItOfjPXNl2ddNQd3+m3Ec
	T7EKsQLAB/T036kRwbCMfJU8zE7g/0BSUHhadKBLQGvbm+N7Uu
	3u630kFElqTyPU5ImVEobFuWWlH6QNg
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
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
X-List-Received-Date: Tue, 25 Aug 2009 19:51:41 -0000

Am Dienstag, den 25.08.2009, 21:35 +0200 schrieb Robert Millan:
> On Sun, Aug 23, 2009 at 01:03:21PM +0200, Robert Millan wrote:
> > On Sun, Aug 23, 2009 at 10:22:49AM +0200, Felix Zielcke wrote:
> > > Am Donnerstag, den 20.08.2009, 18:18 -0400 schrieb Pavel Roskin:
> > > > 
> > > > Fine with me.   Just please don't rely on existence of modules.
> > > 
> > > Here's now a patch which moves the check for vbe.mod from 00_header to
> > > grub-mkconfig and enables gfxterm if it's found.
> > 
> > Just a min, I think Pavel's concern about reliing on existence of modules was
> > resolved with this commit:
> > 
> > 2009-08-21  Pavel Roskin  <proski@gnu.org>
> > 
> >         * Makefile.in (install-local): When checking if a file is in the
> >         build directory, use "test -e" to detect symlinks.
> > 
> >         * Makefile.in (install-local): Remove all files in
> >         $(DESTDIR)$(pkglibdir) before installing new files there.
> > 
> > Pavel, if you could confirm that you're ok with checking for module
> > existance, maybe Felix' patch can be made simpler.
> 
> I checked Felix' patch, which checks for module existance, and I
> believe that there's currently no problem with it.  This is based on
> private conversation with Pavel, which led to the commit I'm quoting
> in this mail (see above).
> 
> Felix, please go ahead and commit it.  I don't think there's anything
> wrong, but if there is we can still fix it afterwards.
> 

Commited. I don't have either an idea how to do it differently.



