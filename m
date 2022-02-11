Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIan5-0008Bv-EL
	for mharc-grub-devel@gnu.org; Fri, 11 Feb 2022 13:37:07 -0500
Received: from eggs.gnu.org ([209.51.188.92]:57208)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nIan3-00084P-Ob
 for grub-devel@gnu.org; Fri, 11 Feb 2022 13:37:05 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:36097)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nIamz-0004f0-72
 for grub-devel@gnu.org; Fri, 11 Feb 2022 13:37:04 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56542 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2103927AbiBKSg5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 11 Feb 2022 19:36:57 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 11 Feb 2022 19:36:54 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Fangrui Song <maskray@google.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] configure: Replace -Wl,-r,-d with -Wl,-r and add
 -fno-common
Message-ID: <20220211183654.sxr7yshrpc2rpmna@tomti.i.net-space.pl>
References: <20220211181323.3234413-1-maskray@google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220211181323.3234413-1-maskray@google.com>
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
X-List-Received-Date: Fri, 11 Feb 2022 18:37:06 -0000

On Fri, Feb 11, 2022 at 10:13:23AM -0800, Fangrui Song via Grub-devel wrote:
> In GNU ld and ld.lld, -d is used with -r to allocate space to COMMON symbols.
> This behavior is presumably to work around legacy projects which inspect
> relocatable output by themselves and do not handle COMMON symbols. grub does
> not do this.
>
> See https://github.com/llvm/llvm-project/issues/53660
> -d is quite useless and ld.lld 15.0.0 will make -d no-op.
>
> COMMON symbols have special symbol resolution semantics which can cause surprise
> (see https://maskray.me/blog/2022-02-06-all-about-common-symbols). GCC<10 and
> Clang<11 defaulted to -fcommon. Just use -fno-common to avoid COMMON symbols.

Thank you for updating the patch.

Nit, missing Signed-off-by. May I add it on your behalf?

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Daniel

