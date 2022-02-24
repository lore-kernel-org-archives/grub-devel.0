Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNJy2-0006fa-LC
	for mharc-grub-devel@gnu.org; Thu, 24 Feb 2022 14:39:58 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37434)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNJxx-0006ZE-49
 for grub-devel@gnu.org; Thu, 24 Feb 2022 14:39:53 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:37057)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nNJxu-0004jE-9s
 for grub-devel@gnu.org; Thu, 24 Feb 2022 14:39:51 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60720 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2127736AbiBXTjp (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Feb 2022 20:39:45 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Feb 2022 20:39:43 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Renaud =?iso-8859-1?Q?M=E9trich?= <rmetrich@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/2] lsefi: fixed memory leaks
Message-ID: <20220224193943.nn3medi6ndbnv52o@tomti.i.net-space.pl>
References: <20220215130522.88835-1-rmetrich@redhat.com>
 <20220215130522.88835-2-rmetrich@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220215130522.88835-2-rmetrich@redhat.com>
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
X-List-Received-Date: Thu, 24 Feb 2022 19:39:53 -0000

On Tue, Feb 15, 2022 at 02:05:21PM +0100, Renaud Métrich wrote:
> Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
> ---
>  grub-core/commands/efi/lsefi.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/grub-core/commands/efi/lsefi.c b/grub-core/commands/efi/lsefi.c
> index d1ce99af4..b1f2d4695 100644
> --- a/grub-core/commands/efi/lsefi.c
> +++ b/grub-core/commands/efi/lsefi.c
> @@ -136,8 +136,12 @@ grub_cmd_lsefi (grub_command_t cmd __attribute__ ((unused)),
>  			 (unsigned) protocols[j]->data4[7]);
>  	}
>
> +      if (protocols)
> +	grub_efi_free_pool (protocols);

The grub_efi_free_pool() does not exist in upstream. I think we are
missing a patch from downstream.

Daniel

