Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nf1XG-00039o-JC
	for mharc-grub-devel@gnu.org; Thu, 14 Apr 2022 11:37:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39604)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf1XF-00039g-KM
 for grub-devel@gnu.org; Thu, 14 Apr 2022 11:37:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:34666)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nf1XD-0006NQ-T4
 for grub-devel@gnu.org; Thu, 14 Apr 2022 11:37:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52406 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2087463AbiDNPhY (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 14 Apr 2022 17:37:24 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 14 Apr 2022 17:37:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 2/3] docs: Clarify meaning of 'list' and 'cond' for 'if'
 and 'while' commands respectively
Message-ID: <20220414153721.rmrh7v32gxypce6f@tomti.i.net-space.pl>
References: <cover.1649782409.git.development@efficientek.com>
 <13f2e6b821d15583a7d66d5c3b6749a84b30f573.1649782409.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <13f2e6b821d15583a7d66d5c3b6749a84b30f573.1649782409.git.development@efficientek.com>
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
X-List-Received-Date: Thu, 14 Apr 2022 15:37:29 -0000

On Tue, Apr 12, 2022 at 04:56:19PM +0000, Glenn Washburn wrote:
> It is not clear from the documentation what a 'list' is in the context of
> the 'if' command. Note that its a list of simple commands separated by a
> ';' and that only the exist status of the last command matters. The same is

s/exist/exit/ I can fix it before push...

> true for the 'cond' parameter to the 'while' command.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Otherwise for all three patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

