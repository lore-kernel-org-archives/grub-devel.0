Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psOIv-0000OP-VP
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 09:38:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psOIk-0000CI-6W
 for grub-devel@gnu.org; Fri, 28 Apr 2023 09:38:22 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psOIh-0004xe-MK
 for grub-devel@gnu.org; Fri, 28 Apr 2023 09:38:17 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:34760 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2176409AbjD1NiI (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Apr 2023 15:38:08 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Apr 2023 15:38:06 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Riku Viitanen <riku.viitanen@protonmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] at_keyboard.c: add timeout to fix hang on hp elitebooks
Message-ID: <20230428133806.x6z6vxrlv2abr7yw@tomti.i.net-space.pl>
References: <1hKFRqQO-qcal79uSN_p8A2NPRFBX2uzL79Y9suL8wIK6t-0lGCVsBfND7DCarxzD3_RR3GzlNXIalnDK_Qf0-gNvgb_-Xh_oCI867XyV2s=@protonmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1hKFRqQO-qcal79uSN_p8A2NPRFBX2uzL79Y9suL8wIK6t-0lGCVsBfND7DCarxzD3_RR3GzlNXIalnDK_Qf0-gNvgb_-Xh_oCI867XyV2s=@protonmail.com>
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
X-List-Received-Date: Fri, 28 Apr 2023 13:38:27 -0000

On Sun, Apr 23, 2023 at 09:59:34AM +0000, Riku Viitanen via Grub-devel wrote:
> This fixes GRUB on Coreboot on HP EliteBooks by implementing
> a 200ms timeout. GRUB used to hang. See: https://ticket.coreboot.org/issues/141

Missing Signed-off-by. May I add it on your behalf?

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

