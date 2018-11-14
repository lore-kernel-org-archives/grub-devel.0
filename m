Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMy2c-0008QJ-S2
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 11:29:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53686)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schwab@suse.de>) id 1gMx6E-0004Lb-AA
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:29:05 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schwab@suse.de>) id 1gMx65-0000fw-D0
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:28:58 -0500
Received: from mx2.suse.de ([195.135.220.15]:55216 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <schwab@suse.de>) id 1gMx5x-0000XE-7y
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:28:48 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay1.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 454E3AD49;
	Wed, 14 Nov 2018 15:28:40 +0000 (UTC)
From: Andreas Schwab <schwab@suse.de>
To: Bin Meng <bmeng.cn@gmail.com>
Cc: Alexander Graf <agraf@suse.de>, grub-devel@gnu.org,
	leif.lindholm@linaro.org, pjones@redhat.com,
	paul.walmsley@sifive.com, david.abdurachmanov@gmail.com,
	atish.patra@wdc.com, mchang@suse.com, Alistair.Francis@wdc.com,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	greentime@andestech.com, rickchen36@gmail.com
Subject: Re: [PATCH v2 09/10] RISC-V: Add to build system
References: <20181114131138.43713-1-agraf@suse.de>
	<20181114131138.43713-10-agraf@suse.de>
	<CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
X-Yow: Hmmm.. A hash-singer and a cross-eyed guy were SLEEPING on a deserted
	island, when...
Date: Wed, 14 Nov 2018 16:28:38 +0100
In-Reply-To: <CAEUhbmV6GUGRWthdmC7Cv4V2F0Eo3eODejx82VuSOV0w-dhB6Q@mail.gmail.com>
	(Bin Meng's message of "Wed, 14 Nov 2018 23:12:54 +0800")
Message-ID: <mvm1s7nhe55.fsf@suse.de>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/26.1 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
X-Mailman-Approved-At: Wed, 14 Nov 2018 11:29:21 -0500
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
X-List-Received-Date: Wed, 14 Nov 2018 15:29:05 -0000

On Nov 14 2018, Bin Meng <bmeng.cn@gmail.com> wrote:

> - use riscv32-* toolchain to build riscv64 target (-m64 required)
> - use riscv64-* toolchain to build riscv32 target (-m32 required)

riscv does not use -m64/-m32.

Andreas.

-- 
Andreas Schwab, SUSE Labs, schwab@suse.de
GPG Key fingerprint = 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D7
"And now for something completely different."

