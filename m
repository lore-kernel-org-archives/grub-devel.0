Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pHpU7-0000pU-UZ
	for mharc-grub-devel@gnu.org; Tue, 17 Jan 2023 12:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pHpU6-0000mi-CC
 for grub-devel@gnu.org; Tue, 17 Jan 2023 12:10:54 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pHpU4-0004t7-RY
 for grub-devel@gnu.org; Tue, 17 Jan 2023 12:10:54 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56354 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2167426AbjAQRKt (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 17 Jan 2023 18:10:49 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 17 Jan 2023 18:10:47 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Zhang Boyang <zhangboyang.id@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v4 0/2] mm: Better handling of adding new regions
Message-ID: <20230117171047.7gci7ldqchgygbiq@tomti.i.net-space.pl>
References: <20230114132323.132210-1-zhangboyang.id@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230114132323.132210-1-zhangboyang.id@gmail.com>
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
X-List-Received-Date: Tue, 17 Jan 2023 17:10:54 -0000

On Sat, Jan 14, 2023 at 09:23:21PM +0800, Zhang Boyang wrote:
> Hi,
>
> This is the V4 patchset.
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
> For changes in V3->V4, please see my reply at:
> https://lists.gnu.org/archive/html/grub-devel/2023-01/msg00099.html
>
> Best Regards,
> Zhang Boyang
>
>
> Zhang Boyang (2):
>   mm: Adjust new region size to take management overhead into account
>   mm: Preallocate some space when adding new regions

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for improving the mm code!

Daniel

