Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KyzZM-0007V4-Oj
	for mharc-grub-devel@gnu.org; Sat, 08 Nov 2008 20:58:28 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KyzZK-0007SI-3v
	for grub-devel@gnu.org; Sat, 08 Nov 2008 20:58:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KyzZI-0007Pq-T1
	for grub-devel@gnu.org; Sat, 08 Nov 2008 20:58:24 -0500
Received: from [199.232.76.173] (port=44754 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KyzZI-0007Pe-IR
	for grub-devel@gnu.org; Sat, 08 Nov 2008 20:58:24 -0500
Received: from willie.n0ano.com ([64.66.241.76]:54151 helo=xolotl.n0ano.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <n0ano@n0ano.com>) id 1KyzZH-0004rb-Ul
	for grub-devel@gnu.org; Sat, 08 Nov 2008 20:58:24 -0500
Received: from xolotl.n0ano.com (xolotl.n0ano.com [127.0.0.1])
	by xolotl.n0ano.com (8.13.4/8.13.4) with ESMTP id mA91wJKx004512
	for <grub-devel@gnu.org>; Sat, 8 Nov 2008 18:58:20 -0700
Received: (from n0ano@localhost)
	by xolotl.n0ano.com (8.13.4/8.13.4/Submit) id mA91wJN7004511
	for grub-devel@gnu.org; Sat, 8 Nov 2008 18:58:19 -0700
From: n0ano@n0ano.com
X-Authentication-Warning: xolotl.n0ano.com: n0ano set sender to
	n0ano@n0ano.com using -f
Date: Sat, 8 Nov 2008 18:58:19 -0700
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081109015819.GA4022@xolotl.n0ano.com>
References: <20081106150212.GC24460@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
	<20081106160641.GA26883@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C1AF@orsmsx501.amr.corp.intel.com>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>
	<20081107160725.GD17223@xolotl.n0ano.com>
	<49147245.6080105@nic.fi> <20081108112536.GA11583@thorin>
	<491584C4.5020407@nic.fi> <20081108124544.GA25958@thorin>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20081108124544.GA25958@thorin>
User-Agent: Mutt/1.4.2.1i
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] PCI serial card support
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
X-List-Received-Date: Sun, 09 Nov 2008 01:58:26 -0000

I think this is pretty much what I'm in the middle of doing.  I want to
put the infrastructure in place so that we can handle an arbitrary PCI
device but I will only put the actual code in to handle the PCI card that
I have (the only one I can test).

What I'm doing is creating a table that matches the tuple (vendor id,
device id, subsystem vendor id, subsystem device id, device type, device
type mask) to a base baud and a configuration function.  The default
configuration function does nothing so the table only provides the base
baud.  We can add config functions for different cards as time goes by.

The user can always specify a specific I/O port and base baud for his/her
specific device, the table is really just a heuristic to provide a reasonable
default that can always be over-ridden.

Note that what I'm doing will make the serial module dependent upon the
pci module but I don't see that that's a big concern.  Pretty much any
modern machine will have a PCI bus so scanning it should not be a
problem.  Also, note that the legacy serial devices (I/O ports at
0x3f8 & 0x2f8) are going away, in the not too distant future the only
way to get serial output will be through PCI or USB.  Given that USB
controllers hang off the PCI bus I don't see an issue with having the
serial module require the pci module.

On Sat, Nov 08, 2008 at 01:45:44PM +0100, Robert Millan wrote:
> On Sat, Nov 08, 2008 at 02:23:32PM +0200, Vesa J????skel??inen wrote:
> > > 
> > > Why not use PCI ID to support this particular card?  This way Donald doesn't
> > > have to support all cards, but the base is laid out so more cards can be added
> > > in the future.
> > 
> > I have nothing against that. But in any case I think there has to be
> > this override functionality support. Just make it a bit harder for user
> > to type so they know it is advanced feature :).
> 
> How about implementing the flag but not listing it in --help output, and
> not documenting it (oh wait, we didn't document serial.mod anyway ;-)) ?
> 
> > Of course you can dynamically check if PCI module is there and
> > then ask identification information from there.
> 
> Sounds good.  But do we have support for "weak" symbol dependencies a la
> dlym() ?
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

-- 
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
n0ano@n0ano.com
Ph: 303/443-3786


