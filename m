Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nc7Vs-0005c5-EM
	for mharc-grub-devel@gnu.org; Wed, 06 Apr 2022 11:24:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52244)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nc7Vq-0005bT-Aw
 for grub-devel@gnu.org; Wed, 06 Apr 2022 11:24:02 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:53534)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nc7Vj-0008JF-Og
 for grub-devel@gnu.org; Wed, 06 Apr 2022 11:24:01 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:39502 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2127819AbiDFPXs (ORCPT <rfc822;grub-devel@gnu.org>);
 Wed, 6 Apr 2022 17:23:48 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Wed, 6 Apr 2022 17:23:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Glenn Washburn <development@efficientek.com>
Cc: grub-devel@gnu.org, Robbie Harwood <rharwood@redhat.com>,
 Paul Menzel <pmenzel@molgen.mpg.de>
Subject: Re: [PATCH v2] configure: Fix default -O2 being added when CFLAGS
 not set
Message-ID: <20220406152328.lntacwwt3lffxhem@tomti.i.net-space.pl>
References: <20220328175622.590617-1-development@efficientek.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220328175622.590617-1-development@efficientek.com>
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
X-List-Received-Date: Wed, 06 Apr 2022 15:24:02 -0000

On Mon, Mar 28, 2022 at 12:56:22PM -0500, Glenn Washburn wrote:
> Autoconf will set a default CFLAGS of "-g -O2" if CFLAGS is not set. CFLAGS
> was defaulted to "" early in configure to prevent this. A recent commit
> ad9ccf660013c208077b1e983d6c824df25ed1cf ("configure: Fix various new
> autotools warnings") added AC_USE_SYSTEM_EXTENSIONS, which pulls in the
> autoconf CFLAGS check, before we default CFLAGS and thus setting the
> autoconf default for CFLAGS. Move the default setting of CFLAGS to before
> AC_USE_SYSTEM_EXTENSIONS so that autoconf will see CFLAGS as set and not
> give it a default.
>
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> Reviewed-by: Robbie Harwood <rharwood@redhat.com>
> Tested-by: Paul Menzel <pmenzel@molgen.mpg.de>
> ---
>  configure.ac | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/configure.ac b/configure.ac
> index 3ffbc7c57b..c1e50c9d75 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -36,12 +36,12 @@ dnl description of the relationships between them.
>
>  AC_INIT([GRUB],[2.11],[bug-grub@gnu.org])
>
> -AC_USE_SYSTEM_EXTENSIONS
> -AC_CONFIG_AUX_DIR([build-aux])
> -
>  # We don't want -g -O2 by default in CFLAGS
>  : ${CFLAGS=""}
>
> +AC_USE_SYSTEM_EXTENSIONS
> +AC_CONFIG_AUX_DIR([build-aux])

I am OK with this change but I think AC_CONFIG_AUX_DIR macro move also
requires at least one sentence explanation in the commit message.

Daniel

