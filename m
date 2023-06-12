Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q8hcU-0001Vj-O0
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2023 09:30:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8hcD-0001Fm-0Y
 for grub-devel@gnu.org; Mon, 12 Jun 2023 09:29:59 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1q8hcA-0003uj-1I
 for grub-devel@gnu.org; Mon, 12 Jun 2023 09:29:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56058 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1830733AbjFLN3m (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 12 Jun 2023 15:29:42 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 12 Jun 2023 15:29:41 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: WANG Xuerui <git@xen0n.name>, Xiaotian Wu <wuxiaotian@loongson.cn>,
 Xi Ruoyao <xry111@xry111.site>
Cc: chenhuacai@kernel.org, grub-devel@gnu.org
Subject: Re: [PATCH v2 0/5] loongarch: add relaxation support
Message-ID: <20230612132941.fiov2i7olijnaolx@tomti.i.net-space.pl>
References: <20230607073456.32648-1-wuxiaotian@loongson.cn>
 <766b31b261723f18adf89a3ac4aca28237a2020b.camel@xry111.site>
 <9a692f9e93330fa23be636dc2f4bb625367ba91b.camel@loongson.cn>
 <757c7640-e39d-112e-526b-0630458587b2@xen0n.name>
 <df5c78208becda9e7f7153d54d5c1c7ced923610.camel@xry111.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <df5c78208becda9e7f7153d54d5c1c7ced923610.camel@xry111.site>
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
X-List-Received-Date: Mon, 12 Jun 2023 13:30:04 -0000

On Mon, Jun 12, 2023 at 04:20:41PM +0800, Xi Ruoyao via Grub-devel wrote:
> On Mon, 2023-06-12 at 14:54 +0800, WANG Xuerui wrote:
> > On 6/12/23 11:09, Xiaotian Wu wrote:
> > > 在 2023-06-12星期一的 06:35 +0800，Xi Ruoyao via Grub-devel写道：
> > > > On Wed, 2023-06-07 at 15:34 +0800, Xiaotian Wu wrote:
> > > > > Because the binutils of the loongarch architecture adds relaxation
> > > > > support [1], the next version of binutils will not be able to build
> > > > > grub.
> > > > >
> > > > > So we added the R_LARCH_B16, R_LARCH_B21 and R_LARCH_RELAX
> > > > > relocations
> > > > > to enhance grub compatibility.
> > > > Wouldn't it be easier to just pass -mno-relax to the toolchain when
> > > > we
> > > > build GRUB?  I don't think it makes too much sense to perform
> > > > relaxation
> > > > on a boot loader.  The boot loader is generally the coldest code
> > > > paths
> > > > in a system, so relaxing it won't give any real benefit (well, if you
> > > > reboot a system 100 times you may finally save one second), but
> > > > increases the maintenance burden.
> > > >
> > > Yes, it's easy to pass -mno-relax, but binutils-2.40 doesn't support
> > > this option.
> > Then maybe probe it in grub's configure and add it to CFLAGS when it's
> > supported? IIUC every toolchain with support for relaxation should
> > provide this toggle, and we already probe several LoongArch-specific
> > flags right now so the infra is already there.
>
> --no-relax is accepted even with ld-2.38, the man page says:
>
>            On platforms where the feature is not supported, both --relax and
>            --no-relax are accepted, but ignored.
>
> And it *should* disable relax for ld-2.41.  If not I'd consider it a bug
> and we should fix it for Binutils.
>
> If --no-relax behaves as expected I guess we just need
>
>     LDFLAGS_PLATFORM += -Wl,--no-relax
>
> in "if test "x$target_cpu" = xloongarch64" block.

It looks we have "no-relax" flag detection in the configure for sparc64
target. So, detection code is in place...

Anyway, I do not have very strong preference here because relaxation
code is not that big. So, we can carry it. Just please decide ASAP
which solution you prefer. I am going to do code freeze this week...

Daniel

