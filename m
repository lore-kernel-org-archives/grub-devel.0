Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o9RO9-00006R-DY
	for mharc-grub-devel@gnu.org; Thu, 07 Jul 2022 09:17:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:49118)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o9RO5-0008WG-GM
 for grub-devel@gnu.org; Thu, 07 Jul 2022 09:17:47 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:36169)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o9RNz-0007mk-V4
 for grub-devel@gnu.org; Thu, 07 Jul 2022 09:17:45 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:43556 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2094088AbiGGNRX (ORCPT <rfc822;grub-devel@gnu.org>);
 Thu, 7 Jul 2022 15:17:23 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Thu, 7 Jul 2022 15:17:20 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2] configure.ac: warn if stack-protector not allowed
Message-ID: <20220707131720.lxzuc2mauhw25vzd@tomti.i.net-space.pl>
References: <20220706072558.5781-1-nvinson234@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20220706072558.5781-1-nvinson234@gmail.com>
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
X-List-Received-Date: Thu, 07 Jul 2022 13:17:48 -0000

On Wed, Jul 06, 2022 at 03:25:58AM -0400, Nicholas Vinson wrote:
> Introduce ERROR_PLATFORM_NOT_SUPPORT_SSP environment variable to treat
> the '--enable-stack-protector is only supported on EFI platforms'
> message as a warning instead of an error. If
> ERROR_PLATFORM_NOT_SUPPORT_SSP is set to 'no' (case-insensitive), then
> the message will be printed as a warning.  Otherwise, it prints as an
> error. The default behavior is to print the message as an error.
>
> For any wrapper build script that has some variation of:
>
>     for p in SELECTED_GRUB_PLATFORMS; do    \
>         configure --enable-stack-protector  \
>             --with-platform${P} ... || die; \
>     done
>     make
>
> GRUB will fail to build if SELECTED_GRUB_PLATFORMS contains a platform
> that does not support SSP.
>
> Such wrapper scripts need to work-around this issue by modifying the
> above for-loop, so it conditionally passes '--enable-stack-protector' to
> configure for the proper GRUB platform(s).
>
> However, if the above example is modified to have to conditionally pass
> in --enable-stack-protector, its behavior is effectively the same as the
> proposed change. Additionally, The list of SSP supported platforms is
> now in 2 places. One in the configure script and one in the build
> wrapper script. If the second list is not properly maintained it could
> mistakenly disable SSP for a platform that later gained support for it.
>
> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

But one nit below...

> ---
>  configure.ac | 12 +++++++++++-
>  1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/configure.ac b/configure.ac
> index 57fb70945..a08f3285e 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -36,6 +36,10 @@ dnl description of the relationships between them.
>
>  AC_INIT([GRUB],[2.11],[bug-grub@gnu.org])
>
> +AS_CASE(["$ERROR_PLATFORM_NOT_SUPPORT_SSP"],
> +  [n | no | nO | N | No | NO], [ERROR_PLATFORM_NOT_SUPPORT_SSP=no],
> +  [ERROR_PLATFORM_NOT_SUPPORT_SSP=yes])
> +
>  # We don't want -g -O2 by default in CFLAGS
>  : ${CFLAGS=""}
>
> @@ -1342,6 +1346,7 @@ AC_ARG_ENABLE([stack-protector],
>  			     [enable the stack protector]),
>  	      [],
>  	      [enable_stack_protector=no])
> +

I think this change can be dropped...

>  if test "x$enable_stack_protector" = xno; then
>    if test "x$ssp_possible" = xyes; then
>      # Need that, because some distributions ship compilers that include
> @@ -1349,7 +1354,12 @@ if test "x$enable_stack_protector" = xno; then
>      TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
>    fi
>  elif test "x$platform" != xefi; then
> -  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
> +  if test "$ERROR_PLATFORM_NOT_SUPPORT_SSP" = "yes"; then
> +    AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
> +  else
> +    AC_MSG_WARN([--enable-stack-protector is only supported on EFI platforms])
> +  fi
> +  enable_stack_protector=no
>  elif test "x$ssp_global_possible" != xyes; then
>    AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
>  else

Daniel

