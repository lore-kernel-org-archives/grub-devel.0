Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mQUoW-00035f-Eh
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2021 09:19:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50312)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mQUoS-00032a-0L
 for grub-devel@gnu.org; Wed, 15 Sep 2021 09:18:56 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:52427 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1mQUoP-0003yG-3R
 for grub-devel@gnu.org; Wed, 15 Sep 2021 09:18:55 -0400
Received: from [141.14.220.45] (g45.guest.molgen.mpg.de [141.14.220.45])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id C9EB261E64760;
 Wed, 15 Sep 2021 15:18:40 +0200 (CEST)
Subject: Re: [PATCH] templates: Add GRUB_CMDLINE_LINUX_RECOVERY
To: chris@z9.de
Cc: daniel.kiper@oracle.com, alexander.burmashev@oracle.com,
 phcoder@gmail.com, Kyle Rankin <kyle.rankin@puri.sm>, grub-devel@gnu.org
References: <20210914192506.64480-1-chris@z9.de>
From: Paul Menzel <pmenzel@molgen.mpg.de>
Message-ID: <5e6bda1b-8a86-8d9a-9e45-62314f3cdb68@molgen.mpg.de>
Date: Wed, 15 Sep 2021 15:18:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
MIME-Version: 1.0
In-Reply-To: <20210914192506.64480-1-chris@z9.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=141.14.17.11; envelope-from=pmenzel@molgen.mpg.de;
 helo=mx1.molgen.mpg.de
X-Spam_score_int: -58
X-Spam_score: -5.9
X-Spam_bar: -----
X-Spam_report: (-5.9 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-1.698,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 15 Sep 2021 13:18:56 -0000

[Cc: +Kyle]

Am 14.09.21 um 21:25 schrieb chris@z9.de:
> From: Chris Vogel <chris@z9.de>
> 
> When generating grub.cfg using grub-mkconfig and the scripts 10_linux and
> 20_linux_xen there is no way to add kernel command line parameters _only_ to
> the recovery entries generated.
> 
> This is needed to e.g. start a debug shell in installations using systemd
> using the kernel command line parameter "systemd.debug-shell" or to recover
> in a system with encrypted root in situations where the decryption of the
> root filesystem per crypttab in the intiramfs image is broken and the recovery
> entry should contain informations about how to decrypt the rootfs (cryptopts=).
> 
> This patch does not change the default behaviour of grub if
> GRUB_CMDLINE_LINUX_RECOVERY is not set.
> 
> If GRUB_CMDLINE_LINUX_RECOVERY is set and the generated recovery entry should
> include the kernel parameter 'single' the parameter must be explicitly included
> in GRUB_CMDLINE_LINUX_RECOVERY.
> 
> As far as I know all credits for the idea and the initial implementation go to
> Kyle Ranking of Purism.
> 
> Signed-off-by: Chris Vogel <chris@z9.de>
> ---
>   docs/grub.texi              | 8 ++++++++
>   util/grub-mkconfig.in       | 1 +
>   util/grub.d/10_linux.in     | 6 +++++-
>   util/grub.d/20_linux_xen.in | 6 +++++-
>   4 files changed, 19 insertions(+), 2 deletions(-)
> 
> diff --git a/docs/grub.texi b/docs/grub.texi
> index f8b4b3b21..8b5482ee1 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -1411,6 +1411,14 @@ entry for recovery mode.  This option lists command-line arguments to add
>   only to the default menu entry, after those listed in
>   @samp{GRUB_CMDLINE_LINUX}.
>   
> +@item GRUB_CMDLINE_LINUX_RECOVERY
> +Unless @samp{GRUB_DISABLE_RECOVERY} is set to @samp{true}, two menu
> +entries will be generated for each Linux kernel: one default entry and one
> +entry for recovery mode.
> +This option lists command-line arguments to add only to the recovery menu
> +entry, before those listed in @samp{GRUB_CMDLINE_LINUX}.
> +The default is @samp{single}.
> +
>   @item GRUB_CMDLINE_NETBSD
>   @itemx GRUB_CMDLINE_NETBSD_DEFAULT
>   As @samp{GRUB_CMDLINE_LINUX} and @samp{GRUB_CMDLINE_LINUX_DEFAULT}, but for
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index f8cbb8d7a..c3ea7612e 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -225,6 +225,7 @@ export GRUB_DEFAULT \
>     GRUB_DISTRIBUTOR \
>     GRUB_CMDLINE_LINUX \
>     GRUB_CMDLINE_LINUX_DEFAULT \
> +  GRUB_CMDLINE_LINUX_RECOVERY \
>     GRUB_CMDLINE_XEN \
>     GRUB_CMDLINE_XEN_DEFAULT \
>     GRUB_CMDLINE_LINUX_XEN_REPLACE \
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index e8b01c0d0..af51ae2f7 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -43,6 +43,10 @@ case ${GRUB_DEVICE} in
>     ;;
>   esac
>   
> +if [ "x${GRUB_CMDLINE_LINUX_RECOVERY}" = "x" ] ; then
> +  GRUB_CMDLINE_LINUX_RECOVERY='single'
> +fi
> +
>   # Default to disabling partition uuid support to maintian compatibility with
>   # older kernels.
>   GRUB_DISABLE_LINUX_PARTUUID=${GRUB_DISABLE_LINUX_PARTUUID-true}
> @@ -287,7 +291,7 @@ while [ "x$list" != "x" ] ; do
>                 "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"
>     if [ "x${GRUB_DISABLE_RECOVERY}" != "xtrue" ]; then
>       linux_entry "${OS}" "${version}" recovery \
> -                "single ${GRUB_CMDLINE_LINUX}"
> +                "${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}"
>     fi
>   
>     list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index 3b1f47049..992363c3e 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -43,6 +43,10 @@ case ${GRUB_DEVICE} in
>     ;;
>   esac
>   
> +if [ "x${GRUB_CMDLINE_LINUX_RECOVERY}" = "x" ] ; then
> +  GRUB_CMDLINE_LINUX_RECOVERY='single'
> +fi
> +
>   # Default to disabling partition uuid support to maintian compatibility with
>   # older kernels.
>   GRUB_DISABLE_LINUX_PARTUUID=${GRUB_DISABLE_LINUX_PARTUUID-true}
> @@ -343,7 +347,7 @@ while [ "x${xen_list}" != "x" ] ; do
>   	    "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}" "${GRUB_CMDLINE_XEN} ${GRUB_CMDLINE_XEN_DEFAULT}"
>   	if [ "x${GRUB_DISABLE_RECOVERY}" != "xtrue" ]; then
>   	    linux_entry "${OS}" "${version}" "${xen_version}" recovery \
> -		"single ${GRUB_CMDLINE_LINUX}" "${GRUB_CMDLINE_XEN}"
> +		"${GRUB_CMDLINE_LINUX_RECOVERY} ${GRUB_CMDLINE_LINUX}" "${GRUB_CMDLINE_XEN}"
>   	fi
>   
>   	list=`echo $list | tr ' ' '\n' | fgrep -vx "$linux" | tr '\n' ' '`
> 

