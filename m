Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lGmJU-0005lG-Bw
	for mharc-grub-devel@gnu.org; Mon, 01 Mar 2021 12:26:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38978)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lGmJS-0005kx-VR
 for grub-devel@gnu.org; Mon, 01 Mar 2021 12:26:30 -0500
Received: from caffeine.csclub.uwaterloo.ca
 ([2620:101:f000:4901:c5c:0:caff:e12e]:60553)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsorense@csclub.uwaterloo.ca>)
 id 1lGmJR-0002S8-BV
 for grub-devel@gnu.org; Mon, 01 Mar 2021 12:26:30 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
 id E4E21460D13; Mon,  1 Mar 2021 12:26:26 -0500 (EST)
Date: Mon, 1 Mar 2021 12:26:26 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Egor Ignatov <egori@altlinux.org>
Subject: Re: [PATCH] password: Fix backspace in username prompt
Message-ID: <20210301172626.abzrr7xdoiban2yk@csclub.uwaterloo.ca>
References: <20210301075840.11283-1-egori@basealt.ru>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20210301075840.11283-1-egori@basealt.ru>
User-Agent: NeoMutt/20170113 (1.7.2)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
Received-SPF: pass client-ip=2620:101:f000:4901:c5c:0:caff:e12e;
 envelope-from=lsorense@csclub.uwaterloo.ca; helo=caffeine.csclub.uwaterloo.ca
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
X-List-Received-Date: Mon, 01 Mar 2021 17:26:31 -0000

On Mon, Mar 01, 2021 at 10:58:40AM +0300, Egor Ignatov wrote:
> From: Egor Ignatov <egori@altlinux.org>
> 
> Make backspace work in superuser login prompt.
> 
> The problem was that bidi logical to visual ignored BN type,
> so you couldn't print control characters.
> 
> Use grub_printf() 3 times, because a line wrap will cause
> the cursor to get stuck at the end of the terminal line.
> 
> Resolves: #60114
> Signed-off-by: Egor Ignatov <egori@altlinux.org>
> ---
>  grub-core/normal/auth.c    |  4 +++-
>  grub-core/normal/charset.c |  1 +
>  grub-core/term/gfxterm.c   | 11 +++++++++--
>  3 files changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/normal/auth.c b/grub-core/normal/auth.c
> index 6be678c0d..ffbf6d890 100644
> --- a/grub-core/normal/auth.c
> +++ b/grub-core/normal/auth.c
> @@ -177,7 +177,9 @@ grub_username_get (char buf[], unsigned buf_size)
>  	  if (cur_len)
>  	    {
>  	      cur_len--;
> -	      grub_printf ("\b \b");
> +	      grub_printf ("\b");
> +	      grub_printf (" ");
> +	      grub_printf ("\b");
>  	    }
>  	  continue;
>  	}

Is this the part that the commit message refers to?  I must admit I
am not quite sure why this change makes a difference, but if it does,
perhaps it is important (and non obvious) enough that the code should
actually have a comment explaining it, or someone might come by and
clean it up again later.

-- 
Len Sorensen

