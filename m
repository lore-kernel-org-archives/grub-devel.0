Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3S1k-00088K-8o
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 06:14:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3S1h-00087B-LQ
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:14:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3S1c-00084w-Lw
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:14:40 -0400
Received: from [199.232.76.173] (port=55601 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3S1c-00084i-BJ
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:14:36 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:34683 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N3S1b-0000Mo-RU
	for grub-devel@gnu.org; Thu, 29 Oct 2009 06:14:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3S1a-0004Wy-BM
	for grub-devel@gnu.org; Thu, 29 Oct 2009 11:14:34 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N3S1Z-0002DA-S3
	for grub-devel@gnu.org; Thu, 29 Oct 2009 11:14:33 +0100
Date: Thu, 29 Oct 2009 11:14:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20091029101433.GA8145@thorin>
References: <20091026161638.GA9371@thorin> <20091028231622.GA19287@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091028231622.GA19287@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Add -nostdinc to TARGET_CFLAGS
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
X-List-Received-Date: Thu, 29 Oct 2009 10:14:41 -0000


It appears that -nostdinc also excludes GCC internal header directory (for
e.g. stdarg.h), which I didn't expect.

Does someone know a clean way to resolve this?  A quick check at GCC
command-line options didn't reveal a way to explicitly include that
directory afterwards without knowing its path.

I.e. something similar to `gcc -print-file-name=libgcc.a`

On Thu, Oct 29, 2009 at 12:16:23AM +0100, Robert Millan wrote:
> 
> Committed then.
> 
> On Mon, Oct 26, 2009 at 05:16:38PM +0100, Robert Millan wrote:
> > 
> > It should be pretty obvious that we don't want to use system headers when
> > building target, but we've been for so long without this flag that I want
> > to make sure.
> > 
> > Does anyone see a problem with it?
> > 
> > -- 
> > Robert Millan
> > 
> >   The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
> >   how) you may access your data; but nobody's threatening your freedom: we
> >   still allow you to remove your data and not access it at all."
> 
> > 
> > $ bzr diff -r 1768..1769 bzr+ssh://bzr.savannah.gnu.org/grub/people/robertmh/lib-linux/Makefile.in
> > 
> > 2009-10-26  Robert Millan  <rmh.grub@aybabtu.com>
> > 
> > 	* Makefile.in (TARGET_CPPFLAGS): Add `-nostdinc'.
> > 
> > === modified file 'Makefile.in'
> > --- Makefile.in	2009-10-06 00:04:32 +0000
> > +++ Makefile.in	2009-10-23 13:31:15 +0000
> > @@ -75,7 +75,7 @@
> >  TARGET_MODULE_FORMAT = @TARGET_MODULE_FORMAT@
> >  TARGET_APPLE_CC = @TARGET_APPLE_CC@
> >  OBJCONV = @OBJCONV@
> > -TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -I$(builddir) -I$(builddir)/include -I$(srcdir)/include \
> > +TARGET_CPPFLAGS = @TARGET_CPPFLAGS@ -nostdinc -I$(builddir) -I$(builddir)/include -I$(srcdir)/include \
> >  	-Wall -W
> >  TARGET_LDFLAGS = @TARGET_LDFLAGS@
> >  TARGET_IMG_LDSCRIPT = @TARGET_IMG_LDSCRIPT@
> > 
> 
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> -- 
> Robert Millan
> 
>   The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>   how) you may access your data; but nobody's threatening your freedom: we
>   still allow you to remove your data and not access it at all."

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


