Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nkQTZ-0006Vk-Ty
	for mharc-grub-devel@gnu.org; Fri, 29 Apr 2022 09:16:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42904)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nkQTT-0006T9-PC
 for grub-devel@gnu.org; Fri, 29 Apr 2022 09:15:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:38098)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nkQTS-0002FK-Bn
 for grub-devel@gnu.org; Fri, 29 Apr 2022 09:15:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46074 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2136933AbiD2NPu (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 29 Apr 2022 15:15:50 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 29 Apr 2022 15:15:47 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>,
 Patrick Steinhardt <ps@pks.im>, John Lane <john@lane.uk.net>
Subject: Re: [PATCH v9 7/7] docs: Add documentation on keyfile and detached
 header options to cryptomount
Message-ID: <20220429131547.eb3hbaiadbhwfpo4@tomti.i.net-space.pl>
References: <cover.1649658484.git.development@efficientek.com>
 <53ba137d3bc2ac15b9f570c793d2ca09b3fb520e.1649658484.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <53ba137d3bc2ac15b9f570c793d2ca09b3fb520e.1649658484.git.development@efficientek.com>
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
X-List-Received-Date: Fri, 29 Apr 2022 13:15:56 -0000

On Mon, Apr 11, 2022 at 06:40:28AM +0000, Glenn Washburn wrote:
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

