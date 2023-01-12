Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pG0Ma-00064v-Ba
	for mharc-grub-devel@gnu.org; Thu, 12 Jan 2023 11:23:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pG0MX-00063F-Sx
 for grub-devel@gnu.org; Thu, 12 Jan 2023 11:23:33 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pG0MW-00063p-CN
 for grub-devel@gnu.org; Thu, 12 Jan 2023 11:23:33 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39668 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164554AbjALQX0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 12 Jan 2023 17:23:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 12 Jan 2023 17:23:24 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH 0/6] Cryptomount testing
Message-ID: <20230112162324.3i5ktxsnseyss4la@tomti.i.net-space.pl>
References: <20230110220900.1248367-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230110220900.1248367-1-development@efficientek.com>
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
X-List-Received-Date: Thu, 12 Jan 2023 16:23:34 -0000

On Tue, Jan 10, 2023 at 04:08:54PM -0600, Glenn Washburn wrote:
> This patch series adds a variety of functional cryptomount LUKS1/2 tests by
> creating a LUKS container on the host and verifying that data inside can be
> read accurately from a virtualized GRUB. This should be especially useful
> when we eventually get around to upgrading the gcrypt library.
>
> Glenn
>
> Glenn Washburn (6):
>   grub-shell: Set exit status to qemu exit status
>   grub-shell: Only cleanup working directory file if QEMU does not fail
>     or timeout
>   grub-shell: Allow specifying non-default trim line contents
>   grub-shell: Trim line should always be matched from the beginning of
>     the line
>   grub-shell: Add halt_cmd variable to testcase namespace
>   tests: Add cryptomount functional test

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Thank you for adding the LUKS tests.

Daniel

