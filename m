Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mT1Gz-0001C9-UL
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2021 08:22:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39948)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mT1Gx-00018f-Vr
 for grub-devel@gnu.org; Wed, 22 Sep 2021 08:22:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:49374)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mT1Gv-0000xy-DI
 for grub-devel@gnu.org; Wed, 22 Sep 2021 08:22:47 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39584 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2115875AbhIVMWf (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 22 Sep 2021 14:22:35 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 22 Sep 2021 14:22:30 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, phcoder@gmail.com
Subject: Re: [PATCH 1/5] powerpc: drop Open Hack'Ware
Message-ID: <20210922122230.ufiq7ugw5vkitptm@tomti.i.net-space.pl>
References: <20210906054615.217738-1-dja@axtens.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210906054615.217738-1-dja@axtens.net>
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
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Sep 2021 12:22:48 -0000

On Mon, Sep 06, 2021 at 03:46:11PM +1000, Daniel Axtens wrote:
> Open Hack'Ware was an alternative firmware of powerpc under qemu.
>
> The last commit to any Open Hack'Ware repo I can find is from 2014.[1]
>
> Open Hack'Ware was used for the qemu "prep" machine type, which was
> deprecated in qemu in commit 54c86f5a4844 ("hw/ppc: deprecate the
> machine type 'prep', replaced by '40p'") in qemu v3.1, and had reportedly
> been broken for years before without anyone noticing. Support was removed
> in Feburary 2020 by commit b2ce76a0730e ("hw/ppc/prep: Remove the
> deprecated "prep" machine and the OpenHackware BIOS").
>
> Open Hack'Ware's limitations require some messy code in grub. This
> complexity is not worth carrying any more.
>
> Remove detection of Open Hack'Ware. We will clean up the feature flags
> in following commits.
>
> [1]: https://github.com/qemu/openhackware and
>      https://repo.or.cz/w/openhackware.git are qemu submodules. They have
>      only small changes on top of OHW v0.4.1, which was imported into
>      qemu SCM in 2010. I can't find anything resembling an official repo
>      any more.
>
> Signed-off-by: Daniel Axtens <dja@axtens.net>

For all the patches: Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

I agreed Open Hack'Ware removal with Vladimir.

Daniel

