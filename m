Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o4mBF-0002cD-BO
	for mharc-grub-devel@gnu.org; Fri, 24 Jun 2022 12:29:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53822)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o4mBC-0002ZC-I3
 for grub-devel@gnu.org; Fri, 24 Jun 2022 12:29:10 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:58378)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1o4mB7-0008Hs-V4
 for grub-devel@gnu.org; Fri, 24 Jun 2022 12:29:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:45416 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2145841AbiFXQ2w (ORCPT <rfc822;grub-devel@gnu.org>);
 Fri, 24 Jun 2022 18:28:52 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Fri, 24 Jun 2022 18:28:50 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Nicholas Vinson <nvinson234@gmail.com>
Cc: grub-devel@gnu.org, chris.coulson@canonical.com
Subject: Re: [PATCH] configure.ac: warn if stack-protector not allowed
Message-ID: <20220624162850.ahxddr3hld6khxgx@tomti.i.net-space.pl>
References: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d700463b3350785961f55a4b4314e0e02549427e.1655244900.git.nvinson234@gmail.com>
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
X-List-Received-Date: Fri, 24 Jun 2022 16:29:11 -0000

Adding Chris...

On Tue, Jun 14, 2022 at 06:19:00PM -0400, Nicholas Vinson wrote:
> Previous version of configure.ac would error out when
> --enable-stack-protector was given and a selected GRUB platform did not
> support the flag.  The new behavior is to warn that the flag is not
> supported and force disable it for that platform.

Could you explain why do we need this change? I think it is safer to
fail in this case than warn.

> Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
> ---
>  configure.ac | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/configure.ac b/configure.ac
> index 57fb70945..9bdc102b2 100644
> --- a/configure.ac
> +++ b/configure.ac
> @@ -1349,7 +1349,8 @@ if test "x$enable_stack_protector" = xno; then
>      TARGET_CFLAGS="$TARGET_CFLAGS -fno-stack-protector"
>    fi
>  elif test "x$platform" != xefi; then
> -  AC_MSG_ERROR([--enable-stack-protector is only supported on EFI platforms])
> +  AC_MSG_WARN([--enable-stack-protector is only supported on EFI platforms])
> +  enable_stack_protector=no
>  elif test "x$ssp_global_possible" != xyes; then
>    AC_MSG_ERROR([--enable-stack-protector is not supported (compiler doesn't support -mstack-protector-guard=global)])
>  else
> --
> 2.35.1

Daniel

