Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c2J9B-00028X-Od
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2016 10:37:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40278)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c2J99-00028C-Rr
	for grub-devel@gnu.org; Thu, 03 Nov 2016 10:37:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1c2J96-0006W2-5a
	for grub-devel@gnu.org; Thu, 03 Nov 2016 10:37:39 -0400
Received: from boksu.net-space.pl ([185.15.1.105]:32799)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1c2J95-0006V7-R8
	for grub-devel@gnu.org; Thu, 03 Nov 2016 10:37:36 -0400
Received: (from localhost user: 'dkiper' uid#4000 fake: STDIN
	(dkiper@boksu.net-space.pl)) by router-fw-old.local.net-space.pl
	id S1657022AbcKCOha (ORCPT <rfc822;grub-devel@gnu.org>);
	Thu, 3 Nov 2016 15:37:30 +0100
Date: Thu, 3 Nov 2016 15:37:30 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: grub-devel@gnu.org, fu.wei@linaro.org
Cc: arvidjaar@gmail.com, phcoder@gmail.com,
	xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, julien.grall@arm.com,
	sstabellini@kernel.org, linaro-uefi@lists.linaro.org
Subject: Re: [PATCH v6 1/4] i386,
	xen: Add xen_hypervisor and xen_module aliases for i386
Message-ID: <20161103143730.GB8022@router-fw-old.local.net-space.pl>
References: <1469524423-7082-1-git-send-email-fu.wei@linaro.org>
	<1469524423-7082-2-git-send-email-fu.wei@linaro.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1469524423-7082-2-git-send-email-fu.wei@linaro.org>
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
X-List-Received-Date: Thu, 03 Nov 2016 14:37:40 -0000

On Tue, Jul 26, 2016 at 05:13:40PM +0800, fu.wei@linaro.org wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> ---
>  grub-core/loader/i386/xen.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
> index c4d9689..15b0727 100644
> --- a/grub-core/loader/i386/xen.c
> +++ b/grub-core/loader/i386/xen.c
> @@ -689,6 +689,7 @@ fail:
>  }
>
>  static grub_command_t cmd_xen, cmd_initrd, cmd_module, cmd_multiboot;
> +static grub_command_t cmd_xen_hypervisor, cmd_xen_module;
>
>  GRUB_MOD_INIT (xen)
>  {
> @@ -696,10 +697,14 @@ GRUB_MOD_INIT (xen)
>  				   0, N_("Load Linux."));
>    cmd_multiboot = grub_register_command ("multiboot", grub_cmd_xen,
>  					 0, N_("Load Linux."));
> +  cmd_xen_hypervisor = grub_register_command ("xen_hypervisor", grub_cmd_xen,
> +					      0, N_("Load Linux."));
>    cmd_initrd = grub_register_command ("initrd", grub_cmd_initrd,
>  				      0, N_("Load initrd."));
>    cmd_module = grub_register_command ("module", grub_cmd_module,
>  				      0, N_("Load module."));
> +  cmd_xen_module = grub_register_command ("xen_module", grub_cmd_module,
> +				      0, N_("Load module."));
>    my_mod = mod;
>  }
>
> @@ -709,4 +714,6 @@ GRUB_MOD_FINI (xen)
>    grub_unregister_command (cmd_initrd);
>    grub_unregister_command (cmd_multiboot);
>    grub_unregister_command (cmd_module);
> +  grub_unregister_command (cmd_xen_module);
> +  grub_unregister_command (cmd_xen_hypervisor);

Hmmm... This whole patch does not make sense for me. Why are you
adding aliases for ARM Xen hypervisor et consortes load commands
(AIUI) in i386 PV guest loader?

Daniel

