Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jY9b1-0001Ex-4I
	for mharc-grub-devel@gnu.org; Mon, 11 May 2020 10:39:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60482)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9az-0001Cr-4Y
 for grub-devel@gnu.org; Mon, 11 May 2020 10:39:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35666)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9ay-0004cq-9j
 for grub-devel@gnu.org; Mon, 11 May 2020 10:39:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50564 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1952179AbgEKOjt (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 May 2020 16:39:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 May 2020 16:39:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: chris@monkeyircd.org
Cc: grub-devel@gnu.org, leif@nuviainc.com, ardb@kernel.org
Subject: Re: Call to grub_file_read fails in grub_multiboot_load_elf64
Message-ID: <20200511143947.6mhn7wwkbdkwtcbo@tomti.i.net-space.pl>
References: <60035588827188c16df9633741119c75a27487c2.camel@monkeyircd.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <60035588827188c16df9633741119c75a27487c2.camel@monkeyircd.org>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/11 10:23:59
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Mon, 11 May 2020 14:39:53 -0000

Adding Leif and Ard,

On Sun, May 03, 2020 at 09:17:50PM +0100, Chris Plant via Grub-devel wrote:
> Hello,
>
> I'm fairly new to grub coding, and I'm trying to get multiboot2 working
> on the arm64-efi target for an OS project. However, I'm running up
> against an issue with a call to grub_file_read from
> grub_multiboot_load_elf64 around line 170 in multiboot_elf.c.  This
> causes a synchronous error (esr 0x96000045) which is a Data Abort
> caused by a translation error in the level 1 table during a write.
>
> At first I thought it was that the load address in the ELF header (this
> is used as a "target" in the relocator_alloc_chunk_addr) was the issue,
> but tweaking that around doesn't seem to change any issue.
>
> Does anyone have any experience with the ARM64-EFI target or the
> multiboot2 code who could help me understand where the issue is?

First of all, why cannot you use EFI loader for ARM? There is no
the Multiboot2 specification for ARM...

Daniel

