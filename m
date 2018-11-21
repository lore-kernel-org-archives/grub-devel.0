Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPVxU-0008Cl-Ro
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 12:06:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59867)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVxR-00089x-RG
	for grub-devel@gnu.org; Wed, 21 Nov 2018 12:06:35 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVxN-000694-RU
	for grub-devel@gnu.org; Wed, 21 Nov 2018 12:06:33 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56583)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPVxG-0005iU-Fw
	for grub-devel@gnu.org; Wed, 21 Nov 2018 12:06:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57768 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1881616AbeKUQ4a (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Nov 2018 17:56:30 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 17:56:27 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Andreas Schwab <schwab@suse.de>
Cc: grub-devel@gnu.org,
	"greentime @ andestech . com" <greentime@andestech.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	Alexander Graf <agraf@suse.de>, leif.lindholm@linaro.org,
	atish.patra@wdc.com, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v3 09/10] RISC-V: Add to build system
Message-ID: <20181121165627.f73sc3beagm2whxi@tomti.i.net-space.pl>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-10-agraf@suse.de>
	<20181121160938.gx4dmra36rdttcm2@tomti.i.net-space.pl>
	<mvma7m2jt1q.fsf@suse.de>
	<20181121163415.zc7ctyckyfte55j5@tomti.i.net-space.pl>
	<mvm5zwqjrqm.fsf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mvm5zwqjrqm.fsf@suse.de>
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
X-List-Received-Date: Wed, 21 Nov 2018 17:06:35 -0000

On Wed, Nov 21, 2018 at 05:54:41PM +0100, Andreas Schwab wrote:
> On Nov 21 2018, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> > On Wed, Nov 21, 2018 at 05:26:25PM +0100, Andreas Schwab wrote:
> >> On Nov 21 2018, Daniel Kiper <dkiper@net-space.pl> wrote:
> >>
> >> > s/__riscv/__riscv__/? and s/__riscv_xlen/__riscv_xlen__/?
> >>
> >> The latter aren't defined.
> >
> > Both __riscv__ and __riscv_xlen__ are not defined?
>
> Yes.

OK, then we have to live with __riscv and __riscv_xlen.

Daniel

