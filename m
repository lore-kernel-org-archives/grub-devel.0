Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mzRq8-0006wW-Q0
	for mharc-grub-devel@gnu.org; Mon, 20 Dec 2021 18:13:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:47646)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mzRpw-0006vp-PC
 for grub-devel@gnu.org; Mon, 20 Dec 2021 18:13:03 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:55709)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1mzRpr-0000bX-JE
 for grub-devel@gnu.org; Mon, 20 Dec 2021 18:12:53 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:60178 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2114384AbhLTXMs (ORCPT <rfc822;grub-devel@gnu.org>);
 Tue, 21 Dec 2021 00:12:48 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Tue, 21 Dec 2021 00:12:46 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: ut000745 <wangyouwan@uniontech.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] add cpumodelname mod for in grub.cfg to get
 cpu_mode_name, load different versions of the kernel through the path
 composed of names. like this: linux
 /cpu_mode_name/vmlinuz-5.7.7-amd64-desktop
Message-ID: <20211220231246.r5lujdbs74ysufqz@tomti.i.net-space.pl>
References: <20211213020440.22618-1-wangyouwan@uniontech.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20211213020440.22618-1-wangyouwan@uniontech.com>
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
X-List-Received-Date: Mon, 20 Dec 2021 23:13:06 -0000

On Mon, Dec 13, 2021 at 10:04:40AM +0800, ut000745 wrote:
> Signed-off-by: ut000745 <wangyouwan@uniontech.com>
> ---
>  grub-core/Makefile.core.def            |  5 +++
>  grub-core/commands/i386/cpumodelname.c | 60 ++++++++++++++++++++++++++
>  2 files changed, 65 insertions(+)
>  create mode 100644 grub-core/commands/i386/cpumodelname.c
>
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index 8022e1c0a..063a59063 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -2527,3 +2527,8 @@ module = {
>    common = commands/i386/wrmsr.c;
>    enable = x86;
>  };
> +module = {
> +  name = cpu_model_name;
> +  common = commands/i386/cpumodelname.c;
> +  enable = x86;
> +};
> \ No newline at end of file
> diff --git a/grub-core/commands/i386/cpumodelname.c b/grub-core/commands/i386/cpumodelname.c
> new file mode 100644
> index 000000000..dc63be6d0
> --- /dev/null
> +++ b/grub-core/commands/i386/cpumodelname.c
> @@ -0,0 +1,60 @@
> +#include <grub/mm.h>
> +#include <grub/dl.h>
> +#include <grub/env.h>
> +#include <grub/command.h>
> +
> +GRUB_MOD_LICENSE ("GPLv3+");
> +
> +static void
> +grub_cpuid_model(unsigned int op, grub_uint32_t *a, grub_uint32_t *b, grub_uint32_t *c, grub_uint32_t *d)
> +{
> +    __asm__ __volatile__ (".byte 0x53\n\tcpuid\n\t"
> +    "movl %%ebx, %%esi\n\t.byte 0x5b"
> +    : "=a" (*a),
> +    "=S" (*b),
> +    "=c" (*c),
> +    "=d" (*d)
> +    : "a" (op));
> +}

You can find grub_cpuid() macro in the include/grub/i386/cpuid.h file.
Please use it.

> +static grub_err_t grub_get_model_name(struct grub_command *cmd __attribute__((unused)),
> +    int argc __attribute__((unused)),
> +    char *argv[] __attribute__((unused)))
> +{
> +    char *ret = NULL;
> +    grub_uint32_t x86_model_id[12];
> +
> +    char cpumodelname[6] = {0};
> +    const char *list[] = {"Intel","AMD","zhaoxin"};
> +    unsigned i;
> +
> +    grub_cpuid_model(0x80000002, &x86_model_id[0], &x86_model_id[1], &x86_model_id[2], &x86_model_id[3]);
> +    grub_cpuid_model(0x80000003, &x86_model_id[4], &x86_model_id[5], &x86_model_id[6], &x86_model_id[7]);
> +    grub_cpuid_model(0x80000004, &x86_model_id[8], &x86_model_id[9], &x86_model_id[10], &x86_model_id[11]);

Missing spaces before "(". Same below. You can use
grub-core/kern/efi/sb.c as a reference for GRUB coding
convention. Please take a look at [1] too.

> +    for (i = 0; i < sizeof(list)/sizeof(list[0]); i++)
> +    {
> +        ret = grub_strstr ((char *)x86_model_id, list[i]);
> +        if (ret != NULL)
> +        {
> +            grub_strncpy(cpumodelname, list[i], grub_strlen(list[i]) + 1);
> +            break;
> +        }
> +    }

In general I think this implementation is lacking at least some minimal
cpuid checks. Please take a look at the arch/x86/kernel/cpu/common.c
file in the Linux kernel. I think this is good reference point.

> +    grub_env_set ("cpu_model_name", cpumodelname);
> +    grub_env_export("cpu_model_name");
> +
> +    return 0;
> +}
> +
> +static grub_command_t cmd_cpu_model_name;
> +
> +GRUB_MOD_INIT(cpu_model_name) {
> +    cmd_cpu_model_name = grub_register_command("cpu_model_name", grub_get_model_name,
> +        0, "cpu model name");

We do not need a command for this. The variable should be defined unconditionally.

> +}
> +
> +GRUB_MOD_FINI(cpu_model_name) {
> +    grub_unregister_command(cmd_cpu_model_name);
> +}

This whole cpu_model_name init code should go into the GRUB kernel.
Please take a look how grub_tsc_init() is defined and used. I think
you should do something similar.

Daniel

[1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Coding-style

