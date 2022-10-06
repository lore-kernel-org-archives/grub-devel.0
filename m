Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogRGS-0005VL-BM
	for mharc-grub-devel@gnu.org; Thu, 06 Oct 2022 09:50:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53304)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogRG9-0005Ri-Rp
 for grub-devel@gnu.org; Thu, 06 Oct 2022 09:50:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35845)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogRG7-0007uT-9T
 for grub-devel@gnu.org; Thu, 06 Oct 2022 09:49:57 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60596 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2157398AbiJFNtv (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Oct 2022 15:49:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Oct 2022 15:49:49 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] grub-install: set point of no return for
 powerpc-ieee1275 install
Message-ID: <20221006134949.jccrn6q437s7qlg2@tomti.i.net-space.pl>
References: <20220825060501.21710-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220825060501.21710-1-mchang@suse.com>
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
X-List-Received-Date: Thu, 06 Oct 2022 13:50:12 -0000

On Thu, Aug 25, 2022 at 02:05:01PM +0800, Michael Chang via Grub-devel wrote:
> The point of no return is used to define a point where no change should
> be reverted in a wake of fatal error that consequently aborts the
> process. The powerpc-ieee1275 install apparently missed this point of no
> return defintion that newly installed modules could be inadvertently
> reverted after successful image embedding so that boot failure is
> incurred due to inconsistent state.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

