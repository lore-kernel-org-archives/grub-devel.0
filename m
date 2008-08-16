Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUKnW-0003mw-7B
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 08:22:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUKnU-0003mS-N3
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:22:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUKnT-0003lv-6x
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:22:20 -0400
Received: from [199.232.76.173] (port=34423 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUKnT-0003le-2q
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:22:19 -0400
Received: from aybabtu.com ([69.60.117.155]:39917)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KUKnR-0001s7-DA
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:22:18 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KUKew-0008LO-KO
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:13:31 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KUKm9-0001kI-EX
	for grub-devel@gnu.org; Sat, 16 Aug 2008 14:20:57 +0200
Date: Sat, 16 Aug 2008 14:20:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080816122057.GB6334@thorin>
References: <1218684975.8757.139.camel@localhost> <48A4589D.3040902@nic.fi>
	<bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>
	<20080814180005.GB5614@thorin>
	<1218749362.19647.20.camel@localhost> <48A5AF50.2040906@nic.fi>
	<1218819798.2510.13.camel@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1218819798.2510.13.camel@localhost>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] Platform information services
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
X-List-Received-Date: Sat, 16 Aug 2008 12:22:21 -0000

On Fri, Aug 15, 2008 at 07:03:18PM +0200, Javier Martín wrote:
> El vie, 15-08-2008 a las 19:31 +0300, Vesa Jääskeläinen escribió:
> > Javier Martín wrote:
> > > WRT "kernel and modules going hand by hand", think about external
> > > modules: if the drivemap module is finally rejected for introduction in
> > > GRUB, I will not scrap it, but keep it as a module external to the
> > > official GNU sources and possibly offer it in a web in the form of
> > > patches to the official GRUB2. In this case, changes made to the kernel
> > > would not take into account that module, which would break if I weren't
> > > monitoring this list daily.
> > 
> > Then it is really your problem ;)
> Indeed, but bitrot is not just the real of external modules: it's
> happening right now even within the GRUB trunk

We shouldn't compromise GRUB design to work around maintainance problems.  We
don't make any ABI or even API promises, except for Multiboot.  I don't see
why we need this burden simply because some patches take time to be merged.

> as you admit in the
> "Build problems on powerpc" thread...

The problem with the powerpc port is that noone is actively maintaining it.  It
has nothing to do with design decisions.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


