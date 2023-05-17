Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pzKhL-0003zs-PC
	for mharc-grub-devel@gnu.org; Wed, 17 May 2023 13:12:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pzKhH-0003xt-CI
 for grub-devel@gnu.org; Wed, 17 May 2023 13:12:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pzKhD-0005fh-4R
 for grub-devel@gnu.org; Wed, 17 May 2023 13:12:18 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:47376 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2188750AbjEQRME (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 17 May 2023 19:12:04 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 17 May 2023 19:12:03 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Xiaotian Wu <wuxiaotian@loongson.cn>
Cc: grub-devel@gnu.org, git@xen0n.name, development@efficientek.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com
Subject: Re: [PATCH v16 00/10]  Add support for LoongArch
Message-ID: <20230517171203.bxwi3clykml6h435@tomti.i.net-space.pl>
References: <20230427074309.15928-1-wuxiaotian@loongson.cn>
 <20230428143924.zruaqln3tkbu5dxw@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="hln23pgcu33ylsro"
Content-Disposition: inline
In-Reply-To: <20230428143924.zruaqln3tkbu5dxw@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 17 May 2023 17:12:21 -0000


--hln23pgcu33ylsro
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Fri, Apr 28, 2023 at 04:39:24PM +0200, Daniel Kiper wrote:
> On Thu, Apr 27, 2023 at 03:42:59PM +0800, Xiaotian Wu wrote:
> > LoongArch is a new Loongson 3A5000 CPU instruction set, you can read
> > documents [1] or visit the development community [2] to get more information.
> >
> > [1]: https://loongson.github.io/LoongArch-Documentation/README-EN.html
> > [2]: https://github.com/loongson
> >
> > This patch series adds support for the Loongarch architecture, which can
> > compile and run the linux-6.2+ kernel on LoongArch.
> >
> > Please review the patches, thank you.
>
> For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

I have just pushed this to the GRUB git repo but the Coverity build
of x86_64-efi reported some problems in LoongArch code. Please fix
these issues...

Daniel

--hln23pgcu33ylsro
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="loongarch-coverity.txt"

Hi,

Please find the latest report on new defect(s) introduced to GRUB found with Coverity Scan.

2 new defect(s) introduced to GRUB found with Coverity Scan.

New defect(s) Reported-by: Coverity Scan
Showing 2 of 2 defect(s)

** CID 407778:  Integer handling issues  (BAD_SHIFT)
/grub-core/kern/loongarch64/dl_helper.c: 86 in grub_loongarch64_sop_sr()

________________________________________________________________________________________________________
*** CID 407778:  Integer handling issues  (BAD_SHIFT)
/grub-core/kern/loongarch64/dl_helper.c: 86 in grub_loongarch64_sop_sr()
80     void
81     grub_loongarch64_sop_sr (grub_loongarch64_stack_t stack)
82     {
83       grub_uint64_t a, b;
84       b = grub_loongarch64_stack_pop (stack);
85       a = grub_loongarch64_stack_pop (stack);
>>>     CID 407778:  Integer handling issues  (BAD_SHIFT)
>>>     In expression "a >> b", shifting by a negative amount has undefined behavior.  The shift amount, "b", is -1.
86       grub_loongarch64_stack_push (stack, a >> b);
87     }
88
89     /* opr2 = pop (), opr1 = pop (), push (opr1 + opr2) */
90     void
91     grub_loongarch64_sop_add (grub_loongarch64_stack_t stack)

** CID 407777:  Integer handling issues  (BAD_SHIFT)
/grub-core/kern/loongarch64/dl_helper.c: 76 in grub_loongarch64_sop_sl()

________________________________________________________________________________________________________
*** CID 407777:  Integer handling issues  (BAD_SHIFT)
/grub-core/kern/loongarch64/dl_helper.c: 76 in grub_loongarch64_sop_sl()
70     void
71     grub_loongarch64_sop_sl (grub_loongarch64_stack_t stack)
72     {
73       grub_uint64_t a, b;
74       b = grub_loongarch64_stack_pop (stack);
75       a = grub_loongarch64_stack_pop (stack);
>>>     CID 407777:  Integer handling issues  (BAD_SHIFT)
>>>     In expression "a << b", shifting by a negative amount has undefined behavior.  The shift amount, "b", is -1.
76       grub_loongarch64_stack_push (stack, a << b);
77     }
78
79     /* opr2 = pop (), opr1 = pop (), push (opr1 >> opr2) */
80     void
81     grub_loongarch64_sop_sr (grub_loongarch64_stack_t stack)

________________________________________________________________________________________________________

--hln23pgcu33ylsro--

