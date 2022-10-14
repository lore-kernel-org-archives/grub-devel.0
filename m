Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ojHfP-0001M2-F9
	for mharc-grub-devel@gnu.org; Fri, 14 Oct 2022 06:11:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48796)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ojHfG-0001L0-VT
 for grub-devel@gnu.org; Fri, 14 Oct 2022 06:11:39 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:33683)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ojHfF-0005ZN-A2
 for grub-devel@gnu.org; Fri, 14 Oct 2022 06:11:38 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:51652 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2152287AbiJNKLb (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 14 Oct 2022 12:11:31 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 14 Oct 2022 12:11:28 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Denton Liu <liu.denton@gmail.com>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>,
 Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Subject: Re: [PATCH v3] templates: introduce GRUB_TOP_LEVEL_* vars
Message-ID: <20221014101128.ixy6oq43esetmpdv@tomti.i.net-space.pl>
References: <20220930111111.67328-1-liu.denton@gmail.com>
 <20221005092238.213506-1-liu.denton@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20221005092238.213506-1-liu.denton@gmail.com>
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
X-List-Received-Date: Fri, 14 Oct 2022 10:11:41 -0000

On Wed, Oct 05, 2022 at 02:22:38AM -0700, Denton Liu wrote:
> A user may wish to use an image that is not sorted as the "latest"
> version as the top-level entry. For example, in Arch Linux, if a user
> has the LTS and regular kernels installed, `/boot/vmlinuz-linux-lts`
> gets sorted as the "latest" compared to `/boot/vmlinuz-linux`. However,
> a user may wish to use the regular kernel as the default with the LTS
> only existing as a backup.
>
> Introduce the GRUB_TOP_LEVEL, GRUB_TOP_LEVEL_XEN and
> GRUB_TOP_LEVEL_OS_PROBER variables to allow users to specify the
> top-level entry.
>
> Create grub_move_to_front() as a helper function which moves entries to
> the front of a list. This function does the heavy lifting of moving
> the menu entry to the front in each script.
>
> In 10_netbsd, since there isn't an explicit list variable, extract the
> items that are being iterated through into a list so that we can
> optionally apply grub_move_to_front() to the list before the loop.
>
> Signed-off-by: Denton Liu <liu.denton@gmail.com>

I skimmed through the patch and it looks more or less good to me. Just
one nit below...

Please repost the patch by starting new thread instead of replying to
old one and add to CC following addresses: mathieu.desnoyers@efficios.com,
rharwood@redhat.com, samuel.thibault@ens-lyon.org, debian-bsd@lists.debian.org,
xen-devel@lists.xenproject.org.

[...]

> diff --git a/util/grub-mkconfig_lib.in b/util/grub-mkconfig_lib.in
> index 634bc8a50..f4ae41f86 100644
> --- a/util/grub-mkconfig_lib.in
> +++ b/util/grub-mkconfig_lib.in
> @@ -218,6 +218,30 @@ version_sort ()
>     esac
>  }
>
> +# Given an item as the first argument and a list as the subsequent arguments,
> +# returns the list with the first argument moved to the front if it exists in
> +# the list.
> +grub_move_to_front ()
> +{
> +  item="$1"
> +  shift
> +
> +  item_found=false
> +  for i in "$@"; do
> +    if [ "x$i" = "x$item" ]; then
> +      item_found=true
> +    fi
> +  done
> +
> +  if [ "x$item_found" = xtrue ]; then
> +    echo "$item"
> +  fi
> +  for i in "$@"; do
> +    if [ "x$i" = "x$item" ]; then continue; fi

I prefer

if [ "x$i" = "x$item" ]; then
  continue;
fi

Daniel

