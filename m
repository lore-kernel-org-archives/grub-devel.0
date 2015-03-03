Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSlgD-0005eH-V2
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2015 07:12:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39288)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1YSlg6-0005PO-Pe
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:12:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1YSlg5-0007ex-Ps
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:11:58 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:33430)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1YSlg5-0007eO-Lt
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:11:57 -0500
X-IronPort-AV: E=Sophos;i="5.09,681,1418083200"; d="scan'208";a="240898554"
Message-ID: <1425384635.24959.136.camel@citrix.com>
Subject: Re: [PATCH 00/18] x86: multiboot2 protocol support
From: Ian Campbell <ian.campbell@citrix.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Date: Tue, 3 Mar 2015 12:10:35 +0000
In-Reply-To: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.12.9-1+b1 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Tue, 03 Mar 2015 12:12:04 -0000

On Fri, 2015-01-30 at 18:54 +0100, Daniel Kiper wrote:
>  xen/arch/x86/Makefile             |   17 ++--
>  xen/arch/x86/boot/Makefile        |    3 +-
>  xen/arch/x86/boot/head.S          |  291 ++++++++++++++++++++++++++++++++++++++++++++++++++----
>  xen/arch/x86/boot/reloc.c         |  219 ++++++++++++++++++++++++++++++++++-------
>  xen/arch/x86/dmi_scan.c           |    4 +-
>  xen/arch/x86/domain_page.c        |    2 +-
>  xen/arch/x86/e820.c               |   29 ++----
>  xen/arch/x86/efi/Makefile         |   12 +--
>  xen/arch/x86/efi/efi-boot.h       |   66 +++++++++++--
>  xen/arch/x86/efi/stub.c           |   41 --------
>  xen/arch/x86/mpparse.c            |    4 +-
>  xen/arch/x86/setup.c              |   30 +++---
>  xen/arch/x86/shutdown.c           |    3 +-
>  xen/arch/x86/time.c               |    2 +-
>  xen/arch/x86/x86_64/asm-offsets.c |    8 ++
>  xen/arch/x86/xen.lds.S            |    2 -
>  xen/common/efi/boot.c             |  441 +++++++++++++++++++++++++++++++++++++++++++++++++---------------------------------
>  xen/common/efi/runtime.c          |   11 ++-
>  xen/drivers/acpi/osl.c            |    2 +-
>  xen/include/xen/efi.h             |    6 +-
>  xen/include/xen/multiboot2.h      |  169 ++++++++++++++++++++++++++++++++
>  21 files changed, 1018 insertions(+), 344 deletions(-)

From the diffstat I'm not sure: is there any ARM impact I should worry
about reviewing? Any patches in particular my feedback is needed on?

> 
> Daniel Kiper (18):
>       x86/boot/reloc: mask out MBI_BOOTDEV from mbi flags
>       x86/boot/reloc: create generic alloc and copy functions
>       x86/boot: use %ecx instead of %eax
>       xen/x86: add multiboot2 protocol support
>       efi: split efi_enabled to efi_platform and efi_loader
>       x86: remove commented out stale references to efi_enabled
>       efi: run EFI specific code on EFI platform only
>       efi: build xen.gz with EFI code
>       efi: create efi_init()
>       efi: create efi_console_set_mode()
>       efi: create efi_get_gop()
>       efi: create efi_find_gop_mode()
>       efi: create efi_tables()
>       efi: create efi_variables()
>       efi: create efi_set_gop_mode()
>       efi: create efi_exit_boot()
>       x86/efi: create new early memory allocator
>       x86: add multiboot2 protocol support for EFI platforms
> 



