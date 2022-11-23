Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oxs7p-0000Gz-B7
	for mharc-grub-devel@gnu.org; Wed, 23 Nov 2022 10:57:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oxs7o-0000Gr-EO
 for grub-devel@gnu.org; Wed, 23 Nov 2022 10:57:24 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oxs7m-0007zx-QH
 for grub-devel@gnu.org; Wed, 23 Nov 2022 10:57:24 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58390 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2168146AbiKWP5T (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Nov 2022 16:57:19 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Nov 2022 16:57:10 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: fengtao40@huawei.com
Cc: grub-devel@gnu.org, yanan@huawei.com, zhaowei23@huawei.com
Subject: Re: [PATCH 1/2] bash-completion:fix shellcheck error
Message-ID: <20221123155710.lfe6gh7bzejavpib@tomti.i.net-space.pl>
References: <20220919012014.499082-1-fengtao40@huawei.com>
 <20220919012014.499082-2-fengtao40@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220919012014.499082-2-fengtao40@huawei.com>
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
X-List-Received-Date: Wed, 23 Nov 2022 15:57:24 -0000

On Mon, Sep 19, 2022 at 09:20:13AM +0800, t.feng via Grub-devel wrote:
> SC2070 (error): -n doesn't work with unquoted arguments.
> Quote or use [[ ]].
> In grub-completion.bash.in line 130:
>              [ -n $tmp ] && {
>                   ^--^ SC2070 (error)
>
> ref:https://github.com/koalaman/shellcheck/wiki/SC2070

Missing SOB. Otherwise LGTM...

> ---
>  util/bash-completion.d/grub-completion.bash.in | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/util/bash-completion.d/grub-completion.bash.in b/util/bash-completion.d/grub-completion.bash.in
> index 44bf135b9..93d143480 100644
> --- a/util/bash-completion.d/grub-completion.bash.in
> +++ b/util/bash-completion.d/grub-completion.bash.in
> @@ -127,7 +127,7 @@ __grub_list_modules () {
>      local IFS=$'\n'
>      COMPREPLY=( $( compgen -f -X '!*/*.mod' -- "${grub_dir}/$cur" | {
>           while read -r tmp; do
> -             [ -n $tmp ] && {
> +             [ -n "$tmp" ] && {
>                   tmp=${tmp##*/}
>                   printf '%s\n' ${tmp%.mod}
>               }

Daniel

