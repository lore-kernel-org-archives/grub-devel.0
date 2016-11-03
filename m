Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c2JoI-0003dK-CT
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2016 11:20:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49872)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c2JoC-0003Z7-SR
	for grub-devel@gnu.org; Thu, 03 Nov 2016 11:20:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c2Jo8-0006JB-7u
	for grub-devel@gnu.org; Thu, 03 Nov 2016 11:20:04 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:32960)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c2Jo7-0006IS-Tq
	for grub-devel@gnu.org; Thu, 03 Nov 2016 11:20:00 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1657010AbcKCPTz (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 3 Nov 2016 16:19:55 +0100
Date: Thu, 3 Nov 2016 16:19:55 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, fu.wei@linaro.org
Cc: arvidjaar@gmail.com, phcoder@gmail.com,
	xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, julien.grall@arm.com,
	sstabellini@kernel.org, linaro-uefi@lists.linaro.org
Subject: Re: [PATCH v6 3/4] * util/grub.d/20_linux_xen.in: Add xen_boot
	command support
Message-ID: <20161103151955.GD8022@router-fw-old.local.net-space.pl>
References: <1469524423-7082-1-git-send-email-fu.wei@linaro.org>
	<1469524423-7082-4-git-send-email-fu.wei@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1469524423-7082-4-git-send-email-fu.wei@linaro.org>
User-Agent: Mutt/1.3.28i
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 185.15.1.105
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 03 Nov 2016 15:20:09 -0000

On Tue, Jul 26, 2016 at 05:13:42PM +0800, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> This patch adds the support of xen_boot command:
>     xen_hypervisor
>     xen_module
>
> Also add a new "feature_xen_boot" to indicate this grub support
> xen_boot command.
>
> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> ---
>  grub-core/normal/main.c     |  2 +-
>  util/grub.d/20_linux_xen.in | 13 ++++++++++---
>  2 files changed, 11 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index 78a70a8..3402a05 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -488,7 +488,7 @@ static const char *features[] = {
>    "feature_chainloader_bpb", "feature_ntldr", "feature_platform_search_hint",
>    "feature_default_font_path", "feature_all_video_module",
>    "feature_menuentry_id", "feature_menuentry_options", "feature_200_final",
> -  "feature_nativedisk_cmd", "feature_timeout_style"
> +  "feature_nativedisk_cmd", "feature_timeout_style", "feature_xen_boot"

I do not like it. This is not generic feature but ARM specific one.
Hence, we should not announce it as generic stuff. Then...

>  };
>
>  GRUB_MOD_INIT(normal)
> diff --git a/util/grub.d/20_linux_xen.in b/util/grub.d/20_linux_xen.in
> index c48af94..231e640 100644
> --- a/util/grub.d/20_linux_xen.in
> +++ b/util/grub.d/20_linux_xen.in
> @@ -122,16 +122,23 @@ linux_entry ()
>          else
>              xen_rm_opts="no-real-mode edd=off"
>          fi
> -	multiboot	${rel_xen_dirname}/${xen_basename} placeholder ${xen_args} \${xen_rm_opts}
> +        if [ "x\$feature_xen_boot" != xy ]; then

...we should consult $grub_platform and/or $grub_cpu here.

Daniel

