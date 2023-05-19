Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q003C-00021a-5Z
	for mharc-grub-devel@gnu.org; Fri, 19 May 2023 09:21:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q0039-00021Q-T6
 for grub-devel@gnu.org; Fri, 19 May 2023 09:21:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q0038-00045b-9R
 for grub-devel@gnu.org; Fri, 19 May 2023 09:21:39 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60326 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2179985AbjESNVc (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 May 2023 15:21:32 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 May 2023 15:21:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: WANG Xuerui <git@xen0n.name>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>, grub-devel@gnu.org
Subject: Re: [PATCH] loongarch: Avoid undefined behavior when popping from an
 empty reloc stack
Message-ID: <20230519132128.dmy2dvnv42jbnsum@tomti.i.net-space.pl>
References: <20230518025257.3011532-1-git@xen0n.name>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230518025257.3011532-1-git@xen0n.name>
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
X-List-Received-Date: Fri, 19 May 2023 13:21:40 -0000

On Thu, May 18, 2023 at 10:52:57AM +0800, WANG Xuerui wrote:
> The return value of grub_loongarch64_stack_pop is unsigned, so -1 should
> not be used in the first place. Replacing with 0 is enough to avoid the
> UB in this edge case.
>
> Technically though, proper error handling is needed throughout the
> management of the reloc stack, so no unexpected behavior will happen
> even in case of malformed object code input (right now, pushes become
> no-ops when the stack is full, and garbage results if the stack does not
> contain enough operands for an op). The refactor would touch some more
> places so would be best done in a separate series.
>
> Fixes: CID 407777
> Fixes: CID 407778
>
> Signed-off-by: WANG Xuerui <git@xen0n.name>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

