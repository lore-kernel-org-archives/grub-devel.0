Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPVm6-0000UR-Ea
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 11:54:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55570)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <schwab@suse.de>) id 1gPVm4-0000TC-Q2
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:54:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <schwab@suse.de>) id 1gPVlz-0002vY-SN
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:54:48 -0500
Received: from mx2.suse.de ([195.135.220.15]:51586 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <schwab@suse.de>) id 1gPVlz-0002uO-Mc
	for grub-devel@gnu.org; Wed, 21 Nov 2018 11:54:43 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 62B75ACC8;
	Wed, 21 Nov 2018 16:54:42 +0000 (UTC)
From: Andreas Schwab <schwab@suse.de>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, David Abdurachmanov <david.abdurachmanov@gmail.com>,
	"greentime \@ andestech . com" <greentime@andestech.com>,
	Alexander Graf <agraf@suse.de>, leif.lindholm@linaro.org,
	atish.patra@wdc.com, Michael Chang <mchang@suse.com>,
	Alistair Francis <Alistair.Francis@wdc.com>,
	Lukas Auer <lukas.auer@aisec.fraunhofer.de>,
	Paul Walmsley <paul.walmsley@sifive.com>,
	"rickchen36 \@ gmail . com" <rickchen36@gmail.com>,
	Bin Meng <bmeng.cn@gmail.com>
Subject: Re: [PATCH v3 09/10] RISC-V: Add to build system
References: <20181114172739.51640-1-agraf@suse.de>
	<20181114172739.51640-10-agraf@suse.de>
	<20181121160938.gx4dmra36rdttcm2@tomti.i.net-space.pl>
	<mvma7m2jt1q.fsf@suse.de>
	<20181121163415.zc7ctyckyfte55j5@tomti.i.net-space.pl>
X-Yow: Yow!
Date: Wed, 21 Nov 2018 17:54:41 +0100
In-Reply-To: <20181121163415.zc7ctyckyfte55j5@tomti.i.net-space.pl> (Daniel
	Kiper's message of "Wed, 21 Nov 2018 17:34:15 +0100")
Message-ID: <mvm5zwqjrqm.fsf@suse.de>
User-Agent: Gnus/5.13 (Gnus v5.13) Emacs/26.1.90 (gnu/linux)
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
X-List-Received-Date: Wed, 21 Nov 2018 16:54:49 -0000

On Nov 21 2018, Daniel Kiper <dkiper@net-space.pl> wrote:

> On Wed, Nov 21, 2018 at 05:26:25PM +0100, Andreas Schwab wrote:
>> On Nov 21 2018, Daniel Kiper <dkiper@net-space.pl> wrote:
>>
>> > s/__riscv/__riscv__/? and s/__riscv_xlen/__riscv_xlen__/?
>>
>> The latter aren't defined.
>
> Both __riscv__ and __riscv_xlen__ are not defined?

Yes.

Andreas.

-- 
Andreas Schwab, SUSE Labs, schwab@suse.de
GPG Key fingerprint = 0196 BAD8 1CE9 1970 F4BE  1748 E4D4 88E3 0EEA B9D7
"And now for something completely different."

