Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JmaSG-00064K-Ef
	for mharc-grub-devel@gnu.org; Thu, 17 Apr 2008 16:11:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JmaSE-000635-IU
	for grub-devel@gnu.org; Thu, 17 Apr 2008 16:11:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JmaSD-00062M-0w
	for grub-devel@gnu.org; Thu, 17 Apr 2008 16:11:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JmaSC-000625-Up
	for grub-devel@gnu.org; Thu, 17 Apr 2008 16:11:32 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JmaSA-0003DN-TL
	for grub-devel@gnu.org; Thu, 17 Apr 2008 16:11:31 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JmaS9-0001qs-MR
	for grub-devel@gnu.org; Thu, 17 Apr 2008 22:11:30 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JmaRn-0003dG-MA
	for grub-devel@gnu.org; Thu, 17 Apr 2008 22:11:07 +0200
Date: Thu, 17 Apr 2008 22:11:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080417201107.GB13794@thorin>
References: <1208212240.3971.48.camel@localhost.localdomain>
	<20080415133805.GG21548@thorin>
	<1208433201.770.43.camel@localhost.localdomain>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1208433201.770.43.camel@localhost.localdomain>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Make gdb debugging a bit less painful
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
X-List-Received-Date: Thu, 17 Apr 2008 20:11:34 -0000

On Thu, Apr 17, 2008 at 01:53:21PM +0200, Lubomir Kundrak wrote:
> 
> On Tue, 2008-04-15 at 15:38 +0200, Robert Millan wrote:
> > On Tue, Apr 15, 2008 at 12:30:40AM +0200, Lubomir Kundrak wrote:
> > > diff -rup grub-1.95.orig/kern/main.c grub-1.95/kern/main.c
> > > --- grub-1.95.orig/kern/main.c	2007-01-29 15:31:36.000000000 +0100
> > > +++ grub-1.95/kern/main.c	2007-01-30 18:29:55.000000000 +0100
> > > @@ -106,6 +106,14 @@ grub_load_normal_mode (void)
> > >    grub_errno = GRUB_ERR_NONE;
> > >  }
> > >  
> > > +#ifndef GRUB_UTIL
> > > +/*
> > > + * Let GDB find the stack top
> > > + */
> > > +void
> > > +main (void) __attribute__ ((alias("grub_main")));
> > > +#endif
> > 
> > grub_main() isn't always the function we want for top of the stack.  For
> > example cmain() in kern/ieee1275/cmain.c does quite a bit of things already.
> > 
> > I'm not sure what would be an ellegant way to solve this... :-/
> 
> Well, then more preprocessor conditionals come into play. Wold there be
> any problems with that?

Now that I think of it, is there any reason for doing all the cmain()
cruft before grub_main() ?  Getting to grub_main() only requires a working
stack, which we have, and grub_main() inmediately returns control back to
architecture-specific code in grub_machine_init().

So why not move from:

  _start -> cmain -> grub_main

to:

  _start -> grub_main -> grub_machine_init -> cmain

?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


