Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY7FY-0001rd-D7
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 09:46:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51758)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY7FM-0001qV-Nd
 for grub-devel@gnu.org; Wed, 06 Oct 2021 09:46:14 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:42709)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mY7FJ-0005zs-GZ
 for grub-devel@gnu.org; Wed, 06 Oct 2021 09:46:12 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36200 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114353AbhJFNqD (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Oct 2021 15:46:03 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Oct 2021 15:45:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/8] tests: Fix partmap_test for arm*-efi, disk
 numbering has changed
Message-ID: <20211006134558.hbfqbio2eoevvsem@tomti.i.net-space.pl>
References: <cover.1629874373.git.development@efficientek.com>
 <62ed781c88e60aee1048737e4e06557476f9659f.1629874373.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <62ed781c88e60aee1048737e4e06557476f9659f.1629874373.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 06 Oct 2021 13:46:14 -0000

On Wed, Aug 25, 2021 at 02:03:56AM -0500, Glenn Washburn wrote:
> Perhaps using a newer UEFI firmware is the reason for the created test disk
> showing up as hd2 instead of hd3.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

