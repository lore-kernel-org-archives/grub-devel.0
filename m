Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iRxTx-0005Lw-Vh
	for mharc-grub-devel@gnu.org; Tue, 05 Nov 2019 06:58:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50965)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1iRxTq-0005It-N8
 for grub-devel@gnu.org; Tue, 05 Nov 2019 06:58:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1iRxTo-0004Un-P7
 for grub-devel@gnu.org; Tue, 05 Nov 2019 06:58:38 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:52605)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1iRxTm-0004Py-NQ
 for grub-devel@gnu.org; Tue, 05 Nov 2019 06:58:36 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50730 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1844066AbfKEL6b (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 5 Nov 2019 12:58:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 5 Nov 2019 12:58:28 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <MChang@suse.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] Warn the user to edit environment block by grub-editenv
Message-ID: <20191105115828.iknkwhvmmt56y56g@tomti.i.net-space.pl>
References: <20191105092010.29652-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191105092010.29652-1-mchang@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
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
X-List-Received-Date: Tue, 05 Nov 2019 11:58:41 -0000

On Tue, Nov 05, 2019 at 09:20:22AM +0000, Michael Chang wrote:
> The environment block is a preallocated 1024-byte file serves as persistent
> storage for environment variables. It has its own format which is sensitive to
> corruption if using editor doesn't know how to process it. Besides the editor
> may inadvertantly change size allocation that could have it sparse the
> filesystem which could lead to unexpected outcome.
>
> This patch adds message in grubenv file to warn the user from editing it by
> tools other than grub-editenv.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

