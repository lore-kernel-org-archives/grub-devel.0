Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h1Znz-00056Y-GN
	for mharc-grub-devel@gnu.org; Wed, 06 Mar 2019 11:54:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46514)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schwab@suse.de>) id 1h1Znx-00056B-KJ
	for grub-devel@gnu.org; Wed, 06 Mar 2019 11:54:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schwab@suse.de>) id 1h1Znw-0007tU-RD
	for grub-devel@gnu.org; Wed, 06 Mar 2019 11:54:05 -0500
Received: from mx2.suse.de ([195.135.220.15]:58034 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <schwab@suse.de>) id 1h1Znw-0007lD-JU
	for grub-devel@gnu.org; Wed, 06 Mar 2019 11:54:04 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id E5FFB6A0EC;
	Wed,  6 Mar 2019 16:54:00 +0000 (UTC)
From: Andreas Schwab <schwab@suse.de>
To: Alexander Graf <agraf@suse.de>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org,
	Peter Jones <pjones@redhat.com>, Paul Walmsley <paul.walmsley@sifive.com>,
	David Abdurachmanov <david.abdurachmanov@gmail.com>,
	atish.patra@wdc.com, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	"greentime \@ andestech . com" <greentime@andestech.com>,
	"rickchen36 \@ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v6 00/11] Add RISC-V support
References: <20190212103108.56963-1-agraf@suse.de>
X-Yow: JAPAN is a WONDERFUL planet -- I wonder if we'll ever reach
	their level of COMPARATIVE SHOPPING...
Date: Wed, 06 Mar 2019 17:53:58 +0100
In-Reply-To: <20190212103108.56963-1-agraf@suse.de> (Alexander Graf's message
	of "Tue, 12 Feb 2019 11:30:57 +0100")
Message-ID: <mvm36o0x7tl.fsf@suse.de>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/26.1.92 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Wed, 06 Mar 2019 16:54:06 -0000

On Feb 12 2019, Alexander Graf <agraf@suse.de> wrote:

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

Successfully tested on the HiFive Unleashed.

Andreas.

-- 
Andreas Schwab, SUSE Labs, schwab@suse.de
GPG Key fingerprint = 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D7
"And now for something completely different."

