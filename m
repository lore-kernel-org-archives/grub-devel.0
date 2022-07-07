Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9Re7-0005e3-5i
	for mharc-grub-devel@gnu.org; Thu, 07 Jul 2022 09:34:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55504)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o9Re5-0005dh-9a
 for grub-devel@gnu.org; Thu, 07 Jul 2022 09:34:17 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36194)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o9Re3-0001oc-KF
 for grub-devel@gnu.org; Thu, 07 Jul 2022 09:34:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43586 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2145843AbiGGNeH (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Jul 2022 15:34:07 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Jul 2022 15:34:05 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: hanson.char@gmail.com, hchar@amazon.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Relax memory constraints on required_pages for EFI boot
Message-ID: <20220707133405.glvuhjke3vzqvqma@tomti.i.net-space.pl>
References: <20210117224349.70436-1-hchar@amazon.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210117224349.70436-1-hchar@amazon.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 07 Jul 2022 13:34:17 -0000

Hi,

On Sun, Jan 17, 2021 at 02:43:50PM -0800, Hanson Char via Grub-devel wrote:
> (Finally figured out how to git send-email on this patch properly.)
>
> As reported earlier, when booted in UEFI mode, Grub would fail to load a
> ramdisk of size larger than "(total_pages >> 2)" with
>
>     "error: out of memory"
>
> (https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/kern/efi/mm.c#n616)
>
> Further investigation into the EFI memory map indicates the current limit of
> MAX_HEAP_MEMORY and the use of a quarter of the total_pages returned from EFI
> available memory (type 7) as the default seems arbitrary and unnecessary.
>
> Therefore this proposed patch removes the aribrary limit, and lets Grub make
> full use of the EFI available memory reported by the BIOS.
>
> The patch has been successfully tested to load large ramdisk with size that
> would otherwise fail.

I am not sure you still care about the issue but I want to give you
heads up we have just merged alternative solution into the GRUB upstream
which should solve your problem. It would be nice if you could test it
and tell us how it works for you.

Daniel

