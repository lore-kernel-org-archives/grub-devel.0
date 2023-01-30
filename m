Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pMVXz-0008DJ-5k
	for mharc-grub-devel@gnu.org; Mon, 30 Jan 2023 09:54:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pMVXt-0008CG-FG
 for grub-devel@gnu.org; Mon, 30 Jan 2023 09:54:09 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pMVXr-0000UU-Og
 for grub-devel@gnu.org; Mon, 30 Jan 2023 09:54:09 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:38550 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164554AbjA3Oxy (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 30 Jan 2023 15:53:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 30 Jan 2023 15:53:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5 0/3] mm: Better handling of adding new regions
Message-ID: <20230130145349.p3w6tngboknq2usi@tomti.i.net-space.pl>
References: <20230129114933.192259-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230129114933.192259-1-zhangboyang.id@gmail.com>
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
X-List-Received-Date: Mon, 30 Jan 2023 14:54:10 -0000

On Sun, Jan 29, 2023 at 07:49:30PM +0800, Zhang Boyang wrote:
> Hi,
>
> Sorry for late reply. This is the V5 patchset.
>
> For changes in V4->V5, please see my reply at:
> https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00174.html
>
> V4 is at:
> https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00101.html
>
> V3 is at:
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00271.html
>
> V2 is at:
> https://lists.gnu.org/archive/html/grub-devel/2022-12/msg00164.html
>
> V1 is at:
> https://lists.gnu.org/archive/html/grub-devel/2022-11/msg00147.html
>
> Best Regards,
> Zhang Boyang
>
>
> Zhang Boyang (3):
>   mm: Adjust new region size to take management overhead into account
>   mm: Preallocate some space when adding new regions
>   mm: Avoid complex heap growth math in hot path

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for improving this code!

Daniel

