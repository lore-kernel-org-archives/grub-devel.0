Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1onhlW-0000Uq-N5
	for mharc-grub-devel@gnu.org; Wed, 26 Oct 2022 10:52:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1onhlV-0000OU-Ek
 for grub-devel@gnu.org; Wed, 26 Oct 2022 10:52:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1onhlS-0006hp-Pq
 for grub-devel@gnu.org; Wed, 26 Oct 2022 10:52:20 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53528 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152259AbiJZOwL (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 26 Oct 2022 16:52:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 26 Oct 2022 16:52:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Subject: GRUB 2.12 release - update
Message-ID: <20221026145209.l47qg4rjldxadp74@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Oct 2022 14:52:21 -0000

Hi,

We are getting closer to the 2.12 release. Sadly we still do not have
many of important patch sets in the tree. So, I am going to spend more
time on reviews in the following weeks. Below you can find my list of
key patch sets which should land in the release:
  - Dynamic allocation of memory regions and IBM vTPM v2,
  - Unify ARM64 & RISC-V Linux Loader,
  - Add support for LoongArch,
  - plainmount: Support plain encryption mode,
  - Glenn's tests fixes.

Of course all patches which got my RB or are under review will be merged too.

There is also "nice to have" list but I do not consider lack of this
patch sets as release blockers:
  - Add support for EFI file system transposition,
  - term/serial: Add support for PCI serial devices,
  - Add MMIO serial ports support and SPCR detection,
  - Glenn's gdb patch set.

I hope I will be able to review and merge all patch sets from first list
during November. Then if everything goes well we will make code freeze
in December and release at the beginning of next year, preferably in January.

I am considering to not block merges for tests and documentation during
code freeze.

If you have any comments on that plan please drop me a line.

Daniel

