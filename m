Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pUkxj-0003uN-9m
	for mharc-grub-devel@gnu.org; Wed, 22 Feb 2023 03:58:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=LxYw=6S=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1pUkxf-0003ty-Ag
 for grub-devel@gnu.org; Wed, 22 Feb 2023 03:58:51 -0500
Received: from sonata.ens-lyon.org ([140.77.166.138])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from
 <SRS0=LxYw=6S=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org>)
 id 1pUkxd-0007Cy-S0
 for grub-devel@gnu.org; Wed, 22 Feb 2023 03:58:51 -0500
Received: from localhost (localhost [127.0.0.1])
 by sonata.ens-lyon.org (Postfix) with ESMTP id 6BF3A201AB;
 Wed, 22 Feb 2023 09:58:46 +0100 (CET)
Received: from sonata.ens-lyon.org ([127.0.0.1])
 by localhost (sonata.ens-lyon.org [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 1pGtlzTTClYg; Wed, 22 Feb 2023 09:58:46 +0100 (CET)
Received: from begin (nat-inria-interne-52-gw-01-bso.bordeaux.inria.fr
 [194.199.1.52])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by sonata.ens-lyon.org (Postfix) with ESMTPSA id 61BA0201AA;
 Wed, 22 Feb 2023 09:58:45 +0100 (CET)
Received: from samy by begin with local (Exim 4.96)
 (envelope-from <samuel.thibault@ens-lyon.org>) id 1pUkxY-004bU4-3C;
 Wed, 22 Feb 2023 09:58:44 +0100
Date: Wed, 22 Feb 2023 09:58:44 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: grub-devel@gnu.org, debian-hurd@lists.debian.org
Subject: Re: [PATCH v2] osdep/hurd/getroot: Remove unused variables in
 grub_util_find_hurd_root_device()
Message-ID: <20230222085844.ahr3lncwzpok2xla@begin>
Mail-Followup-To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 grub-devel@gnu.org, debian-hurd@lists.debian.org
References: <20230222084301.13780-1-glaubitz@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20230222084301.13780-1-glaubitz@physik.fu-berlin.de>
Organization: I am not organized
User-Agent: NeoMutt/20170609 (1.8.3)
Received-SPF: pass client-ip=140.77.166.138;
 envelope-from=SRS0=LxYw=6S=ens-lyon.org=samuel.thibault@bounce.ens-lyon.org;
 helo=sonata.ens-lyon.org
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 22 Feb 2023 08:58:51 -0000

John Paul Adrian Glaubitz, le mer. 22 févr. 2023 09:43:02 +0100, a ecrit:
> Found during a test build on Debian/hurd-i386 with --disable-werror enabled:
> 
> In file included from grub-core/osdep/getroot.c:12:
> grub-core/osdep/hurd/getroot.c: In function ‘grub_util_find_hurd_root_device’:
> grub-core/osdep/hurd/getroot.c:126:13: error: unused variable ‘next’ [-Werror=unused-variable]
>   126 |       char *next;
>       |             ^~~~
> grub-core/osdep/hurd/getroot.c:125:14: error: unused variable ‘size’ [-Werror=unused-variable]
>   125 |       size_t size;
>       |              ^~~~
> 
> Fixes: e981b0a24 (osdep/hurd/getroot: Use "part:" qualifier)
> 
> Signed-off-by: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>

Reviewed-by: Samuel Thibault <samuel.thibault@ens-lyon.org>

Thanks!

> ---
> v2:
> - Add missing Fixes tag
> ---
>  grub-core/osdep/hurd/getroot.c | 2 --
>  1 file changed, 2 deletions(-)
> 
> diff --git a/grub-core/osdep/hurd/getroot.c b/grub-core/osdep/hurd/getroot.c
> index af31f2c47..0efefdab4 100644
> --- a/grub-core/osdep/hurd/getroot.c
> +++ b/grub-core/osdep/hurd/getroot.c
> @@ -122,8 +122,6 @@ grub_util_find_hurd_root_device (const char *path)
>    if (strncmp (name, "device:", sizeof ("device:") - 1) == 0)
>      {
>        char *dev_name = name + sizeof ("device:") - 1;
> -      size_t size;
> -      char *next;
>  
>        if (dev_name[0] == '@')
>          {
> -- 
> 2.39.1
> 

