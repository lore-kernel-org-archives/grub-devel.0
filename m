Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ncUJC-00088d-Lm
	for mharc-grub-devel@gnu.org; Thu, 07 Apr 2022 11:44:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55420)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ncUJC-00088U-1m
 for grub-devel@gnu.org; Thu, 07 Apr 2022 11:44:30 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:55488)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1ncUJA-00071p-4u
 for grub-devel@gnu.org; Thu, 07 Apr 2022 11:44:29 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:42034 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2134255AbiDGPoW (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Apr 2022 17:44:22 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Apr 2022 17:44:18 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org
Subject: Re: [PATCH v2] util/grub.d/linux: Improve initramfs detection
Message-ID: <20220407154418.phb77brvyzmhbyfi@tomti.i.net-space.pl>
References: <YkEua2/FDIMb+T6b@dj3ntoo>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <YkEua2/FDIMb+T6b@dj3ntoo>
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
X-List-Received-Date: Thu, 07 Apr 2022 15:44:30 -0000

On Sun, Mar 27, 2022 at 10:41:31PM -0500, Oskari Pirhonen wrote:
> Add detection for initramfs of the form *.img.old. For example, Gentoo's
> sys-kernel/genkernel installs it as initramfs-*.img and moves any
> existing one to initramfs-*.img.old.

You are mentioning initramfs* files but the patch adds also initrd*
files. Could you explain that in the commit message?

> Signed-off-by: Oskari Pirhonen <xxc3ncoredxx@gmail.com>

You are breaking indention in the patch.

> ---
> v1 -> v2:
> - don't reorder the checks
> - include 20_linux_xen.in
>
>  util/grub.d/10_linux.in     | 17 +++++++++--------
>  util/grub.d/20_linux_xen.in | 29 +++++++++++++++--------------
>  2 files changed, 24 insertions(+), 22 deletions(-)
>
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index ca068038e..cb049e943 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -215,14 +215,15 @@ while [ "x$list" != "x" ] ; do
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
> +  for i in "initrd.img-${version}" "initrd-${version}.img" \
> +        "initrd-${alt_version}.img.old" "initrd-${version}.gz" \
> +        "initrd-${alt_version}.gz.old" "initrd-${version}" \
> +        "initramfs-${version}.img" "initramfs-${alt_version}.img.old" \
> +        "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> +        "initrd-${alt_version}" "initramfs-${alt_version}.img" \
> +        "initramfs-genkernel-${version}" "initramfs-genkernel-${alt_version}" \
> +        "initramfs-genkernel-${GENKERNEL_ARCH}-${version}" \

Here...

> +        "initramfs-genkernel-${GENKERNEL_ARCH}-${alt_version}"; do

Ditto...

>      if test -e "${dirname}/${i}" ; then
>        initrd_real="${i}"
>        break
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index f45559ff8..5a1b7b7d4 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -283,20 +283,21 @@ while [ "x${xen_list}" != "x" ] ; do
>  	alt_version=`echo $version | sed -e "s,\.old$,,g"`
>  	linux_root_device_thisversion="${LINUX_ROOT_DEVICE}"
>
> -	initrd_real=
> -	for i in "initrd.img-${version}" "initrd-${version}.img" "initrd-${version}.gz" \
> -	   "initrd-${version}" "initramfs-${version}.img" \
> -	   "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> -	   "initrd-${alt_version}" "initramfs-${alt_version}.img" \
> -	   "initramfs-genkernel-${version}" \
> -	   "initramfs-genkernel-${alt_version}" \
> -	   "initramfs-genkernel-${GENKERNEL_ARCH}-${version}" \
> -	   "initramfs-genkernel-${GENKERNEL_ARCH}-${alt_version}" ; do
> -	    if test -e "${dirname}/${i}" ; then
> -		initrd_real="$i"
> -		break
> -	    fi
> -	done
> +    initrd_real=

And here...

> +    for i in "initrd.img-${version}" "initrd-${version}.img" \
> +        "initrd-${alt_version}.img.old" "initrd-${version}.gz" \
> +        "initrd-${alt_version}.gz.old" "initrd-${version}" \
> +        "initramfs-${version}.img" "initramfs-${alt_version}.img.old" \
> +        "initrd.img-${alt_version}" "initrd-${alt_version}.img" \
> +        "initrd-${alt_version}" "initramfs-${alt_version}.img" \
> +        "initramfs-genkernel-${version}" "initramfs-genkernel-${alt_version}" \

I would leave these two file names in separate lines. Same above...

> +        "initramfs-genkernel-${GENKERNEL_ARCH}-${version}" \
> +        "initramfs-genkernel-${GENKERNEL_ARCH}-${alt_version}"; do
> +        if test -e "${dirname}/${i}" ; then
> +            initrd_real="${i}"
> +            break
> +        fi
> +    done

Again, broken indention... It is almost in every line of this patch.

Daniel

