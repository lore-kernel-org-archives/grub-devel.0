Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lPpve-0004Nd-Vg
	for mharc-grub-devel@gnu.org; Fri, 26 Mar 2021 13:07:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38806)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lPpvd-0004M7-Kz
 for grub-devel@gnu.org; Fri, 26 Mar 2021 13:07:21 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43823)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lPpvc-000672-8Q
 for grub-devel@gnu.org; Fri, 26 Mar 2021 13:07:21 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:54910 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S170146AbhCZRHK (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 26 Mar 2021 18:07:10 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 26 Mar 2021 18:07:08 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Nikita Ermakov <arei@altlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] Linux loader for riscv64
Message-ID: <20210326170708.4x6ssymu6hpglm4f@tomti.i.net-space.pl>
References: <20210324145028.2867714-1-arei@altlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210324145028.2867714-1-arei@altlinux.org>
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
X-List-Received-Date: Fri, 26 Mar 2021 17:07:21 -0000

Hi Nikita,

On Wed, Mar 24, 2021 at 05:50:26PM +0300, Nikita Ermakov wrote:
> Hello.
>
> In this patch series I would like to add a possibility to load Linux kernel
> with a EFI stub on riscv64 platform.

Thank you for your patches. Sadly we are in code freeze stage before
release. So, your patch set does not count as a release material at this
point. I will take a look at it after release. Sorry for the inconvenience.

Daniel

