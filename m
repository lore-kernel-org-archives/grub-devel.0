Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pEti9-0005Ne-Ro
	for mharc-grub-devel@gnu.org; Mon, 09 Jan 2023 10:05:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pEti6-0005L8-Id
 for grub-devel@gnu.org; Mon, 09 Jan 2023 10:05:15 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1pEti4-0004F7-RA
 for grub-devel@gnu.org; Mon, 09 Jan 2023 10:05:14 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39880 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1930926AbjAIPEx (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 9 Jan 2023 16:04:53 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 9 Jan 2023 16:04:50 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Maxim Fomin <maxim@fomin.one>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
 "development@efficientek.com" <development@efficientek.com>
Subject: Re: [PATCH v2] Fix possible integer overflow in i386-pc mode with
 large partitions
Message-ID: <20230109150450.gsn6ydowcjwbnooi@tomti.i.net-space.pl>
References: <UH-J0LOPqsZuGPkRXs1I0uqLMNiQBLXmlgq5xn3pSQB3s8qMSnxJc630-Wo1uoOpegNn1i-HyK2RaSvhGEaw7x83CiRQo6gDh_E8_vCNH3o=@fomin.one>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <UH-J0LOPqsZuGPkRXs1I0uqLMNiQBLXmlgq5xn3pSQB3s8qMSnxJc630-Wo1uoOpegNn1i-HyK2RaSvhGEaw7x83CiRQo6gDh_E8_vCNH3o=@fomin.one>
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
X-List-Received-Date: Mon, 09 Jan 2023 15:05:16 -0000

On Wed, Dec 28, 2022 at 05:40:06PM +0000, Maxim Fomin wrote:
> From f9e2970e5731f13fdc506dbf5c722fd24b20a1aa Mon Sep 17 00:00:00 2001
> From: Maxim Fomin <maxim@fomin.one>
> Date: Wed, 28 Dec 2022 20:25:05 +0000
> Subject: [PATCH v2] Fix possible integer overflow in i386-pc mode with large
>  partitions
>
> The i386-pc mode supports MBR partition scheme
> where maximum partition size is 2 TiB. In case
> of large partitions left shift expression with
> unsigned long int 'length' object may cause
> integer overflow making calculated partition
> size less than true value. This issue is fixed
> by increasing the size of 'length' integer type.
> ---
>  grub-core/kern/fs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/fs.c b/grub-core/kern/fs.c
> index b9508296d..7ad0aaf4e 100644
> --- a/grub-core/kern/fs.c
> +++ b/grub-core/kern/fs.c
> @@ -130,7 +130,7 @@ grub_fs_probe (grub_device_t device)
>  struct grub_fs_block
>  {
>    grub_disk_addr_t offset;
> -  unsigned long length;
> +  grub_disk_addr_t length;

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

