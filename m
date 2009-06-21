Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIL3Q-00027E-23
	for mharc-grub-devel@gnu.org; Sun, 21 Jun 2009 07:17:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIL3N-00026o-9O
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:17:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIL3H-00026U-Oh
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:17:39 -0400
Received: from [199.232.76.173] (port=39335 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIL3H-00026R-ML
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:17:35 -0400
Received: from aybabtu.com ([69.60.117.155]:53870)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MIL3H-00089c-9o
	for grub-devel@gnu.org; Sun, 21 Jun 2009 07:17:35 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIK0O-0002xd-0I
	for grub-devel@gnu.org; Sun, 21 Jun 2009 12:10:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MIL3E-0007F6-8f
	for grub-devel@gnu.org; Sun, 21 Jun 2009 13:17:32 +0200
Date: Sun, 21 Jun 2009 13:17:32 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090621111732.GD27710@thorin>
References: <20090616214709.GA31314@pina.cat>
	<d7ead6de0906170437g7472867nb28bf201160f64d4@mail.gmail.com>
	<20090618205607.GA20132@pina.cat> <20090619103747.GC19777@thorin>
	<20090619135548.GB12537@nubol.oskuro.net>
	<d7ead6de0906190732m5db625edv8b229518a646ac24@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0906190732m5db625edv8b229518a646ac24@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Fw: gettext support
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
X-List-Received-Date: Sun, 21 Jun 2009 11:17:41 -0000

On Fri, Jun 19, 2009 at 04:32:35PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >  - lose, and get the C locale messages
> >  - try to set it up using the correct grub device that contains the
> > locales.
> 
> What if partition is in btrfs?

Well, now I think using $prefix/locale is not that bad.

But in general, I'd like to make the point that it is OK to lose sometimes.
Jordi proposed giving up here, and it's not bad IMO.  I think it's good to
always keep in consideration the option of giving up and refuse to provide a
feature or refuse to install on a f*cked up setup.

Sometimes the cost of supporting something is just too high.

> Why can't grub-install just copy them to $prefix/locale like it's done with
> e.g. modules? Not only it makes it consistent with the rest but also makes
> grub OS-independent if needed.

Okay with me.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


