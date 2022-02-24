Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNJs6-0008Nx-KT
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2022 14:33:50 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35956)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNJs4-0008Hf-V7
 for grub-devel@gnu.org; Thu, 24 Feb 2022 14:33:48 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:37042)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNJs3-0003kH-EC
 for grub-devel@gnu.org; Thu, 24 Feb 2022 14:33:48 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60710 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2127808AbiBXTdp (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Feb 2022 20:33:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Feb 2022 20:33:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 2/2] search: new --efidisk-only option on EFI systems
Message-ID: <20220224193343.yj3tmh535thri2kx@tomti.i.net-space.pl>
References: <20220208073911.82147-1-rmetrich@redhat.com>
 <20220208073911.82147-2-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220208073911.82147-2-rmetrich@redhat.com>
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
X-List-Received-Date: Thu, 24 Feb 2022 19:33:49 -0000

On Tue, Feb 08, 2022 at 08:39:11AM +0100, Renaud Métrich wrote:
> When using 'search' on EFI systems, we sometimes want to exclude devices
> that are not EFI disks (e.g. md, lvm).
> This is typically used when wanting to chainload when having a software
> raid (md) for EFI partition:
> with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar
> to 'md/boot_efi' which cannot be used for chainloading since there is no
> effective EFI device behind.
>
> This commit also refactors handling of --no-floppy option.

Please split this patch in two then. One for the --no-floppy change and
another one for --efidisk-only addition.

> Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
> ---
>  grub-core/commands/search.c      | 27 +++++++++++++++++++++++----
>  grub-core/commands/search_wrap.c | 18 ++++++++++++------
>  include/grub/search.h            | 15 ++++++++++++---

Please add --efidisk-only option to the GRUB docs.

Daniel

