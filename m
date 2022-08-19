Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oPB9e-0006Td-9H
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2022 19:11:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55330)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPB9b-0006TQ-Aj
 for grub-devel@gnu.org; Fri, 19 Aug 2022 19:11:51 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54571)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oPB9Z-0004zs-Om
 for grub-devel@gnu.org; Fri, 19 Aug 2022 19:11:51 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:37624 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2154334AbiHSXHh (ORCPT <rfc822;grub-devel@gnu.org>);
 Sat, 20 Aug 2022 01:07:37 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Sat, 20 Aug 2022 01:07:35 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] grub-core/kern/corecmd: Quote variable values when
 displayed by the set command
Message-ID: <20220819230735.6ys2fdnaagvrwgsw@tomti.i.net-space.pl>
References: <20220819223824.421556-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220819223824.421556-1-development@efficientek.com>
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
X-List-Received-Date: Fri, 19 Aug 2022 23:11:51 -0000

On Fri, Aug 19, 2022 at 05:38:24PM -0500, Glenn Washburn wrote:
> Variable values may contain spaces at the end or newlines. However, when
> displayed without quotes this is not obvious and can lead to confusion as
> to the actual contents of variables. Also for some variables grub_env_get()
> returns a NULL pointer instead of a pointer to an empty string and
> previously would be printed as 'var=(null)'. Now such variables will be
> displayed as 'var=""'.

Better but...

> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/kern/corecmd.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/corecmd.c b/grub-core/kern/corecmd.c
> index fc54f43f2..10b595d6b 100644
> --- a/grub-core/kern/corecmd.c
> +++ b/grub-core/kern/corecmd.c
> @@ -40,7 +40,10 @@ grub_core_cmd_set (struct grub_command *cmd __attribute__ ((unused)),
>      {
>        struct grub_env_var *env;
>        FOR_SORTED_ENV (env)
> -	grub_printf ("%s=%s\n", env->name, grub_env_get (env->name));
> +	{
> +	  val = grub_env_get (env->name);
> +	  grub_printf ("%s=\"%s\"\n", env->name, val ? val : "");

Maybe I am overzealous but what will happen if value contains "$"
character, e.g. "$var", and somebody wants copy-pasta this value with
"" around?  I think '' instead of "" would be better here. IIRC '' works
in GRUB shell like it works in regular shell.

Additionally, what if the value contains '"' characters? Should we
escape them?

And a nit... I prefer s/val ?/(val != NULL) ?/.

Daniel

