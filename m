Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1klABX-0006w8-D6
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2020 07:27:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:55012)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1klABR-0006vx-Lc
 for grub-devel@gnu.org; Fri, 04 Dec 2020 07:27:35 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:39909)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1klABP-00069v-4T
 for grub-devel@gnu.org; Fri, 04 Dec 2020 07:27:33 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45556 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S143542AbgLDM1W (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 4 Dec 2020 13:27:22 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 4 Dec 2020 13:27:18 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Ignat Korchagin <ignat@cloudflare.com>,
 Michael Chang <mchang@suse.com>, Peter Jones <pjones@redhat.com>,
 Marco A Benatto <mbenatto@redhat.com>, Leif Lindholm <leif@nuviainc.com>
Subject: Re: [PATCH 0/9] Add UEFI Secure Boot detection and report the status
 to Linux
Message-ID: <20201204122718.4fglcpjmxc3beybh@tomti.i.net-space.pl>
References: <20201203150151.848077-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20201203150151.848077-1-javierm@redhat.com>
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
X-List-Received-Date: Fri, 04 Dec 2020 12:27:35 -0000

On Thu, Dec 03, 2020 at 04:01:41PM +0100, Javier Martinez Canillas wrote:
>
> This patch series adds support for the GRUB to detect the UEFI Secure Boot
> status using the SecureBoot and SetupMode EFI variables. It also reports
> this to Linux by setting the .secure_boot field of struct boot_params.
>
> Besides that, it contains some cleanups and fixes mostly around EFI support.

For all the patches: Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will take them next week.

Daniel

