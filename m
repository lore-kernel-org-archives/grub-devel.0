Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nWhkV-0003dY-95
	for mharc-grub-devel@gnu.org; Tue, 22 Mar 2022 12:52:47 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58388)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nWhkP-0003cU-EU
 for grub-devel@gnu.org; Tue, 22 Mar 2022 12:52:41 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37149)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nWhkM-00070t-VT
 for grub-devel@gnu.org; Tue, 22 Mar 2022 12:52:40 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:41990 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S141190AbiCVQwf (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 22 Mar 2022 17:52:35 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Mar 2022 17:52:33 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/3] Net fix and improvements
Message-ID: <20220322165233.uplazdiqcbq3srcy@tomti.i.net-space.pl>
References: <cover.1647586160.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1647586160.git.development@efficientek.com>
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
X-List-Received-Date: Tue, 22 Mar 2022 16:52:41 -0000

On Fri, Mar 18, 2022 at 01:51:30AM -0500, Glenn Washburn wrote:
> v2 updates:
>  * Use == NULL in conditionals
>  * Update commit messages to have more context from previous cover letter
>
> Glenn
>
> Glenn Washburn (3):
>   net: Unset grub_net_poll_cards_idle when net module has been unloaded
>   net: Avoid unnecessary calls to grub_net_tcp_retransmit
>   net/tcp: Only call grub_get_time_ms when there are sockets to
>     potentially retransmit for

For all patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

