Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1okS6s-0003OO-AT
	for mharc-grub-devel@gnu.org; Mon, 17 Oct 2022 11:32:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55848)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1okS6e-0003LY-W6
 for grub-devel@gnu.org; Mon, 17 Oct 2022 11:32:52 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42607)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1okS6S-0007Lx-6T
 for grub-devel@gnu.org; Mon, 17 Oct 2022 11:32:35 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37874 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170185AbiJQPc2 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Oct 2022 17:32:28 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Oct 2022 17:32:25 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Patrick Steinhardt <ps@pks.im>
Cc: Alec Brown <alec.r.brown@oracle.com>, grub-devel@gnu.org,
 daniel.kiper@oracle.com, darren.kenny@oracle.com,
 development@efficientek.com
Subject: Re: [PATCH v2] grub-core/disk/cryptodisk.c: Fix unintentional
 integer overflow
Message-ID: <20221017153225.c2gmrhxvrienoxjt@tomti.i.net-space.pl>
References: <1665784028-11871-1-git-send-email-alec.r.brown@oracle.com>
 <Y0p5pYNBe2BawpM3@tanuki>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Y0p5pYNBe2BawpM3@tanuki>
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
X-List-Received-Date: Mon, 17 Oct 2022 15:32:54 -0000

On Sat, Oct 15, 2022 at 11:13:09AM +0200, Patrick Steinhardt wrote:
> On Fri, Oct 14, 2022 at 05:47:08PM -0400, Alec Brown wrote:
> > In the function grub_cryptodisk_endecrypt(), a for loop is incrementing the
> > variable i by (1U << log_sector_size). The variable i is of type grub_size_t
> > which is a 64-bit unsigned integer on x86_64 architecture. On the other hand, 1U
> > is a 32-bit unsigned integer. By performing a left shift on a 32-bit value and
> > assigning it to a 64-bit variable, the 64-bit variable may have incorrect values
> > in the high 32-bits if the shift has an overflow. To avoid this, we replace 1U
> > with (grub_size_t) 1.
> >
> > Fixes: CID 307788
> >
> > Signed-off-by: Alec Brown <alec.r.brown@oracle.com>
>
> Reviewed-by: Patrick Steinhardt <ps@pks.im>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

