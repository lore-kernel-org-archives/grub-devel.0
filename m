Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaX1l-0008Aw-8N
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 11:43:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaX1j-0008AO-TI
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:43:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaX1f-00088d-EL
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:43:11 -0400
Received: from [199.232.76.173] (port=52742 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaX1f-00088Y-5b
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:43:07 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:54460 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MaX1e-0007Ue-OE
	for grub-devel@gnu.org; Mon, 10 Aug 2009 11:43:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaX1G-0003g9-KX
	for grub-devel@gnu.org; Mon, 10 Aug 2009 17:42:42 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MaX1G-00046d-21
	for grub-devel@gnu.org; Mon, 10 Aug 2009 17:42:42 +0200
Date: Mon, 10 Aug 2009 17:42:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090810154241.GF11134@thorin>
References: <20090801134014.GA22565@thorin>
	<d7ead6de0908010649g1c87a325jc7bfd3347b23506a@mail.gmail.com>
	<20090801142852.GC22989@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20090801142852.GC22989@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] fix usability problem in FreeBSD loader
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
X-List-Received-Date: Mon, 10 Aug 2009 15:43:12 -0000


Committed.

On Sat, Aug 01, 2009 at 04:28:52PM +0200, Robert Millan wrote:
> On Sat, Aug 01, 2009 at 03:49:15PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > On Sat, Aug 1, 2009 at 3:40 PM, Robert Millan<rmh@aybabtu.com> wrote:
> > >
> > > There's a minor usability problem with FreeBSD loader.  E.g. if user runs
> > > freebsd_module first, the error message is confusing.
> > >
> > -static int kernel_type;
> > +static int kernel_type; /* 0 == KERNEL_TYPE_NONE */
> > I would prefer either
> > static int kernel_type = KERNEL_TYPE_NONE;
> 
> Ok.
> 
> > And it would be better to use an enum here rather than defines.
> 
> I'll fix that too.
> 
> > +                      "You need to load the kernel first.");
> > +
> >    if (kernel_type != KERNEL_TYPE_FREEBSD)
> >      return grub_error (GRUB_ERR_BAD_ARGUMENT,
> >                        "only freebsd support module");
> > It seems that we have a bitrot in error message styles. We should
> > agree on one style and use it everywhere
> 
> This error message, in particular, is copied from linux.c.  I think we
> should capitalize the first letter of a phrase every time.  I'll fix
> the other messages in this file too.
> 
> -- 
> Robert Millan
> 
>   The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>   how) you may access your data; but nobody's threatening your freedom: we
>   still allow you to remove your data and not access it at all."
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


