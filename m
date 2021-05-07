Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lf27b-0006Pv-44
	for mharc-grub-devel@gnu.org; Fri, 07 May 2021 11:10:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44838)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lf27Z-0006PD-80
 for grub-devel@gnu.org; Fri, 07 May 2021 11:10:29 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:45001)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1lf27X-0000Q7-FJ
 for grub-devel@gnu.org; Fri, 07 May 2021 11:10:28 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50754 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2101076AbhEGPKR (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 7 May 2021 17:10:17 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 7 May 2021 17:10:10 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Egor Ignatov <egori@altlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix backspace in the username login prompt
Message-ID: <20210507151010.7fzbexpdg4y7og73@tomti.i.net-space.pl>
References: <20210429144348.7950-1-egori@altlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210429144348.7950-1-egori@altlinux.org>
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
X-List-Received-Date: Fri, 07 May 2021 15:10:29 -0000

First of all, sorry for late reply but I am busy...

On Thu, Apr 29, 2021 at 05:43:48PM +0300, Egor Ignatov wrote:
> This patch fixes an old bug when backspace key does not work in the
> username login prompt. It allows BIDI type BN characters (control
> chars like '\b') in the visual line. And when grub_gfxterm_putchar
> recieves this line it successfully processes backspace.

Did you test this patch with other BIDI type BN characters [1]? I am not
convinced it works with them as expected. I think earlier version of your
patch was more promising...

> Signed-off-by: Egor Ignatov <egori@altlinux.org>
> ---
> Hi, I'd like to try to propose this patch again. I'm new to the open
> source community, so any feedback and suggestions will be appreciated.
>
>  grub/grub-core/normal/charset.c | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/grub/grub-core/normal/charset.c b/grub/grub-core/normal/charset.c
> index b0ab47d73..30e819bdf 100644
> --- a/grub/grub-core/normal/charset.c
> +++ b/grub/grub-core/normal/charset.c
> @@ -925,6 +925,7 @@ grub_bidi_line_logical_to_visual (const grub_uint32_t *logical,
>  	    pop_stack ();
>  	    break;
>  	  case GRUB_BIDI_TYPE_BN:
> +	    visual_len++;
>  	    break;
>  	  case GRUB_BIDI_TYPE_R:
>  	  case GRUB_BIDI_TYPE_AL:

Daniel

[1] https://www.compart.com/en/unicode/bidiclass/BN

