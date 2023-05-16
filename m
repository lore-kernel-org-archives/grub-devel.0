Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pyuzJ-0003cp-WE
	for mharc-grub-devel@gnu.org; Tue, 16 May 2023 09:45:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyuzE-0003c4-Or
 for grub-devel@gnu.org; Tue, 16 May 2023 09:45:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pyuzC-0003ST-Sr
 for grub-devel@gnu.org; Tue, 16 May 2023 09:45:08 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39818 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2189512AbjEPNnj (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 16 May 2023 15:43:39 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 16 May 2023 15:43:38 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Lidong Chen <lidong.chen@oracle.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH v2 0/4] Prevent out-of-bound reads
Message-ID: <20230516134338.u2t6oimiluaybbjw@tomti.i.net-space.pl>
References: <cover.1683134077.git.lidong.chen@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1683134077.git.lidong.chen@oracle.com>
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
X-List-Received-Date: Tue, 16 May 2023 13:45:12 -0000

On Wed, May 03, 2023 at 05:32:16PM +0000, Lidong Chen wrote:
> v2:
> - patch 4/4: Only mark the informative errors for translation based on the comments.
> - patch 2/4: Include a reference to the fix in the patch 2/4 commit message.
> - No changes to the rest of 2 patches.
>
> Lidong Chen (4):
>   fs/hfsplus: Validate btree node size
>   fs/hfsplus: Prevent out of bound access in catalog file
>   fs/hfsplus: Set grub errno to prevent NULL pointer access
>   fs/hfsplus: Mark error strings for translation
>
>  grub-core/fs/hfsplus.c | 33 ++++++++++++++++++++++++++++-----
>  1 file changed, 28 insertions(+), 5 deletions(-)

For all patches except #4 Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Vladimir convinced me that the last patch does not make a lot of sense...

Lidong, thank you for fixing these issues!

Daniel

