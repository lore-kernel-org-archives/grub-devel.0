Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1is3vC-0006gR-IW
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2020 07:06:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59683)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <agraf@csgraf.de>) id 1is3v7-0006g8-Bb
 for grub-devel@gnu.org; Thu, 16 Jan 2020 07:06:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <agraf@csgraf.de>) id 1is3v3-0005Ag-AH
 for grub-devel@gnu.org; Thu, 16 Jan 2020 07:06:41 -0500
Received: from mail.csgraf.de ([188.138.100.120]:34152
 helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <agraf@csgraf.de>) id 1is3v3-00059v-4C
 for grub-devel@gnu.org; Thu, 16 Jan 2020 07:06:37 -0500
Received: from 38f9d3867b82.ant.amazon.com (unknown [3.122.114.9])
 by csgraf.de (Postfix) with ESMTPSA id 5FABC390024F;
 Thu, 16 Jan 2020 13:06:34 +0100 (CET)
Subject: Re: [PATCH 0/2] Implement a grub loader for RISC-V LINUX
To: Chester Lin <clin@suse.com>, "grub-devel@gnu.org" <grub-devel@gnu.org>
Cc: "daniel.kiper@oracle.com" <daniel.kiper@oracle.com>,
 "alistair.francis@wdc.com" <alistair.francis@wdc.com>,
 Anup Patel <Anup.Patel@wdc.com>, Atish Patra <Atish.Patra@wdc.com>,
 leif@nuviainc.com
References: <20200116102106.25136-1-clin@suse.com>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <7c83c37a-dcf7-a45f-0d9a-bc0afa2d0841@csgraf.de>
Date: Thu, 16 Jan 2020 13:06:33 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:68.0)
 Gecko/20100101 Thunderbird/68.3.1
MIME-Version: 1.0
In-Reply-To: <20200116102106.25136-1-clin@suse.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 188.138.100.120
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 16 Jan 2020 12:06:45 -0000

Hi Chester,

On 16.01.20 11:21, Chester Lin wrote:
> Implement an initial version of riscv loader and related commands to load
> and run linux kernel and initrd on RISC-V. I tested this series based on
> the following configuration:
>
>    - QEMU 4.2.50 (machine: virt)
>    - OpenSBI v0.5-51
>    - U-Boot 2020.01-rc5
>    - grub 2.04
>    - linux-kernel v5.4
>    - openSUSE-Tumbleweed-20191103


Thanks a lot for tackling this problem - it's been on the back burner 
for way too long :). Unfortunately this patch set loads grub via UEFI, 
but then does not execute Linux using the UEFI protocol. While that's a 
nice hack for starters, it severely limits the extensibility of the boot 
flow going forward.

IIRC either Anup or Atish wanted to work on a UEFI boot stub for Linux. 
We could then just unify the ARM and RISC-V UEFI boot paths in grub and 
use that common code to run Linux via the UEFI stub.


Thanks,

Alex



