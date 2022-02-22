Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nMZVr-0003Id-R0
	for mharc-grub-devel@gnu.org; Tue, 22 Feb 2022 13:03:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:51906)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMZVp-0003DN-Vv
 for grub-devel@gnu.org; Tue, 22 Feb 2022 13:03:45 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34958)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nMZVo-0000Zk-LW
 for grub-devel@gnu.org; Tue, 22 Feb 2022 13:03:45 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58522 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2130790AbiBVSDl (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 22 Feb 2022 19:03:41 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 22 Feb 2022 19:03:39 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] mm: Export grub_mm_dump and grub_mm_dump_free
Message-ID: <20220222180339.36tg37h42wy6vqx3@tomti.i.net-space.pl>
References: <cover.1644949742.git.development@efficientek.com>
 <9cb149cfeb82b477df0147e4c35560fb3e15253f.1644949742.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9cb149cfeb82b477df0147e4c35560fb3e15253f.1644949742.git.development@efficientek.com>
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
X-List-Received-Date: Tue, 22 Feb 2022 18:03:46 -0000

On Tue, Feb 15, 2022 at 12:36:42PM -0600, Glenn Washburn wrote:
> These functions may be useful within modules as well. Export them so that
> modules can use them.

Though there are no users for these functions today. So, I am not
convinced we should export them.

Daniel

