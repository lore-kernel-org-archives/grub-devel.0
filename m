Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iEsj7-00044I-0O
	for mharc-grub-devel@gnu.org; Mon, 30 Sep 2019 06:16:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41908)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iEsj4-00043k-Lj
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:16:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iEsj2-0006eD-MC
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:16:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42091)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iEsj0-0006YO-Jf
 for grub-devel@gnu.org; Mon, 30 Sep 2019 06:16:16 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54556 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1926459AbfI3KQG (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 30 Sep 2019 12:16:06 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 30 Sep 2019 12:16:02 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Sam van Kampen via Grub-devel <grub-devel@gnu.org>
Cc: Sam van Kampen <sam@segfault.party>
Subject: Re: Interest in a patch to edit/view EFI Boot* variables
Message-ID: <20190930101602.326gjnxhpvsh7pf6@tomti.i.net-space.pl>
References: <5c1cfcf8b9675625a908c2cd203fccefef274d3f.camel@segfault.party>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5c1cfcf8b9675625a908c2cd203fccefef274d3f.camel@segfault.party>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Mon, 30 Sep 2019 10:16:19 -0000

On Sun, Sep 15, 2019 at 05:14:02PM +0200, Sam van Kampen via Grub-devel wrote:
> Hey all,
>
> To solve a problem I faced on my own system I've been working on a
> patch that adds support for viewing and editing EFI Boot* variables
> (BootOrder, BootNext, BootXXXX) from GRUB, and was wondering if there
> was any interest in including the functionality upstream.
>
> In its current form, the patch adds a new module (efibootvars.mod),
> which adds the commands `bootnext`, `bootentries` and `bootorder`.
>
> My plan is to send the patch for review once I've finished view and
> edit functionality for `bootnext` and `bootorder`. `bootentries` can
> currently only show BootXXXX variables - I might add support for
> editing them in a subsequent patch, but they are a significantly more
> complex data structure (EFI_LOAD_OPTION), hence editing is not
> currently included.
>
> Please let me know what you think,

Makes sense for me. So, please post it. Though I would consider
disabling that functionality if UEFI secure boot is enabled. Please
take a look at grub-core/commands/efi/shim_lock.c for more details.

Daniel

