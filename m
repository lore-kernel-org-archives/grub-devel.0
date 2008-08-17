Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUlBp-00027o-3M
	for mharc-grub-devel@gnu.org; Sun, 17 Aug 2008 12:33:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUlBn-00026r-Fo
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:33:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUlBl-00025v-1K
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:33:10 -0400
Received: from [199.232.76.173] (port=56216 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUlBk-00025c-Ro
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:33:08 -0400
Received: from aybabtu.com ([69.60.117.155]:52999)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUlBh-0007IX-Ji
	for grub-devel@gnu.org; Sun, 17 Aug 2008 12:33:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUl3A-0007dN-Iu
	for grub-devel@gnu.org; Sun, 17 Aug 2008 18:24:16 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUlAU-0001lZ-6t
	for grub-devel@gnu.org; Sun, 17 Aug 2008 18:31:50 +0200
Date: Sun, 17 Aug 2008 18:31:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080817163150.GA10862@thorin>
References: <48A05D25.6040209@nic.fi> <20080811212418.GC6883@thorin>
	<20080811220723.GA22204@thorin> <20080812132515.GA13942@thorin>
	<20080812162915.GA8518@thorin> <20080812223815.GA3141@thorin>
	<20080812234430.GA12880@thorin> <87skt8245g.fsf@xs4all.nl>
	<20080813195109.GA22009@thorin> <87r68p10ba.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87r68p10ba.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] decouple mmap parsing and implement Multiboot mmap in
	the loader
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
X-List-Received-Date: Sun, 17 Aug 2008 16:33:11 -0000


Committed.

On Sat, Aug 16, 2008 at 04:50:17PM +0200, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > On Wed, Aug 13, 2008 at 07:52:59PM +0200, Marco Gerards wrote:
> >> >  #include <grub/types.h>
> >> >  #include <grub/symbol.h>
> >> > +#include <grub/multiboot.h>	/* For struct grub_mmap_entry, which is also
> >> > +				   needed by Multiboot.  */
> >> 
> >> Isn't it better to split the header file?  This seems like a hack.
> >
> > The definition is part of the Multiboot spec, so it really needs to be present
> > in multiboot.h.
> >
> > We could also define it separately as grub_mmap_entry in multiboot.h and keep
> > the grub_machine_mmap_entry definition in pc/init.h.  Then other arches could
> > have their own grub_machine_mmap_entry variant which _does_ differ from
> > grub_mmap_entry (like coreboot).
> >
> > What do you think?
> 
> This sounds fine to me.
>    
> >> > Index: loader/i386/pc/multiboot.c
> >> > ===================================================================
> >> > --- loader/i386/pc/multiboot.c	(revision 1802)
> >> > +++ loader/i386/pc/multiboot.c	(working copy)
> >> > @@ -78,14 +78,60 @@
> >> >        grub_free ((void *) mbi->cmdline);
> >> >        grub_free (mbi);
> >> >      }
> >> > -
> >> > -
> >> > +  
> >> 
> >> Hm? :-)
> >
> > Some minor janitor work ;-)
> 
> :-)
> 
> --
> Marco
> 
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
> 

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


