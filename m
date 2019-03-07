Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1ydh-0001Bn-Tf
	for mharc-grub-devel@gnu.org; Thu, 07 Mar 2019 14:25:09 -0500
Received: from eggs.gnu.org ([209.51.188.92]:45398)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h1yde-000194-Cy
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:25:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h1ydd-00060A-Cw
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:25:06 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:51645)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h1ydd-0005vV-0b
	for grub-devel@gnu.org; Thu, 07 Mar 2019 14:25:05 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56546 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000496AbfCGTWl (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 7 Mar 2019 20:22:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 7 Mar 2019 20:22:37 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andreas Schwab <schwab@suse.de>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	"greentime @ andestech . com" <greentime@andestech.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v6 00/11] Add RISC-V support
Message-ID: <20190307192237.l4xq4f7wkb4pzfm6@tomti.i.net-space.pl>
References: <20190212103108.56963-1-agraf@suse.de>
 <mvm36o0x7tl.fsf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mvm36o0x7tl.fsf@suse.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Mar 2019 19:25:08 -0000

On Wed, Mar 06, 2019 at 05:53:58PM +0100, Andreas Schwab wrote:
> On Feb 12 2019, Alexander Graf <agraf@suse.de> wrote:
>
> > As part of the plan for total world domination, we would like to make sure
> > that booting on RISC-V is in a sane state before anyone goes and does quick
> > hacks "just because".
> >
> > For that reason, U-Boot supports UEFI booting on RISC-V for a while now.
> > This patch set is the second part of the puzzle, with grub learning how to
> > deal with a UEFI enabled RISC-V target.
> >
> > The third bit (still missing) is to actually make a working Linux UEFI port.
> > But that will come, I'm sure :).
> >
> > Looking forward to review feedback and testing,
>
> Successfully tested on the HiFive Unleashed.

Great! Thank you for testing GRUB on RISC-V.

Daniel

