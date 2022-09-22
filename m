Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1obRW4-0000RI-Jy
	for mharc-grub-devel@gnu.org; Thu, 22 Sep 2022 15:05:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57268)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obRW3-0000NS-Az
 for grub-devel@gnu.org; Thu, 22 Sep 2022 15:05:43 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33929)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1obRW1-0002KL-MF
 for grub-devel@gnu.org; Thu, 22 Sep 2022 15:05:43 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:56062 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2159289AbiIVTFg (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 22 Sep 2022 21:05:36 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 22 Sep 2022 21:05:33 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, phcoder@gmail.com,
 Masahiro Matsuya <mmatsuya@redhat.com>
Subject: Re: [PATCH v2] net/drivers/ieee1275/ofnet: fix incorrect netmask
Message-ID: <20220922190533.lwxkytp5fznw7p6t@tomti.i.net-space.pl>
References: <20220824173637.31425-1-rharwood@redhat.com>
 <20220824173637.31425-2-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220824173637.31425-2-rharwood@redhat.com>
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
X-List-Received-Date: Thu, 22 Sep 2022 19:05:43 -0000

On Wed, Aug 24, 2022 at 01:36:37PM -0400, Robbie Harwood wrote:
> From: Masahiro Matsuya <mmatsuya@redhat.com>
>
> The netmask configured in firmware is not respected on ppc64 (big
> endian).  When 255.255.252.0 is set as netmask in firmware, the
> following is the value of bootpath string in
> grub_ieee1275_parse_bootpath():
>
> /vdevice/l-lan@30000002:speed=auto,duplex=auto,192.168.88.10,,192.168.89.113,192.168.88.1,5,5,255.255.252.0,512
>
> The netmask in this bootpath is no problem, since it's a value specified
> in firmware.  But the value of 'subnet_mask.ipv4' was set with
> 0xfffffc00, and __builtin_ctz (~grub_le_to_cpu32 (subnet_mask.ipv4))
> returned 16 (not 22).  As a result, 16 was used for netmask wrongly:
>
> 1111 1111 1111 1111 1111 1100 0000 0000 # subnet_mask.ipv4 (=0xfffffc00)
> 0000 0000 1111 1100 1111 1111 1111 1111 # grub_le_to_cpu32 (subnet_mask.ipv4)
> 1111 1111 0000 0011 0000 0000 0000 0000 # ~grub_le_to_cpu32 (subnet_mask.ipv4)
>
> and the count of zero with __builtin_ctz can be 16.  This patch changes
> it as below:
>
> 1111 1111 1111 1111 1111 1100 0000 0000 # subnet_mask.ipv4 (=0xfffffc00)
> 0000 0000 1111 1100 1111 1111 1111 1111 # grub_le_to_cpu32 (subnet_mask.ipv4)
> 1111 1111 1111 1111 1111 1100 0000 0000 # grub_be_to_cpu32 (subnet_mask.ipv4)
> 0000 0000 0000 0000 0000 0011 1111 1111 # ~grub_be_to_cpu32 (subnet_mask.ipv4)
>
> The count of zero with __builtin_clz can be 22.  (clz counts the number
> of one bits preceding the most significant zero bit)
>
> Signed-off-by: Masahiro Matsuya <mmatsuya@redhat.com>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

