Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vein1-0006xJ-KP
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 04:55:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34867)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Veimu-0006wy-Sc
	for grub-devel@gnu.org; Fri, 08 Nov 2013 04:55:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Veimo-0000Yn-KN
	for grub-devel@gnu.org; Fri, 08 Nov 2013 04:55:36 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:34398)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Veimo-0000Yf-En
	for grub-devel@gnu.org; Fri, 08 Nov 2013 04:55:30 -0500
X-IronPort-AV: E=Sophos;i="4.93,658,1378857600"; d="scan'208";a="69422483"
Received: from accessns.citrite.net (HELO FTLPEX01CL02.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 08 Nov 2013 09:55:29 +0000
Received: from LONPEX01CL01.citrite.net (10.30.203.101) by
	FTLPEX01CL02.citrite.net (10.13.107.79) with Microsoft SMTP Server
	(TLS) id 14.2.342.4; Fri, 8 Nov 2013 04:55:28 -0500
Received: from [10.80.2.80] (10.30.203.1) by LONPEX01CL01.citrite.net
	(10.30.203.101) with Microsoft SMTP Server id 14.2.342.4;
	Fri, 8 Nov 2013 09:55:27 +0000
Message-ID: <1383904527.3189.57.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Bamvor Jian Zhang <bjzhang@suse.com>
Date: Fri, 8 Nov 2013 09:55:27 +0000
In-Reply-To: <527CDC22020000300003662A@soto.provo.novell.com>
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
	<527B6FED0200003000071F7B@soto.provo.novell.com>
	<1383819345.26213.147.camel@kazak.uk.xensource.com>
	<527CDC22020000300003662A@soto.provo.novell.com>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Originating-IP: [10.30.203.1]
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: phcoder@gmail.com, xen-devel@lists.xen.org, grub-devel@gnu.org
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
X-List-Received-Date: Fri, 08 Nov 2013 09:55:42 -0000


> > > > I've mostly been trying to get (native) SATA going, so my Xen
> > > > experiments are a bit lightweight, but it does boot. Bamvor has reported
> > > > success with using the MMC and documented it on the wiki. I think he's
> > > > using an A31 based STB of some sort.
> > > i use the NFS as root not the MMC, and the usb storage should work but no
> > > lucky for me. i test these on A20 STB(mele A100 Dual, only 40$!!)
> > > successful.
> > 
> > Ah, I thought for some reason you had an A31 based thing?
> yes, i had A31 STB. but the sd socket is broken, usb fel is not work. 
> i would try boot from internal flash in future.
> there are lots of guys work on A20, it seems a better choice to do what I 
> want.

Yes, the A20 does seem to be getting more traction with upstream folks
and hobbiests etc and does seem to be a better choice.

I think this is partly because it has a GPU with an active reverse
engineering effort (MALI=>LIMA) instead of the A31's PowerVR which I
think doesn't have such an effort.

Ian.


