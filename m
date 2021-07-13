Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m3Efw-0005T6-VK
	for mharc-grub-devel@gnu.org; Tue, 13 Jul 2021 05:26:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52012)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1m3Efu-0005Sy-TI
 for grub-devel@gnu.org; Tue, 13 Jul 2021 05:25:59 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:33865 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1m3Efn-0005Od-OU
 for grub-devel@gnu.org; Tue, 13 Jul 2021 05:25:58 -0400
Received: from [141.14.220.45] (g45.guest.molgen.mpg.de [141.14.220.45])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 0A77861E64876;
 Tue, 13 Jul 2021 11:25:50 +0200 (CEST)
Subject: Re: [PATCH 2/2] grub2: use stat instead of udevadm for partition
 lookup
To: Petr Vorel <pvorel@suse.cz>
Cc: Jeff Mahoney <jeffm@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 Michael Chang <mchang@suse.com>, Mike Gilbert <floppym@gentoo.org>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <20210708155558.26466-1-pvorel@suse.cz>
 <20210708155558.26466-3-pvorel@suse.cz>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <33f16d1e-162c-6eb1-b0d0-fa69d4a2dbe4@molgen.mpg.de>
Date: Tue, 13 Jul 2021 11:25:49 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <20210708155558.26466-3-pvorel@suse.cz>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -56
X-Spam_score: -5.7
X-Spam_bar: -----
X-Spam_report: (-5.7 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1.479,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 13 Jul 2021 09:26:00 -0000

Dear Petr, dear Jeff,


Am 08.07.21 um 17:55 schrieb Petr Vorel:
> From: Jeff Mahoney <jeffm@suse.com>
> 
> sysfs_partition_path calls udevadm to resolve the sysfs path for
> a block device. That can be accomplished by stating the device node
> and using the major/minor to follow the symlinks in /sys/dev/block/.
> 
> This cuts the execution time of grub2-mkconfig from 10s to 2s on
> my system.

Petr, where you able to reproduce this issue? Could the specifications 
of Jeff’s system be added to the commit message?

> Signed-off-by: Jeff Mahoney <jeffm@suse.com>
> [ pvorel: include grub/osdep/major.h ]
> Signed-off-by: Petr Vorel <pvorel@suse.cz>
> ---
>   grub-core/osdep/linux/hostdisk.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
> 
> diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/hostdisk.c
> index da62f924e..43dc4b0ba 100644
> --- a/grub-core/osdep/linux/hostdisk.c
> +++ b/grub-core/osdep/linux/hostdisk.c
> @@ -31,6 +31,7 @@
>   #include <grub/misc.h>
>   #include <grub/i18n.h>
>   #include <grub/list.h>
> +#include <grub/osdep/major.h>
>   
>   #include <stdio.h>
>   #include <stdlib.h>
> @@ -105,6 +106,13 @@ sysfs_partition_path (const char *dev, const char *entry)
>     char *buf = NULL;
>     size_t len = 0;
>     char *path = NULL;
> +  struct stat st;
> +  int ret;
> +
> +  ret = stat(dev, &st);
> +  if (ret == 0 && S_ISBLK(st.st_mode))
> +    return xasprintf ("/sys/dev/block/%u:%u/%s",
> +		      major (st.st_rdev), minor (st.st_rdev), entry);
>   
>     argv[0] = "udevadm";
>     argv[1] = "info";

Now the non-block device case has one stat call more executed each time.


Kind regards,

Paul

