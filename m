Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obQHC-0004EU-Dw
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 13:46:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39656)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obQH3-0004Cv-Mv
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:46:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33693)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obQH2-00005p-6i
 for grub-devel@gnu.org; Thu, 22 Sep 2022 13:46:09 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55750 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152572AbiIVRqH (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Sep 2022 19:46:07 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Sep 2022 19:46:05 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ross Philipson <ross.philipson@oracle.com>
Cc: grub-devel@gnu.org, daniel.kiper@oracle.com,
 darren.kenny@oracle.com, alec.r.brown@oracle.com
Subject: Re: [PATCH] Initialize BSD relocator state variables
Message-ID: <20220922174605.tffnyfjyolbz7aea@tomti.i.net-space.pl>
References: <1661352422-30504-1-git-send-email-ross.philipson@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1661352422-30504-1-git-send-email-ross.philipson@oracle.com>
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
X-List-Received-Date: Thu, 22 Sep 2022 17:46:10 -0000

On Wed, Aug 24, 2022 at 10:47:02AM -0400, Ross Philipson wrote:
> Numerous register fields in the relocator state are simply not
> used depending on the relocator. This causes Coverity to flag
> these fields but there is no real bug here. Simply initializing
> the variable to {0} solves the issue. Fixed in the else case too
> for consistency.
>
> Fixes: CID 396932
>
> Signed-off-by: Ross Philipson <ross.philipson@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

