Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFMw9-0007DW-15
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2020 15:36:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56682)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kFMw7-0007DI-Dv
 for grub-devel@gnu.org; Mon, 07 Sep 2020 15:36:19 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33321)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1kFMw5-0004zi-A3
 for grub-devel@gnu.org; Mon, 07 Sep 2020 15:36:19 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36752 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S184835AbgIGTgL (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 7 Sep 2020 21:36:11 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 7 Sep 2020 21:36:09 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Alexey Makhalov <amakhalov@vmware.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] tftp: roll-over block counter to prevent data packets
 timeouts
Message-ID: <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
References: <20200901123035.1048013-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200901123035.1048013-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/07 15:36:12
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Mon, 07 Sep 2020 19:36:19 -0000

On Tue, Sep 01, 2020 at 02:30:35PM +0200, Javier Martinez Canillas wrote:
> Commit 781b3e5efc3 ("tftp: Do not use priority queue") caused a regression

Please drop the quotes.

> when fetching files over TFTP whose size is bigger than 65535 * block size.
>
>   grub> linux /images/pxeboot/vmlinuz
>   grub> echo $?
>   0
>   grub> initrd /images/pxeboot/initrd.img
>   error: timeout reading '/images/pxeboot/initrd.img'.
>   grub> echo $?
>   28
>
> It is caused by the block number counter being a 16-bit field, which leads
> to a maximum file size of ((1 << 16) - 1) * block size. Because GRUB sets
> the block size to 1024 octets (by using the TFTP Blocksize Option from RFC
> 2348 [0]), the maximum file size that can be transferred is 67107840 bytes.
>
> The TFTP PROTOCOL (REVISION 2) RFC 1350 [1] does not mention what a client
> should do when a file size is bigger than the maximum, but most TFTP hosts
> support the block number counter to be rolled over. That is, acking a data
> packet with a block number of 0 is taken as if the 65356th block was acked.
>
> It was working before because the block counter roll-over was happening due
> an overflow. But that got fixed by the mentioned commit, which led to the
> regression when attempting to fetch files larger than the maximum size.
>
> To allow TFTP file transfers of unlimited size again, re-introduce a block
> counter roll-over so the data packets are acked preventing the timeouts.
>
> [0]: https://tools.ietf.org/html/rfc2348
> [1]: https://tools.ietf.org/html/rfc1350
>
> Fixes: 781b3e5efc3 ("tftp: Do not use priority queue")

Please drop this line.

> Suggested-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
>
> ---
>
>  grub-core/net/tftp.c | 17 +++++++++++++++--
>  1 file changed, 15 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/net/tftp.c b/grub-core/net/tftp.c
> index 644135caf46..ba90c2bc45a 100644
> --- a/grub-core/net/tftp.c
> +++ b/grub-core/net/tftp.c
> @@ -29,6 +29,8 @@
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> +#define BLK_MASK ((1 << 16) - 1)
> +
>  /* IP port for the MTFTP server used for Intel's PXE */
>  enum
>    {
> @@ -183,8 +185,19 @@ tftp_receive (grub_net_udp_socket_t sock __attribute__ ((unused)),
>  	  return GRUB_ERR_NONE;
>  	}
>
> -      /* Ack old/retransmitted block. */
> -      if (grub_be_to_cpu16 (tftph->u.data.block) < data->block + 1)
> +      /*
> +       * Ack old/retransmitted block.
> +       *
> +       * The block number is a 16-bit counter, thus the maximum file size that
> +       * could be transfered is 65535 * block size. Most TFTP hosts support to
> +       * roll-over the block counter to allow unlimited transfer file size.
> +       *
> +       * This behavior is not defined in the RFC 1350 [0] but is implemented by
> +       * most TFTP clients and hosts.
> +       *
> +       * [0]: https://tools.ietf.org/html/rfc1350
> +       */
> +      if (grub_be_to_cpu16 (tftph->u.data.block) < ((data->block + 1) & BLK_MASK))
>  	ack (data, grub_be_to_cpu16 (tftph->u.data.block));
>        /* Ignore unexpected block. */
>        else if (grub_be_to_cpu16 (tftph->u.data.block) > data->block + 1)

I think the fix is incomplete. You should change the line above too.

However, why do not do "((grub_uint16_t) (data->block + 1))" instead of
"& BLK_MASK" in general?

Daniel

