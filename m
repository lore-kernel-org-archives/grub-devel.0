Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ve5cy-00081x-Lw
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 11:06:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38481)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve5cq-0007q6-Bl
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:06:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve5cj-0003Hx-SO
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:06:36 -0500
Received: from smtp.citrix.com ([66.165.176.89]:19960)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve5cj-0003Hl-OJ
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:06:29 -0500
X-IronPort-AV: E=Sophos;i="4.93,647,1378857600"; d="scan'208";a="71216749"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 06 Nov 2013 16:06:29 +0000
Received: from LONPEX01CL01.citrite.net (10.30.203.101) by
	FTLPEX01CL03.citrite.net (10.13.107.80) with Microsoft SMTP Server
	(TLS) id 14.2.342.4; Wed, 6 Nov 2013 11:06:28 -0500
Received: from [10.80.2.80] (10.30.203.1) by LONPEX01CL01.citrite.net
	(10.30.203.101) with Microsoft SMTP Server id 14.2.342.4;
	Wed, 6 Nov 2013 16:06:24 +0000
Message-ID: <1383753985.26213.131.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Wed, 6 Nov 2013 16:06:25 +0000
In-Reply-To: <527A4C6B.8050003@gmail.com>
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
	<527A4C6B.8050003@gmail.com>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.30.203.1]
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Wed, 06 Nov 2013 16:06:42 -0000

On Wed, 2013-11-06 at 15:04 +0100, Vladimir 'φ-coder/phcoder' Serbinenko
wrote:
> On 06.11.2013 14:25, Ian Campbell wrote:
> > On Wed, 2013-11-06 at 14:00 +0100, Vladimir 'φ-coder/phcoder' Serbinenko
> > wrote:
> >> Hello, all. I've ported grub2 to x86_64-xen and i386-xen (PAE only). How
> >> big is the difference between ARM and i386 when seen as pv guest?
> > 
> > Very. Xen on ARM uses hardware functionality for second stage paging, so
> > there is far less porting to do.
> > 
> Well doesn't matter much for GRUB as we change paging only at init,
> before handoff and to init vfb.

Right, I would expect this to all be mostly the same as native ARM even
when running under Xen.

>  What about drivers?

They are the usual Xen PV drivers. There's some additional setup to
enable event channels etc which you won't have seen on PV x86, but it's
very similar to the PVHVM stuff stuff on x86.

> >> What's with 64-bit ARM?
> > 
> > TBH I thought the GRuB On ARM stuff was mainly targeting 64-bit (at
> > least within Linaro). Do you have native grub on 32-bit ARM already
> > then?
> > 
> GRUB on 32-bit ARM works. We have currently 2 ports:
> arm-uboot:
> I've tested it myself on Raspberry pi with U-boot and in qemu (not sure
> which machine right now, I think vexpress) with u-boot
> arm-efi:
> Apparently works but have never been able to test it myself.

Interesting, thanks.

> > As far as 64-bit hardware goes you will have a struggle finding any at
> > all right now, nevermind for under $100.
> > 
> > We should at some point be able to support the freely (as in beer)
> > available Foundation model, but we don't right now.
> > 
> >> Alternatively, I'll probably go for Google HP chromebook 11.
> > 
> > I don;t know about this one, but previous chromebooks have proved a pain
> > to get Xen onto, too hard to debug anything on them...
> > 
> You need to solder couple of pins and connect them to raspberry pi. Or
> get debug board.

Sounds much easier than the existing chromebooks then.

> >> Or may I have access to some server where I'd be able to run VMs with my
> >> kernel (GRUB) and HDD?
> > 
> > I'm afraid we don't here at least.
> > 
> Pity, sth like this would aid OS porters greatly.

This might be something which we can resolve once ARM stuff with virt
extensions becomes more prevalent and easy to get hold of. Although
perhaps by then the issue won't be so critical.

Ian.





