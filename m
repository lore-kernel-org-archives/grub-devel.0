Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kkV9u-0007Uq-6m
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2020 11:39:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43994)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kkV9t-0007Ui-7m
 for grub-devel@gnu.org; Wed, 02 Dec 2020 11:39:13 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:34869)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kkV9r-0007Wk-Ga
 for grub-devel@gnu.org; Wed, 02 Dec 2020 11:39:12 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39444 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S151513AbgLBQiy (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 2 Dec 2020 17:38:54 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 2 Dec 2020 17:38:23 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Subject: Re: [PATCH] efi/tpm: Extract duplicate code into independent functions
Message-ID: <20201202163823.yexpwgdcjqhn7qfb@tomti.i.net-space.pl>
References: <20201029134949.95226-1-tianjia.zhang@linux.alibaba.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201029134949.95226-1-tianjia.zhang@linux.alibaba.com>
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
X-List-Received-Date: Wed, 02 Dec 2020 16:39:13 -0000

On Thu, Oct 29, 2020 at 09:49:49PM +0800, Tianjia Zhang wrote:
> Part of the code logic for processing the return value of efi
> log_extend_event is repetitive and complicated. Extract the
> repetitive code into an independent function.
>
> Signed-off-by: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

