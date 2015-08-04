Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZMXgU-0001Zj-Sf
	for mharc-grub-devel@gnu.org; Tue, 04 Aug 2015 04:34:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46394)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZMXgL-0001I8-Mw
	for grub-devel@gnu.org; Tue, 04 Aug 2015 04:34:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZMXgG-0005kk-CG
	for grub-devel@gnu.org; Tue, 04 Aug 2015 04:34:45 -0400
Received: from mail-oi0-f45.google.com ([209.85.218.45]:33842)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1ZMXgG-0005kO-8G
	for grub-devel@gnu.org; Tue, 04 Aug 2015 04:34:40 -0400
Received: by oigu133 with SMTP id u133so1459897oig.1
	for <grub-devel@gnu.org>; Tue, 04 Aug 2015 01:34:39 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=lsOGQoZ1b2JO2cGtAZerXWEiClGKZn7yrjcF8eZAfwk=;
	b=Tt8CG/d8EO7A/s7A8kMRDSPJ1D8aUtivnOhcINPffysjtVq+dIu/M9JKUN/8lejEfY
	hBu3quLTfSXdWs4OgEiaw440Hs6ruBxOHimDEeADri5Ingp+BmSIKvh0AFrlQf5Ie30c
	GeU5Svyya+1cR41agufxU3hejVeoGUNdQnmEOrnNG6wb7cKZKXcwX/P9erReYv2lRlkC
	H3frLDiziN67idcgT8fOzsT518x6VZDdzXwZGwtq1ifeEpxQTnA/wwf4aB4vRvXoRtPh
	u7uuV7nc4ZGSwdPyf0e0s7Gn0Z0UFQSa2jfwiuopUUZiIP06esEUI0ozSu5UgmEzUoCj
	W+Uw==
X-Gm-Message-State: ALoCoQkfw+Gs6eqaNQFNvpsSpcyTjyIxy1LOGJkbJY/zsMTCl5fAi4PxA092hW2mHCU2PmMi50T8
MIME-Version: 1.0
X-Received: by 10.202.48.22 with SMTP id w22mr2004848oiw.95.1438677279253;
	Tue, 04 Aug 2015 01:34:39 -0700 (PDT)
Received: by 10.202.3.198 with HTTP; Tue, 4 Aug 2015 01:34:39 -0700 (PDT)
In-Reply-To: <1437628583-23667-1-git-send-email-fu.wei@linaro.org>
References: <=fu.wei@linaro.org>
	<1437628583-23667-1-git-send-email-fu.wei@linaro.org>
Date: Tue, 4 Aug 2015 16:34:39 +0800
Message-ID: <CADyBb7uXHPTHob=UTCbZ=zxKDZxycg3YM+PFu2nnn4D=Mo5a=w@mail.gmail.com>
Subject: Re: [PATCH v3 0/4] arm64: Add Xen boot support (via fdt)
From: Fu Wei <fu.wei@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrei Borzenkov <arvidjaar@gmail.com>, 
	Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.218.45
Cc: xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
	Stefano Stabellini <stefano.stabellini@eu.citrix.com>,
	Jon Masters <jcm@redhat.com>, Leif Lindholm <leif.lindholm@linaro.org>,
	Ryan Harkin <ryan.harkin@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Fu Wei <fu.wei@linaro.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 04 Aug 2015 08:34:48 -0000

Hi Vladimir,

this patchset follows all your comment of v2 patchset.
Do you have any suggestion on this patchset?

Great thanks for your help.


On 23 July 2015 at 13:16,  <fu.wei@linaro.org> wrote:
> From: Fu Wei <fu.wei@linaro.org>
>
>   - This adds support for the Xen boot on ARM specification for arm64.
>
>   - Add and export some accessor functions of "loaded" flag and
>     grub_linux_get_fdt function in include/grub/arm64/linux.h for xen boot.
>
>   - Introduce xen_hypervisor, xen_linux, xen_initrd and xen_xsm
>     to load different binaries for xen boot.
>     Introduce xen_module to load common or custom module for xen boot.
>
>   - This Xen boot support is a separated  module for aarch64,
>     but reuse the existing code of devicetree in linux module.
>
>   - Add the support of xen_hypervisor, xen_linux and xen_initrd
>     in util/grub.d/20_linux_xen.in
>
>   - Add the introduction of all xen boot commands in docs/grub.texi
>
>   - The example of this support is <How to boot Xen with GRUB on AArch64 the Foundation FVP model>
>     https://wiki.linaro.org/LEG/Engineering/Grub2/Xen_booting_on_Foundation_FVP_model_by_GRUB
>
> Changelog:
> v3: create separate module for xen boot: xen_boot
>     create separate commands for different types of module
>     delete order-dependent for commands of xen module
>     simplify the code
>
> v2: remove the patches which have been accepted.
>     according to Vladimir's suggestion, change the command manes
>     and relevant code:
>         multiboot-->xen_hypervisor
>         module-->xen_module
>     improve the option parsing support for xen_hypervisor/xen_module commands.
>     add a patch for adding xen_hypervisor/xen_module support
>     in util/grub.d/20_linux_xen.in.
>     update docs/grub.texi patch for the new command names.
>
> v1: The first version upstream patchset to grub-devel mailing list
>
>
> Fu Wei (4):
>   arm64: Add and export some accessor functions for xen boot
>   arm64: Add xen_boot module file
>   * util/grub.d/20_linux_xen.in: Add support of the XEN boot on aarch64
>   arm64: Add the introduction of xen boot commands in docs/grub.texi
>
>  docs/grub.texi                    |  56 ++++
>  grub-core/Makefile.core.def       |   7 +
>  grub-core/loader/arm64/linux.c    |  13 +
>  grub-core/loader/arm64/xen_boot.c | 685 ++++++++++++++++++++++++++++++++++++++
>  include/grub/arm64/linux.h        |   6 +-
>  util/grub.d/20_linux_xen.in       |  16 +-
>  6 files changed, 779 insertions(+), 4 deletions(-)
>  create mode 100644 grub-core/loader/arm64/xen_boot.c
>
> --
> 1.8.3.1
>



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

