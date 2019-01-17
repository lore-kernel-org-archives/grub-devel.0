Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gk5z6-0001kH-TX
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2019 06:37:20 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55086)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gk5z2-0001ih-GV
	for grub-devel@gnu.org; Thu, 17 Jan 2019 06:37:17 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gk5z1-0007WH-Qz
	for grub-devel@gnu.org; Thu, 17 Jan 2019 06:37:16 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40196)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gk5z1-0007VL-Ga
	for grub-devel@gnu.org; Thu, 17 Jan 2019 06:37:15 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39404 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1656644AbfAQLhK (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 17 Jan 2019 12:37:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 17 Jan 2019 12:37:09 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, rickchen36@gmail.com,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	Andreas Schwab <schwab@suse.de>,
	greentime <greentime@andestech.com>, leif.lindholm@linaro.org,
	atish.patra@wdc.com, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>, Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v4 02/10] PE: Add RISC-V definitions
Message-ID: <20190117113709.x2n6ofk7r2m6gdr3@tomti.i.net-space.pl>
References: <20181125233815.56392-1-agraf@suse.de>
	<20181125233815.56392-3-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181125233815.56392-3-agraf@suse.de>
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
X-List-Received-Date: Thu, 17 Jan 2019 11:37:17 -0000

On Mon, Nov 26, 2018 at 12:38:07AM +0100, Alexander Graf wrote:
> The PE format defines magic numbers as well as relocation identifiers for
> RISC-V. Add them to our include file, so we can make use of them.
>
> Signed-off-by: Alexander Graf <agraf@suse.de>
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>
> Reviewed-by: Alistair Francis <alistair.francis@wdc.com>
> Reviewed-by: Bin Meng <bmeng.cn@gmail.com>
> Tested-by: Bin Meng <bmeng.cn@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

