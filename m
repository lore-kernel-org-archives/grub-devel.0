Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXMKY-0002wn-Pr
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2023 08:17:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXMKB-0002ne-H1
 for grub-devel@gnu.org; Wed, 01 Mar 2023 08:16:56 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pXMK8-0001TR-Cn
 for grub-devel@gnu.org; Wed, 01 Mar 2023 08:16:49 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44510 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2174039AbjCANQq (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 1 Mar 2023 14:16:46 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 1 Mar 2023 14:16:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Michael Chang <mchang@suse.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] devmapper: Fix build error on 32bit host
Message-ID: <20230301131643.ff3akfyt5lvnoz4t@tomti.i.net-space.pl>
References: <20230301092308.14589-1-mchang@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20230301092308.14589-1-mchang@suse.com>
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
X-List-Received-Date: Wed, 01 Mar 2023 13:17:03 -0000

On Wed, Mar 01, 2023 at 05:23:08PM +0800, Michael Chang via Grub-devel wrote:
> The gcc build has failed for 32bit host (for eg, i386-emu and arm-emu)
> due to mismatch between format specifier and data type.
>
> ../grub-core/osdep/devmapper/getroot.c: In function
> 'grub_util_pull_devmapper':
>
> ../grub-core/osdep/devmapper/getroot.c:265:75: error: format '%lu'
> expects argument of type 'long unsigned int', but argument 2 has type
> 'int' [-Werror=format=]
>
> ../grub-core/osdep/devmapper/getroot.c:276:80: error: format '%lu'
> expects argument of type 'long unsigned int', but argument 2 has type
> 'int' [-Werror=format=]
>
> This patch fixes the problem by casting the type of calculated offset to
> grub_size_t and use platform PRIuGRUB_SIZE as format specifier.
>
> Signed-off-by: Michael Chang <mchang@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

