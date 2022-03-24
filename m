Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nXQzq-0008JW-QQ
	for mharc-grub-devel@gnu.org; Thu, 24 Mar 2022 13:11:38 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43774)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nXQzp-0008Hl-0u
 for grub-devel@gnu.org; Thu, 24 Mar 2022 13:11:37 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:39327)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1nXQzn-0006pA-G4
 for grub-devel@gnu.org; Thu, 24 Mar 2022 13:11:36 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:44008 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2133873AbiCXRLb (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 24 Mar 2022 18:11:31 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 24 Mar 2022 18:11:25 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub.d/10_linux: Improve initramfs detection
Message-ID: <20220324171125.eisebh3aarqjhlph@tomti.i.net-space.pl>
References: <YjK3X5RtRbPEjdyZ@dj3ntoo>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YjK3X5RtRbPEjdyZ@dj3ntoo>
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
X-List-Received-Date: Thu, 24 Mar 2022 17:11:37 -0000

On Wed, Mar 16, 2022 at 11:21:51PM -0500, Oskari Pirhonen wrote:
> Prefer using a *.old initramfs for *.old kernels if it exists. Otherwise
> look for an initramfs without the suffix.
>
> Also add detection for initramfs of the form *.img.old. For example,
> Gentoo's sys-kernel/genkernel installs it as initramfs-*.img and moves
> any existing one to initramfs-*.img.old.
>
> Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>
> ---
>  util/grub.d/10_linux.in | 41 ++++++++++++++++++++++++++++-------------

You should update the util/grub.d/20_linux_xen.in too.

>  1 file changed, 28 insertions(+), 13 deletions(-)
>
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index ca068038e..4a666c317 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -215,19 +215,34 @@ while [ "x$list" != "x" ] ; do
>    done
>
>    initrd_real=
> -  for i in "initrd.img-${version}" "initrd-${version}.img" "initrd-${version}.gz" \
> -	   "initrd-${version}" "initramfs-${version}.img" \
> -	   "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> -	   "initrd-${alt_version}" "initramfs-${alt_version}.img" \
> -	   "initramfs-genkernel-${version}" \
> -	   "initramfs-genkernel-${alt_version}" \
> -	   "initramfs-genkernel-${GENKERNEL_ARCH}-${version}" \
> -	   "initramfs-genkernel-${GENKERNEL_ARCH}-${alt_version}"; do
> -    if test -e "${dirname}/${i}" ; then
> -      initrd_real="${i}"
> -      break
> -    fi
> -  done
> +  # Prefer to match *.old kernel with *.old initramfs if it exists
> +  if [ "${alt_version}" != "${version}" ]; then
> +    for i in "initrd.img-${version}" "initrd-${version}.img" \
> +          "initrd-${alt_version}.img.old" "initrd-${version}.gz" \
> +          "initrd-${alt_version}.gz.old" "initrd-${version}" \

Why do you change order of images in comparison to the original above?
I think it should be more or less *${version} *${alt_version}.img.old
*${alt_version}.gz.old *${alt_version} and so on...

> +          "initramfs-${version}.img" "initramfs-${alt_version}.img.old" \
> +          "initramfs-genkernel-${version}" \
> +          "initramfs-genkernel-${GENKERNEL_ARCH}-${version}"; do
> +      if test -e "${dirname}/${i}" ; then
> +        initrd_real="${i}"
> +        break
> +      fi
> +    done
> +  fi
> +
> +  # alt_version == version or *.old initramfs not found
> +  # use alt_version to handle both cases at once
> +  if [ -z "${initrd_real}" ]; then
> +    for i in "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> +          "initrd-${alt_version}.gz" "initrd-${alt_version}" \
> +          "initramfs-${alt_version}.img" "initramfs-genkernel-${alt_version}" \
> +          "initramfs-genkernel-${GENKERNEL_ARCH}-${alt_version}"; do
> +      if test -e "${dirname}/${i}" ; then
> +        initrd_real="${i}"
> +        break
> +      fi
> +    done
> +  fi

Daniel

