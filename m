Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWhwz-0005XM-1W
	for mharc-grub-devel@gnu.org; Tue, 22 Mar 2022 13:05:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33104)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nWhww-0005QC-FO
 for grub-devel@gnu.org; Tue, 22 Mar 2022 13:05:38 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37173)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nWhwu-0003jp-BZ
 for grub-devel@gnu.org; Tue, 22 Mar 2022 13:05:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42002 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2132466AbiCVRFb (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 22 Mar 2022 18:05:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Mar 2022 18:05:29 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Chris Coulson <chris.coulson@canonical.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] kern/efi: Log a console error during a stack check failure
Message-ID: <20220322170529.qdcty4f34ycusumc@tomti.i.net-space.pl>
References: <20220321151439.1879356-1-chris.coulson@canonical.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220321151439.1879356-1-chris.coulson@canonical.com>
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
X-List-Received-Date: Tue, 22 Mar 2022 17:05:38 -0000

On Mon, Mar 21, 2022 at 03:14:39PM +0000, Chris Coulson wrote:
> The initial implementation of the stack protector just busy looped
> in __stack_chk_fail in order to reduce the amount of code being
> executed after the stack has been compromised because of a lack of
> firmware memory protections. With future firmware implementations
> incorporating memory protections such as W^X, call in to boot services
> when an error occurs in order to log a message to the console before
> automatically rebooting the machine.
>
> Signed-off-by: Chris Coulson <chris.coulson@canonical.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

