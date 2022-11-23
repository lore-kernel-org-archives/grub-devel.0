Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oxr5w-0001TR-DT
	for mharc-grub-devel@gnu.org; Wed, 23 Nov 2022 09:51:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oxr5v-0001TJ-46
 for grub-devel@gnu.org; Wed, 23 Nov 2022 09:51:23 -0500
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1oxr5t-0004Qn-PB
 for grub-devel@gnu.org; Wed, 23 Nov 2022 09:51:22 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:58318 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2151632AbiKWOvR (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 23 Nov 2022 15:51:17 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 23 Nov 2022 15:51:13 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Raymund Will <rw@suse.com>, grub-devel@gnu.org
Subject: Re: [PATCH] docs: Consistently spell *boot loader* with space in
 paragraph
Message-ID: <20221123145113.72xrdqniv46hn35j@tomti.i.net-space.pl>
References: <20221120102000.9870-1-pmenzel@molgen.mpg.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221120102000.9870-1-pmenzel@molgen.mpg.de>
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
X-List-Received-Date: Wed, 23 Nov 2022 14:51:23 -0000

On Sun, Nov 20, 2022 at 11:20:01AM +0100, Paul Menzel wrote:
> Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>  docs/grub.texi | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 50c811a88..1c94cf192 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -925,7 +925,7 @@ magic.
>
>  GRUB has three distinct boot methods: loading an operating system
>  directly, using kexec from userspace, and chainloading another
> -bootloader. Generally speaking, the first two are more desirable
> +boot loader. Generally speaking, the first two are more desirable

I am OK with this change but it would be nice if you do the same in
other places in this file if needed and in docs/grub-dev.texi file too.

Daniel

