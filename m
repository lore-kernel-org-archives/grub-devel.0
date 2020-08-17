Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k7g0O-0002ZI-Ip
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2020 10:20:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:36230)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1k7g0N-0002ZB-DE
 for grub-devel@gnu.org; Mon, 17 Aug 2020 10:20:55 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:37316)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1k7g0L-00040J-Va
 for grub-devel@gnu.org; Mon, 17 Aug 2020 10:20:55 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:46086 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1962675AbgHQOUt (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 17 Aug 2020 16:20:49 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 17 Aug 2020 16:20:46 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Ave Milia via Grub-devel <grub-devel@gnu.org>
Cc: Ave Milia <avemilia@protonmail.com>
Subject: Re: [PATCH] Fix typo
Message-ID: <20200817142046.ljf3oxoqfc7kstqb@tomti.i.net-space.pl>
References: <Gh9YCBRBHY6Lqb-pk_Ktnni2dclrLRqoAYqGtjwXi93F0E8vd380CBZHu0C81DN59WYn4kChKtXleG3uzMa90qXCtR1RIreA88qjmmhWN0k=@protonmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <Gh9YCBRBHY6Lqb-pk_Ktnni2dclrLRqoAYqGtjwXi93F0E8vd380CBZHu0C81DN59WYn4kChKtXleG3uzMa90qXCtR1RIreA88qjmmhWN0k=@protonmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/17 10:20:50
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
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
X-List-Received-Date: Mon, 17 Aug 2020 14:20:55 -0000

On Mon, Aug 03, 2020 at 09:22:49PM +0000, Ave Milia via Grub-devel wrote:
> ---
>  grub-core/video/bochs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/video/bochs.c b/grub-core/video/bochs.c
> index 3bcfa53a9..7a249eb21 100644
> --- a/grub-core/video/bochs.c
> +++ b/grub-core/video/bochs.c
> @@ -274,7 +274,7 @@ grub_video_bochs_setup (unsigned int width, unsigned int height,
>  		       " supported by bochs video");
>
>    if (depth == 4)
> -    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "4-bpp isn't cupported");
> +    return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET, "4-bpp isn't supported");
>
>    bytes_per_pixel = (depth + 7) / 8;
>    if (depth == 4)

May I add "Signed-off-by: Ave Milia <avemilia@protonmail.com>" to this patch?

If yes then: Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

