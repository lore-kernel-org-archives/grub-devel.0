Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ligD5-0000iQ-P3
	for mharc-grub-devel@gnu.org; Mon, 17 May 2021 12:35:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35920)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ligD0-0000fh-HE
 for grub-devel@gnu.org; Mon, 17 May 2021 12:35:12 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:43994)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ligCy-0007XC-KV
 for grub-devel@gnu.org; Mon, 17 May 2021 12:35:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51190 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2100154AbhEQQfA (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 May 2021 18:35:00 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 May 2021 18:34:55 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Egor Ignatov <egori@altlinux.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] Fix backspace in the username login prompt
Message-ID: <20210517163455.emaaayainypah2r4@tomti.i.net-space.pl>
References: <20210507151010.7fzbexpdg4y7og73@tomti.i.net-space.pl>
 <20210511065239.163350-1-egori@altlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210511065239.163350-1-egori@altlinux.org>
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
X-List-Received-Date: Mon, 17 May 2021 16:35:13 -0000

On Tue, May 11, 2021 at 09:52:39AM +0300, Egor Ignatov wrote:
> This patch fixes a bug when backspace key does not work in the
> username login prompt. It allows backspace characters in the BIDI
> visual line. Thus grub_gfxterm_putchar receives '\b' chars that
> were previously ignored.
>
> Signed-off-by: Egor Ignatov <egori@altlinux.org>
> ---
> > Did you test this patch with other BIDI type BN characters [1]? I am not
>
> You are right, I added a check to handle only backspace characters
>
> > convinced it works with them as expected. I think earlier version of your
> > patch was more promising...
>
> Earlier versions of my patch included workaround for special case when
> the password is longer than one line. This scenario is not very
> realistic and I dont think it's worth complicating the codebase.
>
> Thank you for your response.
> Let me know if you have any concerns about this version.

Did you test your patch outside of username login prompt, e.g. CLI or
menu entry editing? I am afraid your patch breaks at least these cases.

Daniel

> Egor
>
>  grub-core/normal/charset.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/grub-core/normal/charset.c b/grub-core/normal/charset.c
> index 4dfcc3107..8e7add1f8 100644
> --- a/grub-core/normal/charset.c
> +++ b/grub-core/normal/charset.c
> @@ -931,6 +931,8 @@ grub_bidi_line_logical_to_visual (const grub_uint32_t *logical,
>  	    pop_stack ();
>  	    break;
>  	  case GRUB_BIDI_TYPE_BN:
> +	    if (visual[visual_len].base == '\b')
> +	      visual_len++;
>  	    break;
>  	  case GRUB_BIDI_TYPE_R:
>  	  case GRUB_BIDI_TYPE_AL:

