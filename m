Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VeMd3-0003Um-UX
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2013 05:15:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VeMcy-0003UM-4i
	for grub-devel@gnu.org; Thu, 07 Nov 2013 05:15:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VeMcu-0007Sl-2N
	for grub-devel@gnu.org; Thu, 07 Nov 2013 05:15:52 -0500
Received: from smtp.citrix.com ([66.165.176.89]:53452)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VeMct-0007Sb-TS
	for grub-devel@gnu.org; Thu, 07 Nov 2013 05:15:47 -0500
X-IronPort-AV: E=Sophos;i="4.93,651,1378857600"; d="scan'208";a="71518111"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 07 Nov 2013 10:15:47 +0000
Received: from LONPEX01CL01.citrite.net (10.30.203.101) by
	FTLPEX01CL03.citrite.net (10.13.107.80) with Microsoft SMTP Server
	(TLS) id 14.2.342.4; Thu, 7 Nov 2013 05:15:46 -0500
Received: from [10.80.2.80] (10.30.203.1) by LONPEX01CL01.citrite.net
	(10.30.203.101) with Microsoft SMTP Server id 14.2.342.4;
	Thu, 7 Nov 2013 10:15:45 +0000
Message-ID: <1383819345.26213.147.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Bamvor Jian Zhang <bjzhang@suse.com>
Date: Thu, 7 Nov 2013 10:15:45 +0000
In-Reply-To: <527B6FED0200003000071F7B@soto.provo.novell.com>
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
	<527B6FED0200003000071F7B@soto.provo.novell.com>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.30.203.1]
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: phcoder@gmail.com, "xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	The development of GRUB 2 <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Nov 2013 10:15:56 -0000

On Wed, 2013-11-06 at 19:48 -0700, Bamvor Jian Zhang wrote:
>  >>>Ian Campbell <Ian.Campbell@citrix.com> wrote: 
> > On Wed, 2013-11-06 at 14:00 +0100, Vladimir 'φ-coder/phcoder' Serbinenko 
> > wrote: 
> > > Hello, all. I've ported grub2 to x86_64-xen and i386-xen (PAE only). How 
> > > big is the difference between ARM and i386 when seen as pv guest? 
> >  
> > Very. Xen on ARM uses hardware functionality for second stage paging, so 
> > there is far less porting to do. 
> >  
> > > I have an ARM here but it's a raspberry pi, so no support for xen. Are  
> > there 
> > > machines for under $100 on which xen runs? 
> >  
> > The current platforms are listed on 
> > http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions. The one 
> > which is sub $100 is the Allwinner sunxi based stuff. The native Linux 
> > support is community driven by the linux-sunxi.org folks and is 
> > progressing nicely. 
> >  
> > I've got a cubieboard2 (A20 based, <$100) which is a promising platform.
> How about cubietruck? 2G memory plus 1G network is better than cb2. it is
> about 90$.

Ah yes, I forgot about the truck. 

I suppose from Vladimir's point of view it would be rather new and
therefore require more work on the basics to get it going to the point
of doing grub development on it.

> > I've mostly been trying to get (native) SATA going, so my Xen
> > experiments are a bit lightweight, but it does boot. Bamvor has reported
> > success with using the MMC and documented it on the wiki. I think he's
> > using an A31 based STB of some sort.
> i use the NFS as root not the MMC, and the usb storage should work but no
> lucky for me. i test these on A20 STB(mele A100 Dual, only 40$!!)
> successful.

Ah, I thought for some reason you had an A31 based thing?

Ian.



