Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pk6go-0003LP-HO
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 13:12:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk6gm-0003Kr-Ge
 for grub-devel@gnu.org; Wed, 05 Apr 2023 13:12:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pk6gl-00083c-7D
 for grub-devel@gnu.org; Wed, 05 Apr 2023 13:12:52 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53916 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2183898AbjDERDa (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 5 Apr 2023 19:03:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 5 Apr 2023 19:03:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, development@efficientek.com,
 daniel.kiper@oracle.com, ardb@kernel.org, chenhuacai@kernel.org,
 atishp@rivosinc.com, Zhou Yang <zhouyang@loongson.cn>
Subject: Re: [PATCH v13 7/9] LoongArch: Add to build system
Message-ID: <20230405170328.joamlwsjp6tirbya@tomti.i.net-space.pl>
References: <20230331061737.22659-1-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230331061737.22659-1-wuxiaotian@loongson.cn>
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
X-List-Received-Date: Wed, 05 Apr 2023 17:12:52 -0000

On Fri, Mar 31, 2023 at 02:17:37PM +0800, Xiaotian Wu wrote:
> Signed-off-by: Xiaotian Wu <wuxiaotian@loongson.cn>
> Signed-off-by: Zhou Yang <zhouyang@loongson.cn>

Something is off with the patch #7, #8, #9. They are out of the thread.
Are you sure you are using "git send-email" properly to send the patches?

Daniel

