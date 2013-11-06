Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ve5cG-0007BQ-HQ
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 11:06:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve5c4-00070Y-Bk
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:05:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve5bx-00034W-Uz
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:05:48 -0500
Received: from smtp.citrix.com ([66.165.176.89]:27960)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve5bx-00034C-Pa
	for grub-devel@gnu.org; Wed, 06 Nov 2013 11:05:41 -0500
X-IronPort-AV: E=Sophos;i="4.93,647,1378857600"; d="scan'208";a="71216351"
Received: from accessns.citrite.net (HELO FTLPEX01CL02.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 06 Nov 2013 16:05:40 +0000
Received: from LONPEX01CL01.citrite.net (10.30.203.101) by
	FTLPEX01CL02.citrite.net (10.13.107.79) with Microsoft SMTP Server
	(TLS) id 14.2.342.4; Wed, 6 Nov 2013 11:05:39 -0500
Received: from [10.80.2.80] (10.30.203.1) by LONPEX01CL01.citrite.net
	(10.30.203.101) with Microsoft SMTP Server id 14.2.342.4;
	Wed, 6 Nov 2013 16:05:38 +0000
Message-ID: <1383753938.26213.130.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Date: Wed, 6 Nov 2013 16:05:38 +0000
In-Reply-To: <20131106140946.GO1557@rocoto.smurfnet.nu>
References: <527A3D68.30908@gmail.com>
	<1383744355.26213.125.camel@kazak.uk.xensource.com>
	<20131106140946.GO1557@rocoto.smurfnet.nu>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Originating-IP: [10.30.203.1]
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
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
X-List-Received-Date: Wed, 06 Nov 2013 16:05:57 -0000

On Wed, 2013-11-06 at 15:09 +0100, Leif Lindholm wrote:
> On Wed, Nov 06, 2013 at 01:25:55PM +0000, Ian Campbell wrote:
> > > What's with 64-bit ARM?
> > 
> > TBH I thought the GRuB On ARM stuff was mainly targeting 64-bit (at
> > least within Linaro). Do you have native grub on 32-bit ARM already
> > then?
> 
> Linaro Enterprise Group (where I am) is now almost exclusively focusing
> on 64-bit, but that only became the case after Connect in Dublin (July).

Ah, in Dublin I think I concluded that my previous understanding was
wrong, not that things were changing!

> U-Boot on aarch32 was the first port, since that is what the first
> available hardware was using. Then came UEFI on aarch64.
> 
> > As far as 64-bit hardware goes you will have a struggle finding any at
> > all right now, nevermind for under $100.
> > 
> > We should at some point be able to support the freely (as in beer)
> > available Foundation model, but we don't right now.
> 
> There are instructions for how to build and run Tianocore edk2 (UEFI)
> on it:
> http://sourceforge.net/apps/mediawiki/tianocore/index.php?title=ArmPlatformPkg/AArch64

Thanks, that's useful, although by "we" there I meant Xen (still, useful
info).

Ian.



