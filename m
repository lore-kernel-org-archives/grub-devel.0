Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gk5uT-0000H8-GS
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2019 06:32:33 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53910)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gk5uR-0000Ge-Rl
	for grub-devel@gnu.org; Thu, 17 Jan 2019 06:32:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gk5uQ-0003qj-By
	for grub-devel@gnu.org; Thu, 17 Jan 2019 06:32:31 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:40166)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gk5uO-0003ok-Fh
	for grub-devel@gnu.org; Thu, 17 Jan 2019 06:32:29 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39396 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1271891AbfAQLcN (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 17 Jan 2019 12:32:13 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Thu, 17 Jan 2019 12:32:10 +0100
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
Subject: Re: [PATCH v4 00/10] Add RISC-V support
Message-ID: <20190117113210.7cuczi74w5xa27yq@tomti.i.net-space.pl>
References: <20181125233815.56392-1-agraf@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181125233815.56392-1-agraf@suse.de>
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
X-List-Received-Date: Thu, 17 Jan 2019 11:32:32 -0000

Hey,

Sorry for late reply but I was not able to review the patches due to
other important work and holiday season. Now I am taking a stab at it
and I hope that it will land soon in the GRUB git tree.

On Mon, Nov 26, 2018 at 12:38:05AM +0100, Alexander Graf wrote:
> As part of the plan for total world domination, we would like to make sure
> that booting on RISC-V is in a sane state before anyone goes and does quick
> hacks "just because".
>
> For that reason, U-Boot supports UEFI booting on RISC-V for a while now.
> This patch set is the second part of the puzzle, with grub learning how to
> deal with a UEFI enabled RISC-V target.
>
> The third bit (still missing) is to actually make a working Linux UEFI port.
> But that will come, I'm sure :).
>
> Looking forward to review feedback and testing,

May I ask you to rebase the patch set on the latest upstream? Patch #9
does not apply. Additionally, git complain in the following way on the
patch #05: new blank line at EOF.

How to build this target? Where I can find compiler and binutils need
to build it?

Daniel

