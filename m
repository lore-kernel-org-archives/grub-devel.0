Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gvpMF-0002hd-Ql
	for mharc-grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:38488)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpMC-0002eh-Vl
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gvpMC-0003aI-1C
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:40 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:43493)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gvpMB-0003Nh-C0
	for grub-devel@gnu.org; Mon, 18 Feb 2019 15:17:39 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57298 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1896525AbfBRToR (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 18 Feb 2019 20:44:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 18 Feb 2019 20:44:13 +0100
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
Subject: Re: [PATCH v7 08/11] RISC-V: Add auxiliary files
Message-ID: <20190218194413.62xrks64ws5qn5p6@tomti.i.net-space.pl>
References: <20190212103108.56963-9-agraf@suse.de>
	<20190212163218.63130-1-agraf@suse.de>
	<4f64d7aac95a69ab59e2a2d87d58c323348b4f64.camel@wdc.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4f64d7aac95a69ab59e2a2d87d58c323348b4f64.camel@wdc.com>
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
X-List-Received-Date: Mon, 18 Feb 2019 20:17:42 -0000

On Wed, Feb 13, 2019 at 12:48:44AM +0000, Alistair Francis wrote:
> On Tue, 2019-02-12 at 17:32 +0100, Alexander Graf wrote:
> > To support a new architecture we need to provide a few helper
> > functions
> > for memory, cache, timer, etc support.
> >
> > This patch adds the remainders of those. Some bits are still
> > disabled,
> > as I couldn't guarantee that we're always running on models / in
> > modes
> > where the respective hardware is available.
> >
> > Signed-off-by: Alexander Graf <agraf@suse.de>
>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

