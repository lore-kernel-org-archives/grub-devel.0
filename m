Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gvpMF-0002hI-IB
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38484)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpMC-0002eM-JV
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpMB-0003ZC-8Y
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43493)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gvpMA-0003Nh-S1
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57294 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1896459AbfBRTg3 (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 18 Feb 2019 20:36:29 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 18 Feb 2019 20:36:26 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: agraf@suse.de
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	"rickchen36@gmail.com" <rickchen36@gmail.com>,
	"greentime@andestech.com" <greentime@andestech.com>,
	"schwab@suse.de" <schwab@suse.de>,
	"david.abdurachmanov@gmail.com" <david.abdurachmanov@gmail.com>,
	"leif.lindholm@linaro.org" <leif.lindholm@linaro.org>,
	Atish Patra <Atish.Patra@wdc.com>, "mchang@suse.com" <mchang@suse.com>,
	"lukas.auer@aisec.fraunhofer.de" <lukas.auer@aisec.fraunhofer.de>,
	"paul.walmsley@sifive.com" <paul.walmsley@sifive.com>,
	"bmeng.cn@gmail.com" <bmeng.cn@gmail.com>, Alistair.Francis@wdc.com
Subject: Re: [PATCH v6 07/11] RISC-V: Add awareness for RISC-V reloations
Message-ID: <20190218193626.kkabsowo773defew@tomti.i.net-space.pl>
References: <20190212103108.56963-1-agraf@suse.de>
	<20190212103108.56963-8-agraf@suse.de>
	<8136d5fba4ec1bfa9e724aa9e8b5795b0b4a5a78.camel@wdc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8136d5fba4ec1bfa9e724aa9e8b5795b0b4a5a78.camel@wdc.com>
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
X-List-Received-Date: Mon, 18 Feb 2019 20:17:41 -0000

On Wed, Feb 13, 2019 at 12:44:32AM +0000, Alistair Francis wrote:
> On Tue, 2019-02-12 at 11:31 +0100, Alexander Graf wrote:
> > This patch adds awareness of RISC-V relocations throughout the grub
> > tools
> > as well as dynamic linkage and elf->PE relocation conversion support.
> >
> > Signed-off-by: Alexander Graf <agraf@suse.de>
>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

