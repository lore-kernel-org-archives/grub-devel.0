Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOxNr-0002Mg-6J
	for mharc-grub-devel@gnu.org; Fri, 01 Aug 2008 12:21:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOxNp-0002Km-Sz
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:21:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOxNo-0002Ht-2y
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:21:37 -0400
Received: from [199.232.76.173] (port=50777 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOxNn-0002Hc-R9
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:21:35 -0400
Received: from c60.cesmail.net ([216.154.195.49]:56927)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1KOxNn-0002tV-EL
	for grub-devel@gnu.org; Fri, 01 Aug 2008 12:21:35 -0400
Received: from unknown (HELO relay.cesmail.net) ([192.168.1.81])
	by c60.cesmail.net with ESMTP; 01 Aug 2008 12:21:31 -0400
Received: from [192.168.0.21] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by relay.cesmail.net (Postfix) with ESMTP id 39798618F22
	for <grub-devel@gnu.org>; Fri,  1 Aug 2008 12:21:31 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20080801113206.GA8259@thorin>
References: <ca0f59980807300950t5e155c9dw29ab517bab9bdab0@mail.gmail.com>
	<ca0f59980807312046m664cad71s98e3aa9edd506795@mail.gmail.com>
	<1217562763.19448.8.camel@dv>  <20080801113206.GA8259@thorin>
Content-Type: text/plain
Date: Fri, 01 Aug 2008 12:21:30 -0400
Message-Id: <1217607690.13107.2.camel@dv>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 (2.22.3.1-1.fc9) 
Content-Transfer-Encoding: 7bit
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] PXE support for grub2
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
X-List-Received-Date: Fri, 01 Aug 2008 16:21:38 -0000

On Fri, 2008-08-01 at 13:32 +0200, Robert Millan wrote:
> On Thu, Jul 31, 2008 at 11:52:43PM -0400, Pavel Roskin wrote:
> > On Fri, 2008-08-01 at 11:46 +0800, Bean wrote:
> > > On Thu, Jul 31, 2008 at 12:50 AM, Bean <bean123ch@gmail.com> wrote:
> > > > Hi,
> > > >
> > > > This patch add the (pxe) device that can be used to load files using
> > > > the pxe service. It also add a user land command pxe that can be used
> > > > to show pxe information as well as set some parameter.
> > > >
> > > > To create a pxe boot image:
> > > >
> > > > ./grub-mkimage -d . -o core.img pxe
> > > > cat pxeboot.img core.img > g2pxe
> > 
> > Perhaps it should be a separate script?  Or maybe it should be an option
> > for grub-mkimage?
> 
> You mean for pxeboot.img?  Note we have this file in svn already.  His code
> just adds 'pxe' module AFAICS.

I mean that the second line is impossible to guess or get from
grub-mkimage documentation.  If I was to make a PXE image, I would need
to go to the list archives to find out how to make it.  But I'm not
experienced with network boot.  Maybe it's obvious for others, I don't
know.

> > At least it should be documented.  Users who want to
> > use PXE should be able to figure it out easily.
> 
> Agreed.  Maybe in the wiki?

Maybe.  But eventually the GRUB releases should be self-contained.

-- 
Regards,
Pavel Roskin


