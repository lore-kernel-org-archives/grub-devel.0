Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oIpOA-0001K7-D3
	for mharc-grub-devel@gnu.org; Tue, 02 Aug 2022 06:44:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:44246)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oIpO6-0001Ek-Ep
 for grub-devel@gnu.org; Tue, 02 Aug 2022 06:44:36 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:51402)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oIpO4-0006Ts-PX
 for grub-devel@gnu.org; Tue, 02 Aug 2022 06:44:34 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:49008 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2149174AbiHBKo0 (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 2 Aug 2022 12:44:26 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 2 Aug 2022 12:44:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Qiumiao Zhang <zhangqiumiao1@huawei.com>
Cc: fengtao40@huawei.com, rose.chen@huawei.com, zhaowei23@huawei.com,
 grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-mkfont: Fix resource leaks
Message-ID: <20220802104420.zeqmjkkng2ykmu72@tomti.i.net-space.pl>
References: <20220801083102.209-1-zhangqiumiao1@huawei.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220801083102.209-1-zhangqiumiao1@huawei.com>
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
X-List-Received-Date: Tue, 02 Aug 2022 10:44:36 -0000

Missing Signed-off-by: Qiumiao Zhang <zhangqiumiao1@huawei.com>

If you are OK I can add it on your behalf this time.

On Mon, Aug 01, 2022 at 04:31:02PM +0800, Qiumiao Zhang via Grub-devel wrote:
> ---
>  util/grub-mkfont.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/util/grub-mkfont.c b/util/grub-mkfont.c
> index f07566ade..0070edf19 100644
> --- a/util/grub-mkfont.c
> +++ b/util/grub-mkfont.c
> @@ -699,6 +699,7 @@ add_font (struct grub_font_info *font_info, FT_Face face, int nocut)
>  	      }
>  	    }
>  	}
> +      free(gsub);
>      }
>
>    if (font_info->num_range)
> @@ -1322,11 +1323,15 @@ main (int argc, char *argv[])
>    if (font_verbosity > 1)
>      print_glyphs (&arguments.font_info);
>
> +  free(arguments.font_info.glyphs_sorted);
> +
>    {
>      size_t i;
>      for (i = 0; i < arguments.nfiles; i++)
>        free (arguments.files[i]);
>    }
>
> +  free(arguments.files);
> +
>    return 0;
>  }

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Thank you for fixing these issues.

Daniel

