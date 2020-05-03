Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jVL3p-0006mq-9H
	for mharc-grub-devel@gnu.org; Sun, 03 May 2020 16:18:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40912)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@monkeyircd.org>)
 id 1jVL3k-0006lp-0p
 for grub-devel@gnu.org; Sun, 03 May 2020 16:17:56 -0400
Received: from hermes.monkeyircd.org ([52.18.162.189]:43234)
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <chris@monkeyircd.org>) id 1jVL3i-0001z3-44
 for grub-devel@gnu.org; Sun, 03 May 2020 16:17:55 -0400
Received: from zoidberg.local.monkeyircd.org (unknown [82.69.123.44])
 by hermes.monkeyircd.org (Postfix) with ESMTPSA id B29D64069B
 for <grub-devel@gnu.org>; Sun,  3 May 2020 20:17:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=monkeyircd.org;
 s=default; t=1588537070;
 bh=XWsCdzHZlaZdW3K/J5tB1uF1bY55oD+zHUjCwNmRINw=;
 h=Message-ID:Subject:From:To:Date:Content-Type:MIME-Version:
 Content-Transfer-Encoding;
 b=rxl5DlTAhAcwPCTPn59sfgXIcz7Vaav+XqUipYbiZB5p72ODCXjSp1yw6wKIOuMyg
 jl/XvNN7C97M73YT0/Zj40cklw5tkS6x8IULR+YAC/1s56GUOS4BFWCH7EOCYrs8lf
 VpfgViuPYDgVx9FE4Np/kVqttZTLtpbm1REGdrmA=
Message-ID: <60035588827188c16df9633741119c75a27487c2.camel@monkeyircd.org>
Subject: Call to grub_file_read fails in grub_multiboot_load_elf64
From: Chris Plant <chris@monkeyircd.org>
To: grub-devel@gnu.org
Date: Sun, 03 May 2020 21:17:50 +0100
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.30.5-1.1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=52.18.162.189; envelope-from=chris@monkeyircd.org;
 helo=hermes.monkeyircd.org
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/03 16:17:51
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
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
X-List-Received-Date: Sun, 03 May 2020 20:17:56 -0000

Hello,

I'm fairly new to grub coding, and I'm trying to get multiboot2 working
on the arm64-efi target for an OS project. However, I'm running up
against an issue with a call to grub_file_read from
grub_multiboot_load_elf64 around line 170 in multiboot_elf.c.  This
causes a synchronous error (esr 0x96000045) which is a Data Abort
caused by a translation error in the level 1 table during a write.

At first I thought it was that the load address in the ELF header (this
is used as a "target" in the relocator_alloc_chunk_addr) was the issue,
but tweaking that around doesn't seem to change any issue.

Does anyone have any experience with the ARM64-EFI target or the
multiboot2 code who could help me understand where the issue is?

Cheers,

Chris Plant



