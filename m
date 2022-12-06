Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p2Zla-0007ks-Rc
	for mharc-grub-devel@gnu.org; Tue, 06 Dec 2022 10:21:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p2ZlY-0007kh-O2
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:21:52 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1p2ZlW-00009I-Ue
 for grub-devel@gnu.org; Tue, 06 Dec 2022 10:21:52 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54590 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2164547AbiLFPVe (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 6 Dec 2022 16:21:34 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 6 Dec 2022 16:21:31 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Steve McIntyre <steve@einval.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] kern/file: Fix error handling in grub_file_open()
Message-ID: <20221206152131.2d75oucjb34r6yp5@tomti.i.net-space.pl>
References: <20221206014511.1768868-1-steve@einval.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221206014511.1768868-1-steve@einval.com>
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
X-List-Received-Date: Tue, 06 Dec 2022 15:21:53 -0000

On Tue, Dec 06, 2022 at 01:45:11AM +0000, Steve McIntyre wrote:
> grub_file_open() calls grub_file_get_device_name(), but doesn't check
> the return. Instead, it checks if grub_errno is set.
>
> However, nothing initialises grub_errno here when grub_file_open()
> starts. This means that trying to open one file that doesn't exist and
> then trying to open another file that does will (incorrectly) also
> fail to open that second file.
>
> Let's fix that.
>
> Signed-off-by: Steve McIntyre <steve@einval.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

