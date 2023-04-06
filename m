Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pkQBl-0001En-AR
	for mharc-grub-devel@gnu.org; Thu, 06 Apr 2023 10:02:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pkQBd-0001E8-Eq
 for grub-devel@gnu.org; Thu, 06 Apr 2023 10:02:03 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pkQBZ-0001gr-V4
 for grub-devel@gnu.org; Thu, 06 Apr 2023 10:02:00 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35848 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2175854AbjDFOBn (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 6 Apr 2023 16:01:43 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Apr 2023 16:01:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: WANG Xuerui <git@xen0n.name>
Cc: Xiaotian Wu <wuxiaotian@loongson.cn>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 development@efficientek.com, daniel.kiper@oracle.com,
 ardb@kernel.org, chenhuacai@kernel.org, atishp@rivosinc.com,
 Zhou Yang <zhouyang@loongson.cn>
Subject: Re: [PATCH v13 7/9] LoongArch: Add to build system
Message-ID: <20230406140135.aq7kfkgl5qxpyg2n@tomti.i.net-space.pl>
References: <20230331061737.22659-1-wuxiaotian@loongson.cn>
 <20230405170328.joamlwsjp6tirbya@tomti.i.net-space.pl>
 <9990cb68fdb76e12f2e508f0b5e8c8153f3eebd7.camel@loongson.cn>
 <8fb17968-961d-9ae6-798c-8ef35e8f949e@xen0n.name>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8fb17968-961d-9ae6-798c-8ef35e8f949e@xen0n.name>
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
X-List-Received-Date: Thu, 06 Apr 2023 14:02:03 -0000

On Thu, Apr 06, 2023 at 05:19:24PM +0800, WANG Xuerui wrote:
> Hi,
>
> On 2023/4/6 16:36, Xiaotian Wu wrote:
> > I used "git send-email" to send patches #0 to #9, but after #6 patch
> > was sent, the mail server told me: "too many commands", so I sent it
> > again, the error remained.
> >
> > In the end, I sent #7 #8 #9 patches with "git send-email", so they are
> > outside the thread.

OK, this explains everything. Thanks for the info.

In the future in similar situations you can use "git send-email"
"--in-reply-to" and "--no-thread" options to send the rest of patches as
a reply to the #0 email. Simply look for "Message-ID:" header in the #0
email and copy its value to the "--in-reply-to" argument, e.g.:

  git send-email --in-reply-to '<ABC>' --no-thread ...

> > So, what should I do now? Try resending or just reply to the current
> > email?
> As you're expected to add some commit messages before Daniel can start to
> review anyway, I think you may as well do that and send v14 as a new series
> afterwards. No need to resend v13 again.

As Xuerui said, you do not need to send the v13 again. Just send v14 when
you are ready.

Thanks,

Daniel

