Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oP2O6-0005HM-EB
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 09:50:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47124)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP2Ny-0005Gz-Pv
 for grub-devel@gnu.org; Fri, 19 Aug 2022 09:50:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53081)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oP2Nx-0005c9-79
 for grub-devel@gnu.org; Fri, 19 Aug 2022 09:50:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35956 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152698AbiHSNt5 (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 19 Aug 2022 15:49:57 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 19 Aug 2022 15:49:54 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, pmenzel@molgen.mpg.de, javierm@redhat.com,
 development@efficientek.com
Subject: Re: [PATCH v4 0/5] Improve logic to check for fwsetup support
Message-ID: <20220819134954.hbkphxx45r2x2jqb@tomti.i.net-space.pl>
References: <20220818175013.82579-1-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220818175013.82579-1-rharwood@redhat.com>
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
X-List-Received-Date: Fri, 19 Aug 2022 13:50:12 -0000

On Thu, Aug 18, 2022 at 01:50:08PM -0400, Robbie Harwood wrote:
> In this version: fix wrong arg parsing in patch to address Glenn's review.
>
> Be well,
> --Robbie
>
> Javier Martinez Canillas (2):
>   templates: Check for EFI at runtime instead of config generation time
>   efi: Print an error if boot to firmware setup is not supported
>
> Robbie Harwood (3):
>   commands/efi/efifwsetup: Add missing grub_free()s
>   Make all grub_efi_guid_t variables static
>   Don't display a uefi-firmware entry if it's not supported

For all the patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

Though please post separate patch which adds description of new fwsetup
option to the GRUB documentation.

Daniel

