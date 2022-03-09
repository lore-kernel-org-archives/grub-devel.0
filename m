Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nRytB-0000Jf-U9
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2022 11:10:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:33486)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nRyt6-0000Hj-NF
 for grub-devel@gnu.org; Wed, 09 Mar 2022 11:10:08 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:49929)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nRyt5-0000Mh-6D
 for grub-devel@gnu.org; Wed, 09 Mar 2022 11:10:08 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50984 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1697038AbiCIQKD (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 9 Mar 2022 17:10:03 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 9 Mar 2022 17:10:01 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] po: Un-transliterate the %zu format code
Message-ID: <20220309161001.rnewvl6z4dvv4bbc@tomti.i.net-space.pl>
References: <20220307181536.3671774-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20220307181536.3671774-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 09 Mar 2022 16:10:09 -0000

On Mon, Mar 07, 2022 at 12:15:36PM -0600, Glenn Washburn wrote:
> Commit 45bffae13 uses the %zu format specifier which has not been used in

If you mention a commit please use the following format:
  commit 45bffae13 (util/resolve: Bail with error if moddep.lst file line is too long)

> any translated strings yet. So the sed scripts used for tranliterating
> certain languages need to be updated otherwise creation of the message
> indexes will fail on an unknown format code. This is essentially the same
> issue fixed for the %m format code in commit 2e246b6f.

Ditto.

> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  po/arabic.sed   | 3 ++-
>  po/cyrillic.sed | 3 ++-
>  po/greek.sed    | 3 ++-
>  po/hebrew.sed   | 3 ++-
>  4 files changed, 8 insertions(+), 4 deletions(-)
>
> diff --git a/po/arabic.sed b/po/arabic.sed
> index 21dc8b6db2..3fbee72480 100644
> --- a/po/arabic.sed
> +++ b/po/arabic.sed
> @@ -74,9 +74,10 @@ s,%\([0-9]*\)للد,%\1lld,g
>
>  s,%\([0-9\.\*]*\)س,%\1s,g
>  s,%\([0-9\.\*]*\)م,%\1m,g
> -s,%\([0-9]*\)لو,%\1lu,g
>  s,%\([0-9]*\)و,%\1u,g
> +s,%\([0-9]*\)لو,%\1lu,g

I am OK with this move but please mention it in the commit message.

>  s,%\([0-9]*\)للو,%\1llu,g
> +s,%\([0-9]*\)زو,%\1zu,g
>  s,%\([0-9]*\)كس,%\1x,g
>  s,%\([0-9]*\)لكس,%\1lx,g
>  s,%\([0-9]*\)للكس,%\1llx,g
> diff --git a/po/cyrillic.sed b/po/cyrillic.sed
> index 2e3e6655d6..472f095295 100644
> --- a/po/cyrillic.sed
> +++ b/po/cyrillic.sed
> @@ -97,9 +97,10 @@ s,%\([0-9]*\)ллд,%\1lld,g
>
>  s,%\([0-9\.\*]*\)с,%\1s,g
>  s,%\([0-9\.\*]*\)м,%\1m,g
> -s,%\([0-9]*\)лу,%\1lu,g
>  s,%\([0-9]*\)у,%\1u,g
> +s,%\([0-9]*\)лу,%\1lu,g

Ditto and below...

Daniel

