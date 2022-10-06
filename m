Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ogQtl-0000y4-IN
	for mharc-grub-devel@gnu.org; Thu, 06 Oct 2022 09:26:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51332)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogQta-0000un-Cq; Thu, 06 Oct 2022 09:26:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35761)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ogQtY-0003f4-TR; Thu, 06 Oct 2022 09:26:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60494 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159460AbiJFN0a (ORCPT <rfc822;bug-hurd@gnu.org> + 1 other);
 Thu, 6 Oct 2022 15:26:30 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 6 Oct 2022 15:26:27 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: samuel.thibault@ens-lyon.org
Cc: grub-devel@gnu.org, bug-hurd@gnu.org
Subject: Re: [PATCH] templates: Add support for acpi on Hurd
Message-ID: <20221006132627.y6mumliyyurlg6yt@tomti.i.net-space.pl>
References: <20220926195132.dqhtgpfpim53tkzd@begin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220926195132.dqhtgpfpim53tkzd@begin>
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
X-List-Received-Date: Thu, 06 Oct 2022 13:26:47 -0000

On Mon, Sep 26, 2022 at 09:51:32PM +0200, Samuel Thibault wrote:
> This adds acpi as bootstrap module whenever it is available. This opens the
> path for proper IRQ routing for fully-userland disk drivers.
>
> Signed-off-by: Samuel Thibault <samuel.thibault@ens-lyon.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

