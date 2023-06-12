Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8hPS-0001dH-VD
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 09:16:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8hPP-0001cK-18
 for grub-devel@gnu.org; Mon, 12 Jun 2023 09:16:35 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8hPN-0001fc-Bu
 for grub-devel@gnu.org; Mon, 12 Jun 2023 09:16:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56052 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2181823AbjFLNQ2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Jun 2023 15:16:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Jun 2023 15:16:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, chenhuacai@kernel.org
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
Message-ID: <20230612131625.ranodojcajj5xn63@tomti.i.net-space.pl>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230607073456.32648-1-wuxiaotian@loongson.cn>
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
X-List-Received-Date: Mon, 12 Jun 2023 13:16:36 -0000

On Wed, Jun 07, 2023 at 03:34:52PM +0800, Xiaotian Wu wrote:
> Because the binutils of the loongarch architecture adds relaxation support [1], the next version of binutils will not be able to build grub.
>
> So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX relocations to enhance grub compatibility.
>
> [1]: https://sourceware.org/git/?p=binutils-gdb.git;a=commit;h=56576f4a722b7398d35802ecf7d4185c27d6d69b
>
> v1->v2:
> - split patch
> - drop cast code
>
> Xiaotian Wu (5):
>   Use the correct format specifier for formatted output
>   loongarch: Optimize code using pc variable
>   loongarch: Rename function names
>   loongarch: Add ELF relocation types documentation and comments

For the patches 1-4 Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

