Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pcowq-00032A-Mk
	for mharc-grub-devel@gnu.org; Thu, 16 Mar 2023 10:51:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pcowo-00031w-TR
 for grub-devel@gnu.org; Thu, 16 Mar 2023 10:51:18 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pcown-0001lB-CG
 for grub-devel@gnu.org; Thu, 16 Mar 2023 10:51:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60452 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S82887AbjCPOqK (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 16 Mar 2023 15:46:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 16 Mar 2023 15:46:06 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] INSTALL: Document programs an packages needed for using
 gdb_grub script
Message-ID: <20230316144606.kas3v3tedcclpnl5@tomti.i.net-space.pl>
References: <20230315040311.77133-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230315040311.77133-1-development@efficientek.com>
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
X-List-Received-Date: Thu, 16 Mar 2023 14:51:19 -0000

On Wed, Mar 15, 2023 at 04:03:11AM +0000, Glenn Washburn wrote:
> Now that the gdb_grub script uses the Python API in GDB, a GDB with Python
> support must be used. Note that this means a GDB with version greater than
> 7.0 must be used. This should not be an issue since that was released over
> a decade ago. Also, the minimum version of Python must be 3.5, which was
> released around 8 years ago.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thanks,

Daniel

