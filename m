Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oj1xt-0005aI-5l
	for mharc-grub-devel@gnu.org; Thu, 13 Oct 2022 13:25:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40062)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oj1xo-0005Zm-IO
 for grub-devel@gnu.org; Thu, 13 Oct 2022 13:25:44 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:59605)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oj1xm-0006ws-FV
 for grub-devel@gnu.org; Thu, 13 Oct 2022 13:25:44 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47086 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152252AbiJMRZj (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 13 Oct 2022 19:25:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 13 Oct 2022 19:25:37 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Qiumiao Zhang <zhangqiumiao1@huawei.com>
Cc: grub-devel@gnu.org, fengtao40@huawei.com, yanan@huawei.com,
 zhaowei23@huawei.com
Subject: Re: [PATCH] util/grub-mkfont: use valid conversion specifications in
 printf and fprintf
Message-ID: <20221013172537.443gisyybpbgryfj@tomti.i.net-space.pl>
References: <20221011123102.2096-1-zhangqiumiao1@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221011123102.2096-1-zhangqiumiao1@huawei.com>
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
X-List-Received-Date: Thu, 13 Oct 2022 17:25:44 -0000

On Tue, Oct 11, 2022 at 08:31:02PM +0800, Qiumiao Zhang via Grub-devel wrote:
> For printf/fprintf functions, unsigned integers should use %u as the valid conversion specification instead of %d.
>
> Signed-off-by: Qiumiao Zhang <zhangqiumiao1@huawei.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

