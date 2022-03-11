Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nSmyH-0008PP-1t
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2022 16:38:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:49302)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSmyC-0008PG-3K
 for grub-devel@gnu.org; Fri, 11 Mar 2022 16:38:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52630)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nSmyA-0001cr-QG
 for grub-devel@gnu.org; Fri, 11 Mar 2022 16:38:43 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54252 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2131681AbiCKVig (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Mar 2022 22:38:36 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Mar 2022 22:38:34 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] po: Un-transliterate the %zu format code
Message-ID: <20220311213834.a4vaysb5j7av66fb@tomti.i.net-space.pl>
References: <20220311070832.1128252-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220311070832.1128252-1-development@efficientek.com>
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
X-List-Received-Date: Fri, 11 Mar 2022 21:38:47 -0000

On Fri, Mar 11, 2022 at 01:08:32AM -0600, Glenn Washburn wrote:
> Commit 45bffae13 (util/resolve: Bail with error if moddep.lst file line is
> too long) uses the %zu format specifier which has not been used in
> any translated strings yet. So the sed scripts used for tranliterating
> certain languages need to be updated otherwise creation of the message
> indexes will fail on an unknown format code. This is essentially the same
> issue fixed for the %m format code in commit 2e246b6f (po: Fix replacement
> of %m in sed programs).
>
> Also reorder transliteration lines to be more lexographically ordered.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

