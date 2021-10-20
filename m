Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mdCym-0006eD-1D
	for mharc-grub-devel@gnu.org; Wed, 20 Oct 2021 10:54:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54312)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mdCyj-0006d3-VL
 for grub-devel@gnu.org; Wed, 20 Oct 2021 10:54:05 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:41106)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mdCyi-0007Yp-JC
 for grub-devel@gnu.org; Wed, 20 Oct 2021 10:54:05 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55310 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2118507AbhJTOxv (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 20 Oct 2021 16:53:51 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 20 Oct 2021 16:53:48 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Michael Schierl <schierlm@gmx.de>
Subject: Re: [DEBUG 2/2] misc: Add debug log condition to log output
Message-ID: <20211020145348.xgli3dqmtssiswjt@tomti.i.net-space.pl>
References: <cover.1634625674.git.development@efficientek.com>
 <c00155456d8ddd37a3cac3cd178a6d71f54dae89.1634625674.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c00155456d8ddd37a3cac3cd178a6d71f54dae89.1634625674.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 20 Oct 2021 14:54:06 -0000

On Tue, Oct 19, 2021 at 01:47:03AM -0500, Glenn Washburn wrote:
> Adding the conditional to debug log messages allows the grub user to
> construct the $debug variable without needing to consult the source to
> find the conditional (especially useful for situations where the source
> is not readily available).
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

