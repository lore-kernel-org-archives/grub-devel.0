Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPVPx-0003Jy-5K
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 11:31:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47291)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVPv-0003JL-Bl
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:31:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gPVPs-0000wX-IL
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:31:55 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:56484)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gPVPs-0000pt-6Y
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:31:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57740 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1881570AbeKUQbm (ORCPT <rfc822;grub-devel@gnu.org>);
	Wed, 21 Nov 2018 17:31:42 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Wed, 21 Nov 2018 17:31:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: David Abdurachmanov <david.abdurachmanov@gmail.com>,
	"greentime @ andestech . com" <greentime@andestech.com>,
	leif.lindholm@linaro.org, atish.patra@wdc.com,
	Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	"rickchen36 @ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v3 07/10] RISC-V: Add awareness for RISC-V reloations
Message-ID: <20181121163139.j7fmm4fhli4x3rl5@tomti.i.net-space.pl>
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-8-agraf@suse.de>
	<20181121155157.xe2kahpmvia45rbu@tomti.i.net-space.pl>
	<mvmefbejtw6.fsf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mvmefbejtw6.fsf@suse.de>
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
X-List-Received-Date: Wed, 21 Nov 2018 16:31:56 -0000

On Wed, Nov 21, 2018 at 05:08:09PM +0100, Andreas Schwab wrote:
> On Nov 21 2018, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> >> +	case R_RISCV_BRANCH:
> >> +	  {
> >> +	    grub_uint32_t *abs_place = place;
> >> +	    grub_ssize_t off = sym_addr - (grub_addr_t) place;
> >> +	    grub_uint32_t imm12 = (off & 0x1000) << (31 - 12);
> >> +	    grub_uint32_t imm11 = (off & 0x800) >> (11 - 7);
> >> +	    grub_uint32_t imm10_5 = (off & 0x7e0) << (30 - 10);
> >> +	    grub_uint32_t imm4_1 = (off & 0x1e) << (11 - 4);
> >> +	    *abs_place = (*abs_place & 0x1fff07f)
> >> +			 | imm12 | imm11 | imm10_5 | imm4_1;
> >
> > Could not we use some constants instead of numbers here?
>
> These are just where the insn encoding puts the bits.
>
> > If this does not make sense than please name the source of this numbers.
>
> https://github.com/riscv/riscv-isa-manual/blob/master/release/riscv-spec-v2.2.pdf

OK, please add the document title and link to it into relevant source files.

Daniel

