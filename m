Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSZxN-0004BP-Pl
	for mharc-grub-devel@gnu.org; Mon, 02 Mar 2015 18:41:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36107)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roy.franz@linaro.org>) id 1YSZxI-0004Ax-9w
	for grub-devel@gnu.org; Mon, 02 Mar 2015 18:41:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roy.franz@linaro.org>) id 1YSZxE-0006Iu-8L
	for grub-devel@gnu.org; Mon, 02 Mar 2015 18:40:56 -0500
Received: from mail-lb0-f178.google.com ([209.85.217.178]:33476)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roy.franz@linaro.org>) id 1YSZxD-0006IC-TA
	for grub-devel@gnu.org; Mon, 02 Mar 2015 18:40:52 -0500
Received: by lbdu14 with SMTP id u14so12519267lbd.0
	for <grub-devel@gnu.org>; Mon, 02 Mar 2015 15:40:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=TUfjIcR1lw4P9wk6Y4kxhEYuVx/AHB/Ufs6KQ7E/Ba8=;
	b=Uo8hC6lHM0rxPnXQxpGqnbHhHSCY5qFygyY334FE4zRJG4SAGa7ndk/miNEEWY6+Ii
	KD5esRhchVAFY6SQ/8fZTv+O+4EdfUtbOmL/PVlqhNEPqItkfN7Yz5BhslVecUEFHXt/
	nlp9ELt+Iqd2e4h7ssUgpxqU0CSAizFzM57/q12idWHdRpZX0o39dZmsotsoLcShWS++
	3akTUYsYCXnG4jRlNKV62SGBe+iuVrO6yeZSIXi+voaECy+3EpaMDUmti+8peCYGOiBJ
	o2X0SsVDTt9SljCisFWhc9K+b1LtgCg2MT3LNNZXSwIVH8XlhXeXHuEIFnHmwGLa9k+t
	Uxag==
X-Gm-Message-State: ALoCoQngjmi8Zo8uEnfE0eB1iVvK6VSHHg6p8NodO2J009tkJTOT5AjdYmizRenrxlA36wpFV1Jz
MIME-Version: 1.0
X-Received: by 10.112.133.35 with SMTP id oz3mr9171432lbb.98.1425339650500;
	Mon, 02 Mar 2015 15:40:50 -0800 (PST)
Received: by 10.25.87.148 with HTTP; Mon, 2 Mar 2015 15:40:50 -0800 (PST)
In-Reply-To: <CAFECyb-MS0nhs8mjKhM4Uyy99JpvG5bLGgk3FANEryBijZ+dyw@mail.gmail.com>
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1422640462-28103-6-git-send-email-daniel.kiper@oracle.com>
	<alpine.DEB.2.02.1503021719020.23507@kaball.uk.xensource.com>
	<CAFECyb-MS0nhs8mjKhM4Uyy99JpvG5bLGgk3FANEryBijZ+dyw@mail.gmail.com>
Date: Mon, 2 Mar 2015 15:40:50 -0800
Message-ID: <CAFECyb8sh6AV_9T4i9o+kHsdPZhPALUX9uUNPqnparqcN0X9-A@mail.gmail.com>
Subject: Re: [PATCH 05/18] efi: split efi_enabled to efi_platform and
	efi_loader
From: Roy Franz <roy.franz@linaro.org>
To: Stefano Stabellini <stefano.stabellini@eu.citrix.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.178
Cc: Juergen Gross <jgross@suse.com>, grub-devel@gnu.org, keir <keir@xen.org>,
	Ian Campbell <ian.campbell@citrix.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>, ning.sun@intel.com,
	david.vrabel@citrix.com, Jan Beulich <jbeulich@suse.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	xen-devel <xen-devel@lists.xenproject.org>,
	qiaowei.ren@intel.com, richard.l.maliszewski@intel.com,
	gang.wei@intel.com, Fu Wei <fu.wei@linaro.org>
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
X-List-Received-Date: Mon, 02 Mar 2015 23:41:00 -0000

On Mon, Mar 2, 2015 at 10:43 AM, Roy Franz <roy.franz@linaro.org> wrote:
> On Mon, Mar 2, 2015 at 9:21 AM, Stefano Stabellini
> <stefano.stabellini@eu.citrix.com> wrote:
>> On Fri, 30 Jan 2015, Daniel Kiper wrote:
>>> We need more fine grained knowledge about EFI environment and check
>>> for EFI platform and EFI loader separately to properly support
>>> multiboot2 protocol. In general Xen loaded by this protocol uses
>>> memory mappings and loaded modules in simliar way to Xen loaded
>>> by multiboot (v1) protocol. Hence, split efi_enabled to efi_platform
>>> and efi_loader.
>>>
>>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>>> ---
>>>  xen/arch/x86/dmi_scan.c    |    4 ++--
>>>  xen/arch/x86/domain_page.c |    2 +-
>>>  xen/arch/x86/efi/stub.c    |    5 +++--
>>>  xen/arch/x86/mpparse.c     |    4 ++--
>>>  xen/arch/x86/setup.c       |    8 ++++----
>>>  xen/arch/x86/time.c        |    2 +-
>>>  xen/common/efi/boot.c      |    5 +++++
>>>  xen/common/efi/runtime.c   |    5 +++--
>>>  xen/drivers/acpi/osl.c     |    2 +-
>>>  xen/include/xen/efi.h      |    6 +++++-
>>>  10 files changed, 27 insertions(+), 16 deletions(-)
>>>
>>> diff --git a/xen/arch/x86/dmi_scan.c b/xen/arch/x86/dmi_scan.c
>>> index 500133a..63b976c 100644
>>> --- a/xen/arch/x86/dmi_scan.c
>>> +++ b/xen/arch/x86/dmi_scan.c
>>> @@ -150,7 +150,7 @@ int __init dmi_get_table(u32 *base, u32 *len)
>>>       struct dmi_eps eps;
>>>       char __iomem *p, *q;
>>>
>>> -     if (efi_enabled) {
>>> +     if (efi_platform) {
>>>               if (!efi_dmi_size)
>>>                       return -1;
>>>               *base = efi_dmi_address;
>>> @@ -516,7 +516,7 @@ static void __init dmi_decode(struct dmi_header *dm)
>>>
>>>  void __init dmi_scan_machine(void)
>>>  {
>>> -     if ((!efi_enabled ? dmi_iterate(dmi_decode) :
>>> +     if ((!efi_platform ? dmi_iterate(dmi_decode) :
>>>                           dmi_efi_iterate(dmi_decode)) == 0)
>>>               dmi_check_system(dmi_blacklist);
>>>       else
>>> diff --git a/xen/arch/x86/domain_page.c b/xen/arch/x86/domain_page.c
>>> index 158a164..5d4564c 100644
>>> --- a/xen/arch/x86/domain_page.c
>>> +++ b/xen/arch/x86/domain_page.c
>>> @@ -45,7 +45,7 @@ static inline struct vcpu *mapcache_current_vcpu(void)
>>>              sync_local_execstate();
>>>          /* We must now be running on the idle page table. */
>>>          ASSERT((cr3 = read_cr3()) == __pa(idle_pg_table) ||
>>> -               (efi_enabled && cr3 == efi_rs_page_table()));
>>> +               (efi_platform && cr3 == efi_rs_page_table()));
>>>      }
>>>
>>>      return v;
>>> diff --git a/xen/arch/x86/efi/stub.c b/xen/arch/x86/efi/stub.c
>>> index b8f49f8..5060e6f 100644
>>> --- a/xen/arch/x86/efi/stub.c
>>> +++ b/xen/arch/x86/efi/stub.c
>>> @@ -3,8 +3,9 @@
>>>  #include <xen/init.h>
>>>  #include <xen/lib.h>
>>>
>>> -#ifndef efi_enabled
>>> -const bool_t efi_enabled = 0;
>>> +#ifndef efi_platform
>>> +bool_t efi_platform = 0;
>>> +bool_t efi_loader = 0;
>>>  #endif
>>>
>>>  void __init efi_init_memory(void) { }
>>> diff --git a/xen/arch/x86/mpparse.c b/xen/arch/x86/mpparse.c
>>> index a38e016..c4e3041 100644
>>> --- a/xen/arch/x86/mpparse.c
>>> +++ b/xen/arch/x86/mpparse.c
>>> @@ -540,7 +540,7 @@ static inline void __init construct_default_ISA_mptable(int mpc_default_type)
>>>
>>>  static __init void efi_unmap_mpf(void)
>>>  {
>>> -     if (efi_enabled)
>>> +     if (efi_platform)
>>>               __set_fixmap(FIX_EFI_MPF, 0, 0);
>>>  }
>>>
>>> @@ -698,7 +698,7 @@ void __init find_smp_config (void)
>>>  {
>>>       unsigned int address;
>>>
>>> -     if (efi_enabled) {
>>> +     if (efi_platform) {
>>>               efi_check_config();
>>>               return;
>>>       }
>>> diff --git a/xen/arch/x86/setup.c b/xen/arch/x86/setup.c
>>> index c27c49c..711fdb0 100644
>>> --- a/xen/arch/x86/setup.c
>>> +++ b/xen/arch/x86/setup.c
>>> @@ -431,7 +431,7 @@ static void __init parse_video_info(void)
>>>      struct boot_video_info *bvi = &bootsym(boot_vid_info);
>>>
>>>      /* The EFI loader fills vga_console_info directly. */
>>> -    if ( efi_enabled )
>>> +    if ( efi_platform )
>>>          return;
>>>
>>>      if ( (bvi->orig_video_isVGA == 1) && (bvi->orig_video_mode == 3) )
>>> @@ -663,7 +663,7 @@ void __init noreturn __start_xen(unsigned long mbi_p)
>>>      if ( ((unsigned long)cpu0_stack & (STACK_SIZE-1)) != 0 )
>>>          panic("Misaligned CPU0 stack.");
>>>
>>> -    if ( efi_enabled )
>>> +    if ( efi_loader )
>>>      {
>>>          set_pdx_range(xen_phys_start >> PAGE_SHIFT,
>>>                        (xen_phys_start + BOOTSTRAP_MAP_BASE) >> PAGE_SHIFT);
>>> @@ -774,7 +774,7 @@ void __init noreturn __start_xen(unsigned long mbi_p)
>>>       * we can relocate the dom0 kernel and other multiboot modules. Also, on
>>>       * x86/64, we relocate Xen to higher memory.
>>>       */
>>> -    for ( i = 0; !efi_enabled && i < mbi->mods_count; i++ )
>>> +    for ( i = 0; !efi_loader && i < mbi->mods_count; i++ )
>>>      {
>>>          if ( mod[i].mod_start & (PAGE_SIZE - 1) )
>>>              panic("Bootloader didn't honor module alignment request.");
>>> @@ -962,7 +962,7 @@ void __init noreturn __start_xen(unsigned long mbi_p)
>>>
>>>      if ( !xen_phys_start )
>>>          panic("Not enough memory to relocate Xen.");
>>> -    reserve_e820_ram(&boot_e820, efi_enabled ? mbi->mem_upper : __pa(&_start),
>>> +    reserve_e820_ram(&boot_e820, efi_loader ? mbi->mem_upper : __pa(&_start),
>>>                       __pa(&_end));
>>>
>>>      /* Late kexec reservation (dynamic start address). */
>>> diff --git a/xen/arch/x86/time.c b/xen/arch/x86/time.c
>>> index 74c01e3..cdd17cb 100644
>>> --- a/xen/arch/x86/time.c
>>> +++ b/xen/arch/x86/time.c
>>> @@ -689,7 +689,7 @@ static unsigned long get_cmos_time(void)
>>>      static bool_t __read_mostly cmos_rtc_probe;
>>>      boolean_param("cmos-rtc-probe", cmos_rtc_probe);
>>>
>>> -    if ( efi_enabled )
>>> +    if ( efi_platform )
>>>      {
>>>          res = efi_get_time();
>>>          if ( res )
>>> diff --git a/xen/common/efi/boot.c b/xen/common/efi/boot.c
>>> index ac6881e..8aafcfd 100644
>>> --- a/xen/common/efi/boot.c
>>> +++ b/xen/common/efi/boot.c
>>> @@ -708,6 +708,11 @@ efi_start(EFI_HANDLE ImageHandle, EFI_SYSTEM_TABLE *SystemTable)
>>>      char *option_str;
>>>      bool_t use_cfg_file;
>>>
>>> +#ifndef CONFIG_ARM /* TODO - disabled until implemented on ARM */
>>> +    efi_platform = 1;
>>> +    efi_loader = 1;
>>> +#endif
>>
>> What exactly needs to be implemented on ARM?  I thought that EFI ARM
>> support for Xen is pretty much complete.
>>
> EFI runtime services support has not been implemented for ARM.
> I'll have to look to see how efi_platform and efi_loader relate to
> that, I don't know off hand.
>
Reviewing the #ifndef CONFIG_ARM in EFI code, and the efi_enabled
usage elsewhere,
the remaining EFI tasks on ARM look like:
* Support for SetVirtualAddressMap
* Runtime service support - looks like just time function used by x86
in get_cmos_time()
Not strictly EFI, but related:
* Lookup of ACPI tables
* Lookup of SMBIOS tables

Roy

