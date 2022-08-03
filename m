Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oJET7-0005ln-2k
	for mharc-grub-devel@gnu.org; Wed, 03 Aug 2022 09:31:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oJESp-0005ig-BW
 for grub-devel@gnu.org; Wed, 03 Aug 2022 09:31:09 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:52430)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oJESn-0001Nz-Ms
 for grub-devel@gnu.org; Wed, 03 Aug 2022 09:31:07 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:55684 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2132347AbiHCNbA (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 3 Aug 2022 15:31:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 3 Aug 2022 15:30:58 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 1/2] luks, luks2: Force header.uuid to be NULL
 terminated
Message-ID: <20220803133058.2f5nkrp55jjulvgx@tomti.i.net-space.pl>
References: <cover.1658475502.git.development@efficientek.com>
 <5b736b245bc6470b77c08073410c0d1d0e0d5a62.1658475502.git.development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5b736b245bc6470b77c08073410c0d1d0e0d5a62.1658475502.git.development@efficientek.com>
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
X-List-Received-Date: Wed, 03 Aug 2022 13:31:10 -0000

On Fri, Jul 22, 2022 at 02:43:13AM -0500, Glenn Washburn wrote:
> According to the LUKS specification the uuid header field is of data type
> "char[]", which is defined as "a string stored as null terminated sequence
> of 8-bit characters". So enforce this by adding a null byte as the last byte
> of the uuid. The LUKS2 specification defers to the LUKS1 specification in
> this regard.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>

In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Though I want to ask you to add a sentence to the commit message saying
why current code works now. And a second sentence should say the part of
existing code making it work will be removed by subsequent patch.
Otherwise it is not really clear why this patch is needed...

Or maybe we should merge patch #1 and #2... However, I do not have strong
opinion here.

Daniel

