Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oyEsQ-0001tc-Dx
	for mharc-grub-devel@gnu.org; Thu, 24 Nov 2022 11:15:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oyEsP-0001st-9K
 for grub-devel@gnu.org; Thu, 24 Nov 2022 11:15:01 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oyEsN-0003K3-Ui
 for grub-devel@gnu.org; Thu, 24 Nov 2022 11:15:01 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59924 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2161504AbiKXQO4 (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Nov 2022 17:14:56 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Nov 2022 17:14:52 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Ismael Luceno <iluceno@suse.de>
Cc: grub-devel@gnu.org, Michael Chang <mchang@suse.com>
Subject: Re: [PATCH v3 0/2] Fix installation issues on ppc64le
Message-ID: <20221124161452.e2nyero6tanrsyhq@tomti.i.net-space.pl>
References: <20220905123947.18468-1-iluceno@suse.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220905123947.18468-1-iluceno@suse.de>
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
X-List-Received-Date: Thu, 24 Nov 2022 16:15:01 -0000

On Mon, Sep 05, 2022 at 02:39:45PM +0200, Ismael Luceno wrote:
> If the nvram device is non-functional, e.g. because the nvram module isn't
> loaded and it's file been removed from the filesystem, thus can't be
> loaded, the installation will be attempted but the system will be left in
> an unbootable state.
>
> The boot process shows:
>
>     Welcome to GRUB!
>
>     error: ../../grub-core/kern/dl.c:380:symbol `grub_disk_get_size' not found.
>     Entering rescue mode...
>     grub rescue>
>
> Introduce a point of no return after embedding grub in the PReP
> partition, and make sure /dev/nvram is functional or fail early.
>
> Ismael Luceno (2):
>   grub-install: Ensure a functional /dev/nvram
>   grub-install: Add point of no return for IEEE1275 on powerpc

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

