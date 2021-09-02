Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mLmhj-0001gX-Iv
	for mharc-grub-devel@gnu.org; Thu, 02 Sep 2021 09:24:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46536)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLmhi-0001bO-01
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:24:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37306)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mLmhg-00064n-G4
 for grub-devel@gnu.org; Thu, 02 Sep 2021 09:24:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50442 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2105241AbhIBNYZ (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 2 Sep 2021 15:24:25 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 2 Sep 2021 15:24:21 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] [MULTIBOOT2 SPEC PATCH V3] multiboot2: Add module load
 and preference tag
Message-ID: <20210902132421.7p3dw2ocqg7jk42h@tomti.i.net-space.pl>
References: <c77c52c99fa9563fc4e9.1629124512@lhawrylk-desk.ger.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c77c52c99fa9563fc4e9.1629124512@lhawrylk-desk.ger.corp.intel.com>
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
X-List-Received-Date: Thu, 02 Sep 2021 13:24:30 -0000

On Mon, Aug 16, 2021 at 04:35:12PM +0200, Lukasz Hawrylko wrote:
> In the cases of users have preferences over Multiboot2 module load
> addresses, currently GRUB has no way to achieve it.
>
> Similar to the relocatable header tag, this new tag allows users to
> specify the minimum and maximum load addresses, and other load
> preferences on Multiboot2 modules.
>
> Bump version to 2.1, and add 2021 to copyright.
>
> Signed-off-by: Zide Chen <zide.chen@intel.com>
> Signed-off-by: Lukasz Hawrylko <lukasz.hawrylko@intel.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

