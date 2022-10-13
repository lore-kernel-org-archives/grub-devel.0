Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oj1sl-0000Hd-AT
	for mharc-grub-devel@gnu.org; Thu, 13 Oct 2022 13:20:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57824)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oj1sZ-0000G8-Ek
 for grub-devel@gnu.org; Thu, 13 Oct 2022 13:20:24 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:59591)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oj1sW-0005x1-Sa
 for grub-devel@gnu.org; Thu, 13 Oct 2022 13:20:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47064 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2154987AbiJMRUK (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Oct 2022 19:20:10 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Oct 2022 19:20:07 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Chris Coulson <chris.coulson@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] efi: compile kernel.img with -fshort-wchar on all EFI
 targets
Message-ID: <20221013172007.t3tj55dlwnhpmm4t@tomti.i.net-space.pl>
References: <20221011122633.3361046-1-chris.coulson@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221011122633.3361046-1-chris.coulson@canonical.com>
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
X-List-Received-Date: Thu, 13 Oct 2022 17:20:26 -0000

On Tue, Oct 11, 2022 at 01:26:33PM +0100, Chris Coulson wrote:
> The stack check logs a console message on failure, and the EFI API expects
> a NULL terminated UCS-2 string. In order to define a UCS-2 string literal,
> kernel.img on amd64 and i386 EFI targets is built with -fshort-wchar.
>
> Also compile kernel.img on other EFI targets with -fshort-wchar.
>
> Fixes: 37ddd94 (kern/efi/init: Log a console error during a stack check
> failure)
>
> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing this!

Daniel

