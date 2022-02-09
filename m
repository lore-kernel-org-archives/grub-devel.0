Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nHtmd-0005aL-Sj
	for mharc-grub-devel@gnu.org; Wed, 09 Feb 2022 15:41:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47952)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nHtlJ-0005M9-KU
 for grub-devel@gnu.org; Wed, 09 Feb 2022 15:40:28 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33752)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nHtlH-0007OQ-76
 for grub-devel@gnu.org; Wed, 09 Feb 2022 15:40:25 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53032 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2131526AbiBIUkP (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Feb 2022 21:40:15 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Feb 2022 21:40:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Subject: Re: [PATCH] Revert "iee1275/datetime: Fix off-by-1 error."
Message-ID: <20220209204013.4wymoinqemkjchhm@tomti.i.net-space.pl>
References: <20220125021051.721464-1-development@efficientek.com>
 <871r0e3qqq.fsf@dja-thinkpad.axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <871r0e3qqq.fsf@dja-thinkpad.axtens.net>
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
X-List-Received-Date: Wed, 09 Feb 2022 20:40:39 -0000

On Tue, Feb 08, 2022 at 03:51:41PM +1100, Daniel Axtens wrote:
> Hi,
>
> I tested a pseries guest under:
>  - qemu + KVM on a Power8 host with a fairly modern qemu
>  - qemu + TCG
>
> Here the 'date' command simply reports "error: no cmos found", so
> this patch will have no impact on those platforms.
>
> I also tested an LPAR on a Power8 PowerVM machine. In this case, before
> the patch, grub printed:
>
> grub> date
> 2022-02-09 04:31:10 Wednesday
>
> whereas on booting:
>
> [dja@sauce ~]$ date -u
> Tue Feb  8 04:46:40 UTC 2022
>
> After applying the patch, grub printed:
>
> grub> date
> 2022-02-08 04:51:27 Tuesday
>
> It seems the patch makes things better.
>
> Tested-by: Daniel Axtens <dja@axtens.net>

Daniel, thank you for testing this!

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

