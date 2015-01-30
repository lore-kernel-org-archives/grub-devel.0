Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YHFmS-0001Vj-0p
	for mharc-grub-devel@gnu.org; Fri, 30 Jan 2015 12:54:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39563)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YHFmP-0001Uy-6m
	for grub-devel@gnu.org; Fri, 30 Jan 2015 12:54:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YHFmL-0007HZ-5t
	for grub-devel@gnu.org; Fri, 30 Jan 2015 12:54:53 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:22340)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YHFmK-0007HJ-WE
	for grub-devel@gnu.org; Fri, 30 Jan 2015 12:54:49 -0500
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t0UHsfL5013269
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 30 Jan 2015 17:54:42 GMT
Received: from userz7022.oracle.com (userz7022.oracle.com [156.151.31.86])
	by ucsinet22.oracle.com (8.14.5+Sun/8.14.5) with ESMTP id
	t0UHseeM008907
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Fri, 30 Jan 2015 17:54:41 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by userz7022.oracle.com (8.14.5+Sun/8.14.4) with ESMTP id
	t0UHsdXS008789; Fri, 30 Jan 2015 17:54:39 GMT
Received: from olila.local.net-space.pl (/10.175.253.219)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 30 Jan 2015 09:54:38 -0800
From: Daniel Kiper <daniel.kiper@oracle.com>
To: xen-devel@lists.xenproject.org, grub-devel@gnu.org
Subject: [PATCH 00/18] x86: multiboot2 protocol support
Date: Fri, 30 Jan 2015 18:54:04 +0100
Message-Id: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
X-Mailer: git-send-email 1.7.10.4
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: jgross@suse.com, keir@xen.org, ian.campbell@citrix.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com, phcoder@gmail.com,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 30 Jan 2015 17:54:54 -0000

Hi,

I am sending, long awaited, first version of multiboot2 protocol
support for legacy BIOS and EFI platforms.

The final goal is xen.efi binary file which could be loaded by EFI
loader, multiboot (v1) protocol (only on legacy BIOS platforms) and
multiboot2 protocol. This way we will have:
  - smaller Xen code base,
  - one code base for xen.gz and xen.efi,
  - one build method for xen.gz and xen.efi;
    xen.efi will be extracted from xen file
    using objcopy; PE header will be contained
    in ELF file and will precede Xen code,
  - xen.efi build will not so strongly depend
    on a given GCC and binutils version.

GRUB2 patch series will follow this patch series.

GRUB2 guys should check patch #18 but I am sending
to you all Xen related patches just in case.

Daniel

 xen/arch/x86/Makefile             |   17 ++--
 xen/arch/x86/boot/Makefile        |    3 +-
 xen/arch/x86/boot/head.S          |  291 ++++++++++++++++++++++++++++++++++++++++++++++++++----
 xen/arch/x86/boot/reloc.c         |  219 ++++++++++++++++++++++++++++++++++-------
 xen/arch/x86/dmi_scan.c           |    4 +-
 xen/arch/x86/domain_page.c        |    2 +-
 xen/arch/x86/e820.c               |   29 ++----
 xen/arch/x86/efi/Makefile         |   12 +--
 xen/arch/x86/efi/efi-boot.h       |   66 +++++++++++--
 xen/arch/x86/efi/stub.c           |   41 --------
 xen/arch/x86/mpparse.c            |    4 +-
 xen/arch/x86/setup.c              |   30 +++---
 xen/arch/x86/shutdown.c           |    3 +-
 xen/arch/x86/time.c               |    2 +-
 xen/arch/x86/x86_64/asm-offsets.c |    8 ++
 xen/arch/x86/xen.lds.S            |    2 -
 xen/common/efi/boot.c             |  441 +++++++++++++++++++++++++++++++++++++++++++++++++---------------------------------
 xen/common/efi/runtime.c          |   11 ++-
 xen/drivers/acpi/osl.c            |    2 +-
 xen/include/xen/efi.h             |    6 +-
 xen/include/xen/multiboot2.h      |  169 ++++++++++++++++++++++++++++++++
 21 files changed, 1018 insertions(+), 344 deletions(-)

Daniel Kiper (18):
      x86/boot/reloc: mask out MBI_BOOTDEV from mbi flags
      x86/boot/reloc: create generic alloc and copy functions
      x86/boot: use %ecx instead of %eax
      xen/x86: add multiboot2 protocol support
      efi: split efi_enabled to efi_platform and efi_loader
      x86: remove commented out stale references to efi_enabled
      efi: run EFI specific code on EFI platform only
      efi: build xen.gz with EFI code
      efi: create efi_init()
      efi: create efi_console_set_mode()
      efi: create efi_get_gop()
      efi: create efi_find_gop_mode()
      efi: create efi_tables()
      efi: create efi_variables()
      efi: create efi_set_gop_mode()
      efi: create efi_exit_boot()
      x86/efi: create new early memory allocator
      x86: add multiboot2 protocol support for EFI platforms


