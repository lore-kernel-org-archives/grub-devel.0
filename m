Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cjnTI-0002cG-RF
	for mharc-grub-devel@gnu.org; Fri, 03 Mar 2017 08:42:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34508)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cjnTF-0002an-UH
	for grub-devel@gnu.org; Fri, 03 Mar 2017 08:42:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <matthias.lange@kernkonzept.com>) id 1cjnTB-0002Wg-Uc
	for grub-devel@gnu.org; Fri, 03 Mar 2017 08:42:09 -0500
Received: from os.inf.tu-dresden.de ([2002:8d4c:3001:48::99]:48204
	helo=mx1.kernkonzept.com)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <matthias.lange@kernkonzept.com>)
	id 1cjnTA-0002Vx-V1
	for grub-devel@gnu.org; Fri, 03 Mar 2017 08:42:05 -0500
Received: from [178.24.73.78] (helo=[10.22.3.41])
	by mx1.kernkonzept.com with esmtpsa
	(TLSv1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.88)
	id 1cjnT7-0000RC-NC; Fri, 03 Mar 2017 14:42:01 +0100
Subject: Re: 8250 memory mapped UART
To: Gailu Singh <gailu96@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
	<947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
	<CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
	<CAOifn+3x-pSgR0Li+FpbNg0w9pNE69q=9SAmK4eDY4RSu10=bw@mail.gmail.com>
	<CAOifn+0tYkNd13oeDdJQye0d1chSd3p2mCprCQ8PXEmd6AQoZQ@mail.gmail.com>
	<666bf4a9-4f91-985e-d526-3df19cba3697@kernkonzept.com>
	<CAOifn+0vhXeFDzyp5N8QDsBwMv8j_v++ZP+REhOspOsBKipipg@mail.gmail.com>
	<CAOifn+0UU6BcmOF4ib9WprXPA=yC1xn-peYFdOHuTbE4AbtOfg@mail.gmail.com>
From: Matthias Lange <matthias.lange@kernkonzept.com>
Message-ID: <d6a70532-125a-5ea1-3265-6c38c096d88c@kernkonzept.com>
Date: Fri, 3 Mar 2017 14:41:59 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
In-Reply-To: <CAOifn+0UU6BcmOF4ib9WprXPA=yC1xn-peYFdOHuTbE4AbtOfg@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2002:8d4c:3001:48::99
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
X-List-Received-Date: Fri, 03 Mar 2017 13:42:11 -0000

Hi,

On 03/03/2017 01:03 PM, Gailu Singh wrote:
> Sorry it took some time to boot board with Linux. Not sure how to
> determine correct Device ID, Vendor ID seems to be all 8086 on the oard
>  My lspci -nn command output is
> 
> root@localhost:~# lspci -nn

[...]

> 00:18.0 Signal processing controller [1180]: Intel Corporation Device
> [8086:5abc] (rev 0b)
> 00:18.1 Signal processing controller [1180]: Intel Corporation Device
> [8086:5abe] (rev 0b)
> 00:18.2 Signal processing controller [1180]: Intel Corporation Device
> [8086:5ac0] (rev 0b)
> 00:18.3 Signal processing controller [1180]: Intel Corporation Device
> [8086:5aee] (rev 0b)

These four devices are the HSUARTs (high speed UART). According to the
documentation they are 16550A compatible UARTs.

[...]

The patches I send to the mailing list do not support the Intel UARTs
right now, because they only match for OXSemi IDs. One has to add a
similar matching block to 'ns8250_pci_mmio_iter' for the Intel UARTs.

First I need to have a look into the Linux driver to get more insights.
If I am lucky we also might have a board with an Intel Quark SoC flying
around in the office.

Best,
Matthias.

> 
> In coreboot it initializes as
> 
> uintptr_t uart_platform_base(int idx)
> {
> u8      *pcie;
> u32      tmp;
> idx  = idx & 3;
> pcie = (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
> tmp  = read32 (pcie + PCI_BASE_ADDRESS_0);
> if (tmp == 0xFFFFFFFF) {
> /* the device might be hidden */
> return LPSS_UART_BASE_ADDRESS;
> } else {
> return (uintptr_t) (tmp & 0xFFFFFFF0);
> }
> } 
> 
> #define PCIE_MMIO(Bus, Device, Function, Register ) \
>           ( (UINTN)CONFIG_MMCONF_BASE_ADDRESS + \
>             (UINTN)(Bus << 20) + \
>             (UINTN)(Device << 15) + \
>             (UINTN)(Function << 12) + \
>             (UINTN)(Register) \
>           )
> 
> 
> #define PCH_DEV_SLOT_UART0x18
> 
> There are 4 uarts (idx 0 to 3)
> 
> Is above information sufficient to find the required information?
> 
> On Wed, Mar 1, 2017 at 4:34 PM, Gailu Singh <gailu96@gmail.com
> <mailto:gailu96@gmail.com>> wrote:
> 
>     Build problem was due to not running ./configure. I only did make
>     clean and make. Build issue  is now resolved after running
>     configure. Only cosmetic change in your patch.
> 
>     =============
>     static void
>     read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
>     {
>       for (unsigned bar = 0; bar < NUM_BARS; ++bar)
> 
>     changed to 
>     =============
>     static void
>     read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
>     {
>       unsigned bar;
> 
>       for (bar = 0; bar < NUM_BARS; ++bar)
>     ============
> 
>     I was getting error for C99 enforcement error during build(‘for’
>     loop initial declarations are only allowed in C99 mode)
> 
> 
>     I will check PCI vendor ID and Device ID and get back to you.
> 
> 
> 
>     On Wed, Mar 1, 2017 at 4:27 PM, Matthias Lange
>     <matthias.lange@kernkonzept.com
>     <mailto:matthias.lange@kernkonzept.com>> wrote:
> 
>         On 03/01/2017 11:32 AM, Gailu Singh wrote:
>         > I checked coreboot where in the memory it is mapped and it seems to be
>         > on PCIE. Relevant code from coreboot. So I am hopeful that patch will work.
>         > ---------
>         > uintptr_t uart_platform_base(int idx)
>         > {
>         > u8      *pcie;
>         > u32      tmp;
>         > idx  = idx & 3;
>         > pcie = (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
>         > tmp  = read32 (pcie + PCI_BASE_ADDRESS_0);
>         > if (tmp == 0xFFFFFFFF) {
>         > /* the device might be hidden */
>         > return LPSS_UART_BASE_ADDRESS;
>         > } else {
>         > return (uintptr_t) (tmp & 0xFFFFFFF0);
>         > }
>         > }
>         > ---------
> 
>         This looks promising. Could you extract the PCI vendor and device ID
>         please? My current implementation currently only supports OXSemi
>         chips.
> 
>         >  I applied the patches and run make clean followed by make but build
>         > failed as follows
>         > ------------------------
>         > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm -f
>         > moddep.lst; exit 1)
>         > grub_ns8250_pci_mmio_init in serial is not defined
>         > make[3]: *** [moddep.lst] Error 1
>         > ------------------------
> 
>         Hmmm, grub_ns8250_pci_mmio_init is defined in include/grub/serial.h.
>         Could you check that please? I failed to reproduce your problem,
>         maybe I
>         did something different?
> 
>         (master checked out)
>         /tmp/grub $ /path/to/grub-src/configure --with-platform=efi
>         /tmp/grub $ make -j12 # success
>         (applied my three patches)
>         /tmp/grub $ make clean
>         /tmp/grub $ make -j12 # success
> 
>         Matthias.
> 
>         > On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh <gailu96@gmail.com <mailto:gailu96@gmail.com>
>         > <mailto:gailu96@gmail.com <mailto:gailu96@gmail.com>>> wrote:
>         >
>         >     Sorry for typo. I meant 8250 instead of 8050 in last email
>         >
>         >     On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <gailu96@gmail.com <mailto:gailu96@gmail.com>
>         >     <mailto:gailu96@gmail.com <mailto:gailu96@gmail.com>>> wrote:
>         >
>         >         My board is Intel Oxbohill CRB (Apollo lake). On my board UART
>         >         are not connected to PCI.
>         >
>         >         I am using grub2 payload loaded by coreboot. UART works fine in
>         >         coreboot by using memory mapped 8050 driver
>         >         (https://github.com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c
>         <https://github.com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c>
>         >       
>          <https://github.com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c
>         <https://github.com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c>>),
>         >         however when grub2 is loaded it refuses to recognize UART.
>         >
>         >
>         >
>         >         On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange
>         >         <matthias.lange@kernkonzept.com
>         <mailto:matthias.lange@kernkonzept.com>
>         >         <mailto:matthias.lange@kernkonzept.com
>         <mailto:matthias.lange@kernkonzept.com>>> wrote:
>         >
>         >             Hi,
>         >
>         >             On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
>         >             > please test patches from Matthias Lange
>         >             >
>         >             > https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html
>         <https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html>
>         >             <https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html
>         <https://lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html>>
>         >             >
>         >             >
>         >             > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh
>         <gailu96@gmail.com <mailto:gailu96@gmail.com>
>         <mailto:gailu96@gmail.com <mailto:gailu96@gmail.com>>> wrote:
>         >             >> Hi Experts,
>         >             >>
>         >             >> I am using GRUB2 on intel apollo lake board.
>         This board does not have IO
>         >             >> mapped uart instead it has 8250 memory mapped UART.
>         >
>         >             Could you share some details about the board?
>         >
>         >             >> GRUB2 does not recognize memory mapped uart and
>         gives error ("serial port
>         >             >> COM0 not found). There is a 8250 memory mapped
>         driver available in coreboot.
>         >             >> Is it possible to port that driver to Grub2?
>         >
>         >             My patch set adds support for 8250 MMIO PCI cards.
>         Is the
>         >             UART on your
>         >             board connected via PCI?
>         >
>         >             Best,
>         >             Matthias.


-- 
Matthias Lange, matthias.lange@kernkonzept.com, +49-351-41 888 614

Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
Geschäftsführer: Dr.-Ing. Michael Hohmuth


