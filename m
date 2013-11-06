Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ve37c-0006iK-KQ
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2013 08:26:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve37V-0006WS-OK
	for grub-devel@gnu.org; Wed, 06 Nov 2013 08:26:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve37O-000685-HG
	for grub-devel@gnu.org; Wed, 06 Nov 2013 08:26:05 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:22783)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1Ve37O-00067P-9c
	for grub-devel@gnu.org; Wed, 06 Nov 2013 08:25:58 -0500
X-IronPort-AV: E=Sophos;i="4.93,647,1378857600"; d="scan'208";a="68586077"
Received: from accessns.citrite.net (HELO FTLPEX01CL01.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 06 Nov 2013 13:25:56 +0000
Received: from LONPEX01CL01.citrite.net (10.30.203.101) by
	FTLPEX01CL01.citrite.net (10.13.107.78) with Microsoft SMTP Server
	(TLS) id 14.2.342.4; Wed, 6 Nov 2013 08:25:56 -0500
Received: from [10.80.2.80] (10.30.203.1) by LONPEX01CL01.citrite.net
	(10.30.203.101) with Microsoft SMTP Server id 14.2.342.4;
	Wed, 6 Nov 2013 13:25:55 +0000
Message-ID: <1383744355.26213.125.camel@kazak.uk.xensource.com>
Subject: Re: [Xen-devel] pvgrub2 for ARM
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Wed, 6 Nov 2013 13:25:55 +0000
In-Reply-To: <527A3D68.30908@gmail.com>
References: <527A3D68.30908@gmail.com>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-3 
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Originating-IP: [10.30.203.1]
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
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
X-List-Received-Date: Wed, 06 Nov 2013 13:26:10 -0000

On Wed, 2013-11-06 at 14:00 +0100, Vladimir 'φ-coder/phcoder' Serbinenko
wrote:
> Hello, all. I've ported grub2 to x86_64-xen and i386-xen (PAE only). How
> big is the difference between ARM and i386 when seen as pv guest?

Very. Xen on ARM uses hardware functionality for second stage paging, so
there is far less porting to do.

> I have an ARM here but it's a raspberry pi, so no support for xen. Are there
> machines for under $100 on which xen runs?

The current platforms are listed on
http://wiki.xen.org/wiki/Xen_ARM_with_Virtualization_Extensions. The one
which is sub $100 is the Allwinner sunxi based stuff. The native Linux
support is community driven by the linux-sunxi.org folks and is
progressing nicely.

I've got a cubieboard2 (A20 based, <$100) which is a promising platform.
I've mostly been trying to get (native) SATA going, so my Xen
experiments are a bit lightweight, but it does boot. Bamvor has reported
success with using the MMC and documented it on the wiki. I think he's
using an A31 based STB of some sort.

> What's with 64-bit ARM?

TBH I thought the GRuB On ARM stuff was mainly targeting 64-bit (at
least within Linaro). Do you have native grub on 32-bit ARM already
then?

As far as 64-bit hardware goes you will have a struggle finding any at
all right now, nevermind for under $100.

We should at some point be able to support the freely (as in beer)
available Foundation model, but we don't right now.

> Alternatively, I'll probably go for Google HP chromebook 11.

I don;t know about this one, but previous chromebooks have proved a pain
to get Xen onto, too hard to debug anything on them...

> Or may I have access to some server where I'd be able to run VMs with my
> kernel (GRUB) and HDD?

I'm afraid we don't here at least.

Ian.



