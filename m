Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXPfw-0007qm-Gm
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2022 11:47:02 -0400
Received: from eggs.gnu.org ([209.51.188.92]:49786)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nXPfr-0007q1-Kh
 for grub-devel@gnu.org; Thu, 24 Mar 2022 11:46:56 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39254)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nXPfp-0006IP-RL
 for grub-devel@gnu.org; Thu, 24 Mar 2022 11:46:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43942 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2137397AbiCXPqu (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Mar 2022 16:46:50 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Mar 2022 16:46:38 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v5 0/3] search: new --efidisk-only option on EFI systems
Message-ID: <20220324154638.6lnh2qqn63qxq7iv@tomti.i.net-space.pl>
References: <20220307100620.34309-1-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220307100620.34309-1-rmetrich@redhat.com>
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
X-List-Received-Date: Thu, 24 Mar 2022 15:46:58 -0000

On Mon, Mar 07, 2022 at 11:06:17AM +0100, Renaud Métrich wrote:
> When using 'search' on EFI systems, we sometimes want to exclude devices
> that are not EFI disks (e.g. md, lvm).
> This is typically used when wanting to chainload when having a software
> raid (md) for EFI partition:
> with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar
> to 'md/boot_efi' which cannot be used for chainloading since there is no
> effective EFI device behind.
>
> This set of patches also refactor handling of --no-floppy option.
>
> Changes in this version compared to reviewed one (PATCH v3, by Daniel):
>
> - split --no-floppy refactoring (patch 2/3)
> - fixed unitialized declaration of stack variable 'flags' (patch 2/3)
> - documented --efidisk-only option (patch 3/3)

For both patches Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...

There are a few nits but I will fix them for you this time.

Daniel

