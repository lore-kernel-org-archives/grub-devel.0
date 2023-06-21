Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qBwMS-0003hl-OR
	for mharc-grub-devel@gnu.org; Wed, 21 Jun 2023 07:50:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qBwMN-0003hJ-0T
 for grub-devel@gnu.org; Wed, 21 Jun 2023 07:50:53 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1qBwMK-0004Gt-6Q
 for grub-devel@gnu.org; Wed, 21 Jun 2023 07:50:49 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43524 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2192649AbjFULuo (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 21 Jun 2023 13:50:44 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 21 Jun 2023 13:50:42 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: =?utf-8?Q?Micha=C5=82?= Grzelak <mchl.grzlk@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 0/1] tpm: Enable boot despite unknown firmware failure
Message-ID: <20230621115042.iwffmfvxndgb36rl@tomti.i.net-space.pl>
References: <20230615223947.3700-1-mchl.grzlk@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230615223947.3700-1-mchl.grzlk@gmail.com>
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
X-List-Received-Date: Wed, 21 Jun 2023 11:50:54 -0000

On Fri, Jun 16, 2023 at 12:39:46AM +0200, Michał Grzelak wrote:
> Hi all,
>
> This patch fixes small problem with my computer being unbootable under
> certain circumstances. It also addresses concerns pointed out by Daniel
> with previous version. If there are any, I would appreciate further
> comments.
>
> Best regards,
> Michał
>
> ---
> Changelog:
> v1->v2:
> - change grub_tpm_is_fail_fatal() back to tpm_is_fail_fatal()

Nah, we should not do this because the function is global. However,
you did it due to my (wrong) suggestion. Sorry about that. I will
fix it before push.

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

> - make is_tpm_fail_fatal() static
> - move is_tpm_fail_fatal() body to include/grub/tpm.h
> - update docs excerpt about tpm_fail_fatal
>
> Michał Grzelak (1):
>   tpm: Enable boot despite unknown firmware failure
>
>  docs/grub.texi               | 5 +++++
>  grub-core/commands/efi/tpm.c | 3 ++-
>  grub-core/commands/tpm.c     | 7 -------
>  include/grub/tpm.h           | 9 +++++++++
>  4 files changed, 16 insertions(+), 8 deletions(-)

