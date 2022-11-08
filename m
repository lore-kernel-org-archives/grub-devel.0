Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1osPu2-0003qf-B5
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2022 09:48:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osPu0-0003qN-7J
 for grub-devel@gnu.org; Tue, 08 Nov 2022 09:48:36 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1osPty-00077B-J2
 for grub-devel@gnu.org; Tue, 08 Nov 2022 09:48:35 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:53436 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2165435AbiKHOs0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 8 Nov 2022 15:48:26 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 8 Nov 2022 15:48:19 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Robbie Harwood <rharwood@redhat.com>
Cc: grub-devel@gnu.org, javierm@redhat.com, phcoder@gmail.com, mchang@suse.com
Subject: Re: [PATCH v3 1/1] Add paging instructions to normal and help prompts
Message-ID: <20221108144819.cxkhlnkl2ls7vfnl@tomti.i.net-space.pl>
References: <20221104170537.506302-1-rharwood@redhat.com>
 <20221104170537.506302-2-rharwood@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221104170537.506302-2-rharwood@redhat.com>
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
X-List-Received-Date: Tue, 08 Nov 2022 14:48:36 -0000

On Fri, Nov 04, 2022 at 01:05:37PM -0400, Robbie Harwood wrote:
> This is not an ideal solution, as interactive users must always ru na
> command in order to get the behavior they want, but it avoids
> problematic interactions between prompting and sourcing files.
>
> Signed-off-by: Robbie Harwood <rharwood@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but...

> ---
>  grub-core/commands/help.c | 2 ++
>  grub-core/normal/main.c   | 3 ++-
>  2 files changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/commands/help.c b/grub-core/commands/help.c
> index ac3907f9df..2c70c7b417 100644
> --- a/grub-core/commands/help.c
> +++ b/grub-core/commands/help.c
> @@ -135,6 +135,8 @@ grub_cmd_help (grub_extcmd_context_t ctxt __attribute__ ((unused)), int argc,
>  	}
>      }
>
> +  grub_printf ("\n\nTo enable less(1)-like paging, `set pager=1`.\n");

Are you OK with s/`/\"/g? If yes I can do it for you before committing
this patch?

> +
>    return 0;
>  }
>
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index cb0e8e7fd2..2cb48a94f5 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -380,7 +380,8 @@ grub_normal_reader_init (int nested)
>
>    msg_formatted = grub_xasprintf (_("Minimal BASH-like line editing is supported. For "
>  				    "the first word, TAB lists possible command completions. Anywhere "
> -				    "else TAB lists possible device or file completions. %s"),
> +				    "else TAB lists possible device or file completions.  To enable "
> +                                    "less(1)-like paging, `set pager=1`.  %s"),

Do we need extra spaces here? I would be consistent with the rest of the
message and use one space everywhere? Again, I can make these changes
for you if you are OK with them.

Daniel

