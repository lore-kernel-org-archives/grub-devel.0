Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1psPN4-0004sI-6f
	for mharc-grub-devel@gnu.org; Fri, 28 Apr 2023 10:46:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psPN2-0004pp-Eb
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:46:48 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1psPN0-00010W-Nn
 for grub-devel@gnu.org; Fri, 28 Apr 2023 10:46:48 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35288 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2187131AbjD1Oj3 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 28 Apr 2023 16:39:29 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 28 Apr 2023 16:39:24 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, development@efficientek.com,
 daniel.kiper@oracle.com, ardb@kernel.org, chenhuacai@kernel.org,
 atishp@rivosinc.com
Subject: Re: [PATCH v16 00/10]  Add support for LoongArch
Message-ID: <20230428143924.zruaqln3tkbu5dxw@tomti.i.net-space.pl>
References: <20230427074309.15928-1-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230427074309.15928-1-wuxiaotian@loongson.cn>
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
X-List-Received-Date: Fri, 28 Apr 2023 14:46:48 -0000

On Thu, Apr 27, 2023 at 03:42:59PM +0800, Xiaotian Wu wrote:
> LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
> documents [1] or visit the development community [2] to get more information.
>
> [1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
> [2]: https://github.com/loongson
>
> This patch series adds support for the Loongarch architecture, which can
> compile and run the linux-6.2+ kernel on LoongArch.
>
> Please review the patches, thank you.

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Sorry for delays in reviews.

Thank you for doing this work.

Daniel

