Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8iLu-0003k0-BO
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 10:17:02 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8iLs-0003jq-KZ
 for grub-devel@gnu.org; Mon, 12 Jun 2023 10:17:00 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8iLr-0003YI-1g
 for grub-devel@gnu.org; Mon, 12 Jun 2023 10:17:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56102 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181823AbjFLOQ4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Jun 2023 16:16:56 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Jun 2023 16:16:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Darren Kenny <darren.kenny@oracle.com>
Cc: Lidong Chen <lidong.chen@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 1/1] fs/udf: Fix out of bounds access
Message-ID: <20230612141655.6jewljceykdsstjs@tomti.i.net-space.pl>
References: <cover.1686100317.git.lidong.chen@oracle.com>
 <6aa3a86b3dc6699ac2f84626d4d83643fc6bc20a.1686100317.git.lidong.chen@oracle.com>
 <m2edmnqdjf.fsf@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <m2edmnqdjf.fsf@oracle.com>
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
X-List-Received-Date: Mon, 12 Jun 2023 14:17:00 -0000

On Wed, Jun 07, 2023 at 08:26:44PM +0100, Darren Kenny wrote:
> Hi Li,,
>
> LGTM!
>
> Reviewed-by: Darren Kenny <darren.kenny@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing these issues!

Daniel

