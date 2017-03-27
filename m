Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1csYvt-0001lm-Lo
	for mharc-grub-devel@gnu.org; Mon, 27 Mar 2017 13:59:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59549)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1csYvp-0001jL-0n
	for grub-devel@gnu.org; Mon, 27 Mar 2017 13:59:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1csYvm-0006Gx-8Y
	for grub-devel@gnu.org; Mon, 27 Mar 2017 13:59:53 -0400
Received: from mail-vk0-x22a.google.com ([2607:f8b0:400c:c05::22a]:34882)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1csYvl-0006FA-VF
	for grub-devel@gnu.org; Mon, 27 Mar 2017 13:59:50 -0400
Received: by mail-vk0-x22a.google.com with SMTP id r69so61113901vke.2
	for <grub-devel@gnu.org>; Mon, 27 Mar 2017 10:59:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=l7wr4HncwJyWNSIysaCLJOm9Hr8D1x4ai3RiePvC2Oc=;
	b=beMXmE/54wTBfqnY6JgdFWDPYgoKkjZldIxOjm6mAPrlw0lm/Oy12ypHoJXuj9bZZx
	HLmxxvx6UhKhqtN8sPTUmQ+WdAE0KhSdcNZyYIMwcBLdgnhvexBoUr55l7Aw+iiCNTLV
	goPxlKfVtGHJwIWDdWqlUfC/hdQP1W81F8htB2mEb0yF1CzYm8CqxfgOgxvVNcAxnmh2
	rvOOt0WjDm/YKWrvJSfQyUxWzr81aSPoOZFqGzqiK3xl5vUxFKHS6C0evHaltwctt6Dl
	F0nDt3NH72u/Bzd35bMcDQsdaEWn89MIhwXZrvodfBm9qW3yH1o5nvu3nVfgvzVs3nAu
	hvMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=l7wr4HncwJyWNSIysaCLJOm9Hr8D1x4ai3RiePvC2Oc=;
	b=dXnUEph50puQWVfcpWB1BbMyB6CfdUtm4F9wtGAoDyz28GvnKNtGyC6Ntlq6BcKZFh
	sGIk4ClSJOKFi96rbUrEweX4QsiFHgv4wqaHOQhWj9ptCRBNe3sh4oT5sDjme/GaCgl+
	tPFeVLsLGnh20xRrF5Kvnab/PZriT8WN6SdfuFdUv36+dQ7bj4fAGrNmpq4PS8/jaVSB
	5ET3hch/Jnsh3MhtaJarWzCCZtYzCNelj3YTk/Igp05BVG/mU22b9ksOTeZIDrXwrf6F
	TqQ4Pr29+Dk1czDzJZi1oxINSg8SpGI85HjRI37HVXdJ4tvyAQPvJ6kqU/pPyIIr0aCY
	E70g==
X-Gm-Message-State: AFeK/H1KlN1qW9SO6hiWuUswwzQQNIBElrFcrbOsLvs3W6J8oxlugxR2nX5ojf3FNLhh0C9Cr8xBVwtm9mH9fA==
X-Received: by 10.31.227.198 with SMTP id a189mr10027066vkh.1.1490637588754;
	Mon, 27 Mar 2017 10:59:48 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Mon, 27 Mar 2017 10:59:48 -0700 (PDT)
In-Reply-To: <CAOifn+3Z8q_ShD7Bi0NpfdfkrtCf_xYLrNEQePRN5K01yVp0pA@mail.gmail.com>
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
	<d6a70532-125a-5ea1-3265-6c38c096d88c@kernkonzept.com>
	<CAOifn+3Z8q_ShD7Bi0NpfdfkrtCf_xYLrNEQePRN5K01yVp0pA@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Mon, 27 Mar 2017 23:29:48 +0530
Message-ID: <CAOifn+2mny_M=enWVN0d3huUi=qdu0Wbx2yfVzH+uGnyL3d=sw@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: Matthias Lange <matthias.lange@kernkonzept.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114dfe76f77847054bba1bc5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22a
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
X-List-Received-Date: Mon, 27 Mar 2017 17:59:56 -0000

--001a114dfe76f77847054bba1bc5
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Matthias,

Can you please let me know how following three values are calculated in
your patch. I am trying to understand how do I change it for my board.

      port->board.base_baud =3D 4000000;
      port->board.port_offset =3D 0x200;
      port->board.base_offset =3D 0x1000;


On Fri, Mar 24, 2017 at 10:59 PM, Gailu Singh <gailu96@gmail.com> wrote:

> Hi Matthias,
>
> The patches I send to the mailing list do not support the Intel UARTs
> right now, because they only match for OXSemi IDs. One has to add a
> similar matching block to 'ns8250_pci_mmio_iter' for the Intel UARTs.
>
> I have changed the ns8250_pci_mmio_iter and enabled two debug print in
> ns8250-pci-mmio.c and I see following prints.
>
> Found Intel PCI UART
>
> bar=3Dc2539004 (MEM, sz=3D4)
> bar=3Dc2539004 (MEM, sz=3D4)
>
> in my grub.cfg I have
>
> serial --port=3Dpci:0:0 --speed=3D115200
> terminal_input  --append serial_pci:0:0
> terminal_output --append serial_pci:0:0
>
> But I do not see any output on my serial console. I changed board.base_ba=
ud
> from 4000000 to 115200. Any other debug print that I could enable to
> proceed further on this?
>
> My changed code
> -----------------------------------
> static int
> ns8250_pci_mmio_iter(grub_pci_device_t dev, grub_pci_id_t pciid, void
> *data)
> {
>   unsigned vendor, device;
>   struct drv_data *d =3D (struct drv_data *)data;
>
>   if (d->num_ports >=3D GRUB_SERIAL_PCI_PORT_NUM)
>     return 0;
>
>   vendor =3D pciid & 0xffff;
>   device =3D pciid >> 16;
>
>   if (vendor =3D=3D 0x8086 && device =3D=3D 0x5ac0)
>     {
>       struct grub_serial_port *port =3D &ports[d->num_ports];
>       struct grub_serial_board *b =3D &ports[d->num_ports].board;
>
>       if (1)
>         grub_printf("Found Intel PCI UART\n");
>
>       read_bars(dev, b);
>
>       port->board.num_ports =3D 1;
>       port->board.base_baud =3D 115200;
>       port->board.port_offset =3D 0x200;
>       port->board.base_offset =3D 0x1000;
>
>       port->pcidev.bus =3D dev.bus;
>       port->pcidev.device =3D dev.device;
>       port->pcidev.function =3D dev.function;
>       port->port_num =3D 0;
>       port->card =3D d->cards;
>       port->mmio_base =3D port->board.bars[0].base + port->board.base_off=
set
> +
>                          port->port_num * port->board.port_offset;
>       d->num_ports +=3D 1;
>
>       if (d->num_ports >=3D GRUB_SERIAL_PCI_PORT_NUM)
>         return 0;
>
>       enable_mmio (dev);
>       d->cards +=3D 1;
>     }
>
>   return 0;
> }
> -----------------
>
>
> On Fri, Mar 3, 2017 at 7:11 PM, Matthias Lange <
> matthias.lange@kernkonzept.com> wrote:
>
>> Hi,
>>
>> On 03/03/2017 01:03 PM, Gailu Singh wrote:
>> > Sorry it took some time to boot board with Linux. Not sure how to
>> > determine correct Device ID, Vendor ID seems to be all 8086 on the oar=
d
>> >  My lspci -nn command output is
>> >
>> > root@localhost:~# lspci -nn
>>
>> [...]
>>
>> > 00:18.0 Signal processing controller [1180]: Intel Corporation Device
>> > [8086:5abc] (rev 0b)
>> > 00:18.1 Signal processing controller [1180]: Intel Corporation Device
>> > [8086:5abe] (rev 0b)
>> > 00:18.2 Signal processing controller [1180]: Intel Corporation Device
>> > [8086:5ac0] (rev 0b)
>> > 00:18.3 Signal processing controller [1180]: Intel Corporation Device
>> > [8086:5aee] (rev 0b)
>>
>> These four devices are the HSUARTs (high speed UART). According to the
>> documentation they are 16550A compatible UARTs.
>>
>> [...]
>>
>> The patches I send to the mailing list do not support the Intel UARTs
>> right now, because they only match for OXSemi IDs. One has to add a
>> similar matching block to 'ns8250_pci_mmio_iter' for the Intel UARTs.
>>
>> First I need to have a look into the Linux driver to get more insights.
>> If I am lucky we also might have a board with an Intel Quark SoC flying
>> around in the office.
>>
>> Best,
>> Matthias.
>>
>> >
>> > In coreboot it initializes as
>> >
>> > uintptr_t uart_platform_base(int idx)
>> > {
>> > u8      *pcie;
>> > u32      tmp;
>> > idx  =3D idx & 3;
>> > pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
>> > tmp  =3D read32 (pcie + PCI_BASE_ADDRESS_0);
>> > if (tmp =3D=3D 0xFFFFFFFF) {
>> > /* the device might be hidden */
>> > return LPSS_UART_BASE_ADDRESS;
>> > } else {
>> > return (uintptr_t) (tmp & 0xFFFFFFF0);
>> > }
>> > }
>> >
>> > #define PCIE_MMIO(Bus, Device, Function, Register ) \
>> >           ( (UINTN)CONFIG_MMCONF_BASE_ADDRESS + \
>> >             (UINTN)(Bus << 20) + \
>> >             (UINTN)(Device << 15) + \
>> >             (UINTN)(Function << 12) + \
>> >             (UINTN)(Register) \
>> >           )
>> >
>> >
>> > #define PCH_DEV_SLOT_UART0x18
>> >
>> > There are 4 uarts (idx 0 to 3)
>> >
>> > Is above information sufficient to find the required information?
>> >
>> > On Wed, Mar 1, 2017 at 4:34 PM, Gailu Singh <gailu96@gmail.com
>> > <mailto:gailu96@gmail.com>> wrote:
>> >
>> >     Build problem was due to not running ./configure. I only did make
>> >     clean and make. Build issue  is now resolved after running
>> >     configure. Only cosmetic change in your patch.
>> >
>> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> >     static void
>> >     read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
>> >     {
>> >       for (unsigned bar =3D 0; bar < NUM_BARS; ++bar)
>> >
>> >     changed to
>> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> >     static void
>> >     read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
>> >     {
>> >       unsigned bar;
>> >
>> >       for (bar =3D 0; bar < NUM_BARS; ++bar)
>> >     =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>> >
>> >     I was getting error for C99 enforcement error during build(=E2=80=
=98for=E2=80=99
>> >     loop initial declarations are only allowed in C99 mode)
>> >
>> >
>> >     I will check PCI vendor ID and Device ID and get back to you.
>> >
>> >
>> >
>> >     On Wed, Mar 1, 2017 at 4:27 PM, Matthias Lange
>> >     <matthias.lange@kernkonzept.com
>> >     <mailto:matthias.lange@kernkonzept.com>> wrote:
>> >
>> >         On 03/01/2017 11:32 AM, Gailu Singh wrote:
>> >         > I checked coreboot where in the memory it is mapped and it
>> seems to be
>> >         > on PCIE. Relevant code from coreboot. So I am hopeful that
>> patch will work.
>> >         > ---------
>> >         > uintptr_t uart_platform_base(int idx)
>> >         > {
>> >         > u8      *pcie;
>> >         > u32      tmp;
>> >         > idx  =3D idx & 3;
>> >         > pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
>> >         > tmp  =3D read32 (pcie + PCI_BASE_ADDRESS_0);
>> >         > if (tmp =3D=3D 0xFFFFFFFF) {
>> >         > /* the device might be hidden */
>> >         > return LPSS_UART_BASE_ADDRESS;
>> >         > } else {
>> >         > return (uintptr_t) (tmp & 0xFFFFFFF0);
>> >         > }
>> >         > }
>> >         > ---------
>> >
>> >         This looks promising. Could you extract the PCI vendor and
>> device ID
>> >         please? My current implementation currently only supports OXSe=
mi
>> >         chips.
>> >
>> >         >  I applied the patches and run make clean followed by make
>> but build
>> >         > failed as follows
>> >         > ------------------------
>> >         > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.ls=
t
>> || (rm -f
>> >         > moddep.lst; exit 1)
>> >         > grub_ns8250_pci_mmio_init in serial is not defined
>> >         > make[3]: *** [moddep.lst] Error 1
>> >         > ------------------------
>> >
>> >         Hmmm, grub_ns8250_pci_mmio_init is defined in
>> include/grub/serial.h.
>> >         Could you check that please? I failed to reproduce your proble=
m,
>> >         maybe I
>> >         did something different?
>> >
>> >         (master checked out)
>> >         /tmp/grub $ /path/to/grub-src/configure --with-platform=3Defi
>> >         /tmp/grub $ make -j12 # success
>> >         (applied my three patches)
>> >         /tmp/grub $ make clean
>> >         /tmp/grub $ make -j12 # success
>> >
>> >         Matthias.
>> >
>> >         > On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh <
>> gailu96@gmail.com <mailto:gailu96@gmail.com>
>> >         > <mailto:gailu96@gmail.com <mailto:gailu96@gmail.com>>> wrote=
:
>> >         >
>> >         >     Sorry for typo. I meant 8250 instead of 8050 in last ema=
il
>> >         >
>> >         >     On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <
>> gailu96@gmail.com <mailto:gailu96@gmail.com>
>> >         >     <mailto:gailu96@gmail.com <mailto:gailu96@gmail.com>>>
>> wrote:
>> >         >
>> >         >         My board is Intel Oxbohill CRB (Apollo lake). On my
>> board UART
>> >         >         are not connected to PCI.
>> >         >
>> >         >         I am using grub2 payload loaded by coreboot. UART
>> works fine in
>> >         >         coreboot by using memory mapped 8050 driver
>> >         >         (https://github.com/coreboot/
>> coreboot/blob/master/src/drivers/uart/uart8250mem.c
>> >         <https://github.com/coreboot/coreboot/blob/master/src/drive
>> rs/uart/uart8250mem.c>
>> >         >
>> >          <https://github.com/coreboot/coreboot/blob/master/src/driver
>> s/uart/uart8250mem.c
>> >         <https://github.com/coreboot/coreboot/blob/master/src/drive
>> rs/uart/uart8250mem.c>>),
>> >         >         however when grub2 is loaded it refuses to recognize
>> UART.
>> >         >
>> >         >
>> >         >
>> >         >         On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange
>> >         >         <matthias.lange@kernkonzept.com
>> >         <mailto:matthias.lange@kernkonzept.com>
>> >         >         <mailto:matthias.lange@kernkonzept.com
>> >         <mailto:matthias.lange@kernkonzept.com>>> wrote:
>> >         >
>> >         >             Hi,
>> >         >
>> >         >             On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
>> >         >             > please test patches from Matthias Lange
>> >         >             >
>> >         >             > https://lists.gnu.org/archive/
>> html/grub-devel/2017-02/msg00104.html
>> >         <https://lists.gnu.org/archive/html/grub-devel/2017-02/
>> msg00104.html>
>> >         >             <https://lists.gnu.org/archiv
>> e/html/grub-devel/2017-02/msg00104.html
>> >         <https://lists.gnu.org/archive/html/grub-devel/2017-02/
>> msg00104.html>>
>> >         >             >
>> >         >             >
>> >         >             > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh
>> >         <gailu96@gmail.com <mailto:gailu96@gmail.com>
>> >         <mailto:gailu96@gmail.com <mailto:gailu96@gmail.com>>> wrote:
>> >         >             >> Hi Experts,
>> >         >             >>
>> >         >             >> I am using GRUB2 on intel apollo lake board.
>> >         This board does not have IO
>> >         >             >> mapped uart instead it has 8250 memory mapped
>> UART.
>> >         >
>> >         >             Could you share some details about the board?
>> >         >
>> >         >             >> GRUB2 does not recognize memory mapped uart a=
nd
>> >         gives error ("serial port
>> >         >             >> COM0 not found). There is a 8250 memory mappe=
d
>> >         driver available in coreboot.
>> >         >             >> Is it possible to port that driver to Grub2?
>> >         >
>> >         >             My patch set adds support for 8250 MMIO PCI card=
s.
>> >         Is the
>> >         >             UART on your
>> >         >             board connected via PCI?
>> >         >
>> >         >             Best,
>> >         >             Matthias.
>>
>>
>> --
>> Matthias Lange, matthias.lange@kernkonzept.com, +49-351-41 888 614
>>
>> Kernkonzept GmbH.  Sitz: Dresden.  Amtsgericht Dresden, HRB 31129.
>> Gesch=C3=A4ftsf=C3=BChrer: Dr.-Ing. Michael Hohmuth
>>
>>
>

--001a114dfe76f77847054bba1bc5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hi Matthias,</div><div><br></div><div>Can you please =
let me know how following three values are calculated in your patch. I am t=
rying to understand how do I change it for my board.</div><div><br></div><d=
iv>=C2=A0 =C2=A0 =C2=A0 port-&gt;board.base_baud =3D 4000000;</div><div>=C2=
=A0 =C2=A0 =C2=A0 port-&gt;board.port_offset =3D 0x200;</div><div>=C2=A0 =
=C2=A0 =C2=A0 port-&gt;board.base_offset =3D 0x1000;</div><div><br></div></=
div><div class=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Mar 2=
4, 2017 at 10:59 PM, Gailu Singh <span dir=3D"ltr">&lt;<a href=3D"mailto:ga=
ilu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt;</span> wrote:<=
br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr">Hi Matthias,<span class=
=3D""><div><br></div><div><span style=3D"font-size:12.8px">The patches I se=
nd to the mailing list do not support the Intel UARTs</span><br style=3D"fo=
nt-size:12.8px"><span style=3D"font-size:12.8px">right now, because they on=
ly match for OXSemi IDs. One has to add a</span><br style=3D"font-size:12.8=
px"><span style=3D"font-size:12.8px">similar matching block to &#39;ns8250_=
pci_mmio_iter&#39; for the Intel UARTs.</span><br></div><div><span style=3D=
"font-size:12.8px"><br></span></div></span><div><span style=3D"font-size:12=
.8px">I have changed the=C2=A0</span><span style=3D"font-size:12.8px">ns825=
0_pci_mmio_iter and enabled two debug print in ns8250-pci-mmio.c and I see =
following prints.</span></div><div><span style=3D"font-size:12.8px"><br></s=
pan></div><div><span style=3D"font-size:12.8px">Found Intel PCI UART</span>=
<span style=3D"font-size:12.8px"><br></span></div><div><span style=3D"font-=
size:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">bar=3Dc=
2539004 (MEM, sz=3D4)</span></div><div><span style=3D"font-size:12.8px">bar=
=3Dc2539004 (MEM, sz=3D4)</span><span style=3D"font-size:12.8px"><br></span=
></div><div><span style=3D"font-size:12.8px"><br></span></div><div><span st=
yle=3D"font-size:12.8px">in my grub.cfg I have</span></div><div><span style=
=3D"font-size:12.8px"><br></span></div><div><div><span style=3D"font-size:1=
2.8px">serial --port=3Dpci:0:0 --speed=3D115200</span></div><div><span styl=
e=3D"font-size:12.8px">terminal_input =C2=A0--append serial_pci:0:0</span><=
/div><div><span style=3D"font-size:12.8px">terminal_output --append serial_=
pci:0:0</span></div><div style=3D"font-size:12.8px"><br></div></div><div><s=
pan style=3D"font-size:12.8px">But I do not see any output on my serial con=
sole. I changed=C2=A0</span><span style=3D"font-size:12.8px">board.base_bau=
d from=C2=A04000000 to 115200. Any other debug print that I could enable to=
 proceed further on this?</span></div><div><span style=3D"font-size:12.8px"=
><br></span></div><div><span style=3D"font-size:12.8px">My changed code</sp=
an></div><div><span style=3D"font-size:12.8px">----------------------------=
--<wbr>-----</span></div><div><div><span style=3D"font-size:12.8px">static =
int</span></div><div><span style=3D"font-size:12.8px">ns8250_pci_mmio_iter(=
grub_pci_<wbr>device_t dev, grub_pci_id_t pciid, void *data)</span></div><d=
iv><span style=3D"font-size:12.8px">{</span></div><div><span style=3D"font-=
size:12.8px">=C2=A0 unsigned vendor, device;</span></div><div><span style=
=3D"font-size:12.8px">=C2=A0 struct drv_data *d =3D (struct drv_data *)data=
;</span></div><div><span style=3D"font-size:12.8px"><br></span></div><div><=
span style=3D"font-size:12.8px">=C2=A0 if (d-&gt;num_ports &gt;=3D GRUB_SER=
IAL_PCI_PORT_NUM)</span></div><div><span style=3D"font-size:12.8px">=C2=A0 =
=C2=A0 return 0;</span></div><div><span style=3D"font-size:12.8px"><br></sp=
an></div><div><span style=3D"font-size:12.8px">=C2=A0 vendor =3D pciid &amp=
; 0xffff;</span></div><div><span style=3D"font-size:12.8px">=C2=A0 device =
=3D pciid &gt;&gt; 16;</span></div><div><span style=3D"font-size:12.8px"><b=
r></span></div><div><span style=3D"font-size:12.8px">=C2=A0 if (vendor =3D=
=3D 0x8086 &amp;&amp; device =3D=3D 0x5ac0)</span></div><div><span style=3D=
"font-size:12.8px">=C2=A0 =C2=A0 {</span></div><div><span style=3D"font-siz=
e:12.8px">=C2=A0 =C2=A0 =C2=A0 struct grub_serial_port *port =3D &amp;ports=
[d-&gt;num_ports];</span></div><div><span style=3D"font-size:12.8px">=C2=A0=
 =C2=A0 =C2=A0 struct grub_serial_board *b =3D &amp;ports[d-&gt;num_ports].=
board;</span></div><div><span style=3D"font-size:12.8px"><br></span></div><=
div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 if (1)</span></di=
v><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_pr=
intf(&quot;Found Intel PCI UART\n&quot;);</span></div><div><span style=3D"f=
ont-size:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">=C2=
=A0 =C2=A0 =C2=A0 read_bars(dev, b);</span></div><div><span style=3D"font-s=
ize:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">=C2=A0 =
=C2=A0 =C2=A0 port-&gt;board.num_ports =3D 1;</span></div><div><span style=
=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 port-&gt;board.base_baud =3D 115=
200;</span></div><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0=
 port-&gt;board.port_offset =3D 0x200;</span></div><div><span style=3D"font=
-size:12.8px">=C2=A0 =C2=A0 =C2=A0 port-&gt;board.base_offset =3D 0x1000;</=
span></div><div><span style=3D"font-size:12.8px"><br></span></div><div><spa=
n style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 port-&gt;pcidev.bus =3D d=
ev.bus;</span></div><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=
=A0 port-&gt;pcidev.device =3D dev.device;</span></div><div><span style=3D"=
font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 port-&gt;pcidev.function =3D dev.fun=
ction;</span></div><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=
=A0 port-&gt;port_num =3D 0;</span></div><div><span style=3D"font-size:12.8=
px">=C2=A0 =C2=A0 =C2=A0 port-&gt;card =3D d-&gt;cards;</span></div><div><s=
pan style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 port-&gt;mmio_base =3D =
port-&gt;board.bars[0].base + port-&gt;board.base_offset +</span></div><div=
><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0port-&gt;port_num * port-&=
gt;board.port_offset;</span></div><div><span style=3D"font-size:12.8px">=C2=
=A0 =C2=A0 =C2=A0 d-&gt;num_ports +=3D 1;</span></div><div><span style=3D"f=
ont-size:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">=C2=
=A0 =C2=A0 =C2=A0 if (d-&gt;num_ports &gt;=3D GRUB_SERIAL_PCI_PORT_NUM)</sp=
an></div><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
return 0;</span></div><div><span style=3D"font-size:12.8px"><br></span></di=
v><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0 enable_mmio (d=
ev);</span></div><div><span style=3D"font-size:12.8px">=C2=A0 =C2=A0 =C2=A0=
 d-&gt;cards +=3D 1;</span></div><div><span style=3D"font-size:12.8px">=C2=
=A0 =C2=A0 }</span></div><div><span style=3D"font-size:12.8px"><br></span><=
/div><div><span style=3D"font-size:12.8px">=C2=A0 return 0;</span><br></div=
><div><span style=3D"font-size:12.8px">}</span></div><div style=3D"font-siz=
e:12.8px">-----------------</div></div><div><span style=3D"font-size:12.8px=
"><br></span></div></div><div class=3D"HOEnZb"><div class=3D"h5"><div class=
=3D"gmail_extra"><br><div class=3D"gmail_quote">On Fri, Mar 3, 2017 at 7:11=
 PM, Matthias Lange <span dir=3D"ltr">&lt;<a href=3D"mailto:matthias.lange@=
kernkonzept.com" target=3D"_blank">matthias.lange@kernkonzept.<wbr>com</a>&=
gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 =
0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi,<br>
<span><br>
On 03/03/2017 01:03 PM, Gailu Singh wrote:<br>
&gt; Sorry it took some time to boot board with Linux. Not sure how to<br>
&gt; determine correct Device ID, Vendor ID seems to be all 8086 on the oar=
d<br>
&gt;=C2=A0 My lspci -nn command output is<br>
&gt;<br>
&gt; root@localhost:~# lspci -nn<br>
<br>
</span>[...]<br>
<span><br>
&gt; 00:18.0 Signal processing controller [1180]: Intel Corporation Device<=
br>
&gt; [8086:5abc] (rev 0b)<br>
&gt; 00:18.1 Signal processing controller [1180]: Intel Corporation Device<=
br>
&gt; [8086:5abe] (rev 0b)<br>
&gt; 00:18.2 Signal processing controller [1180]: Intel Corporation Device<=
br>
&gt; [8086:5ac0] (rev 0b)<br>
&gt; 00:18.3 Signal processing controller [1180]: Intel Corporation Device<=
br>
&gt; [8086:5aee] (rev 0b)<br>
<br>
</span>These four devices are the HSUARTs (high speed UART). According to t=
he<br>
documentation they are 16550A compatible UARTs.<br>
<br>
[...]<br>
<br>
The patches I send to the mailing list do not support the Intel UARTs<br>
right now, because they only match for OXSemi IDs. One has to add a<br>
similar matching block to &#39;ns8250_pci_mmio_iter&#39; for the Intel UART=
s.<br>
<br>
First I need to have a look into the Linux driver to get more insights.<br>
If I am lucky we also might have a board with an Intel Quark SoC flying<br>
around in the office.<br>
<br>
Best,<br>
Matthias.<br>
<span><br>
&gt;<br>
&gt; In coreboot it initializes as<br>
&gt;<br>
&gt; uintptr_t uart_platform_base(int idx)<br>
&gt; {<br>
&gt; u8=C2=A0 =C2=A0 =C2=A0 *pcie;<br>
&gt; u32=C2=A0 =C2=A0 =C2=A0 tmp;<br>
&gt; idx=C2=A0 =3D idx &amp; 3;<br>
&gt; pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);<br>
&gt; tmp=C2=A0 =3D read32 (pcie + PCI_BASE_ADDRESS_0);<br>
&gt; if (tmp =3D=3D 0xFFFFFFFF) {<br>
&gt; /* the device might be hidden */<br>
&gt; return LPSS_UART_BASE_ADDRESS;<br>
&gt; } else {<br>
&gt; return (uintptr_t) (tmp &amp; 0xFFFFFFF0);<br>
&gt; }<br>
&gt; }<br>
&gt;<br>
&gt; #define PCIE_MMIO(Bus, Device, Function, Register ) \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0( (UINTN)CONFIG_MMCONF_BASE_AD=
DR<wbr>ESS + \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(UINTN)(Bus &lt;&lt; 20=
) + \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(UINTN)(Device &lt;&lt;=
 15) + \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(UINTN)(Function &lt;&l=
t; 12) + \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(UINTN)(Register) \<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0)<br>
&gt;<br>
&gt;<br>
&gt; #define PCH_DEV_SLOT_UART0x18<br>
&gt;<br>
&gt; There are 4 uarts (idx 0 to 3)<br>
&gt;<br>
&gt; Is above information sufficient to find the required information?<br>
&gt;<br>
&gt; On Wed, Mar 1, 2017 at 4:34 PM, Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com" target=3D"_blank">gailu96@gmail.com</a><br>
</span><span>&gt; &lt;mailto:<a href=3D"mailto:gailu96@gmail.com" target=3D=
"_blank">gailu96@gmail.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Build problem was due to not running ./configure. I=
 only did make<br>
&gt;=C2=A0 =C2=A0 =C2=A0clean and make. Build issue=C2=A0 is now resolved a=
fter running<br>
&gt;=C2=A0 =C2=A0 =C2=A0configure. Only cosmetic change in your patch.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0static void<br>
&gt;=C2=A0 =C2=A0 =C2=A0read_bars(grub_pci_device_t dev, struct grub_serial=
_board *board)<br>
&gt;=C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0for (unsigned bar =3D 0; bar &lt; NUM_BARS; =
++bar)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0changed to<br>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;=C2=A0 =C2=A0 =C2=A0static void<br>
&gt;=C2=A0 =C2=A0 =C2=A0read_bars(grub_pci_device_t dev, struct grub_serial=
_board *board)<br>
&gt;=C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned bar;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0for (bar =3D 0; bar &lt; NUM_BARS; ++bar)<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0I was getting error for C99 enforcement error durin=
g build(=E2=80=98for=E2=80=99<br>
&gt;=C2=A0 =C2=A0 =C2=A0loop initial declarations are only allowed in C99 m=
ode)<br>
&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0I will check PCI vendor ID and Device ID and get ba=
ck to you.<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0On Wed, Mar 1, 2017 at 4:27 PM, Matthias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"mailto:matthias.lange@kernkonzept.co=
m" target=3D"_blank">matthias.lange@kernkonzept.c<wbr>om</a><br>
</span><div><div class=3D"m_-1825281968855674633h5">&gt;=C2=A0 =C2=A0 =C2=
=A0&lt;mailto:<a href=3D"mailto:matthias.lange@kernkonzept.com" target=3D"_=
blank">matthias.lange@kernko<wbr>nzept.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0On 03/01/2017 11:32 AM, Gailu Singh w=
rote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; I checked coreboot where in the =
memory it is mapped and it seems to be<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; on PCIE. Relevant code from core=
boot. So I am hopeful that patch will work.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; ---------<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; uintptr_t uart_platform_base(int=
 idx)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; u8=C2=A0 =C2=A0 =C2=A0 *pcie;<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; u32=C2=A0 =C2=A0 =C2=A0 tmp;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; idx=C2=A0 =3D idx &amp; 3;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; pcie =3D (u8 *)PCIE_MMIO(0, PCH_=
DEV_SLOT_UART, idx, 0);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; tmp=C2=A0 =3D read32 (pcie + PCI=
_BASE_ADDRESS_0);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; if (tmp =3D=3D 0xFFFFFFFF) {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; /* the device might be hidden */=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; return LPSS_UART_BASE_ADDRESS;<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; } else {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; return (uintptr_t) (tmp &amp; 0x=
FFFFFFF0);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; }<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; }<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; ---------<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0This looks promising. Could you extra=
ct the PCI vendor and device ID<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0please? My current implementation cur=
rently only supports OXSemi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0chips.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 I applied the patches and =
run make clean followed by make but build<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; failed as follows<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; ------------------------<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; cat syminfo.lst | sort | gawk -f=
 ./genmoddep.awk &gt; moddep.lst || (rm -f<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; moddep.lst; exit 1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; grub_ns8250_pci_mmio_init in ser=
ial is not defined<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; make[3]: *** [moddep.lst] Error =
1<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; ------------------------<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Hmmm, grub_ns8250_pci_mmio_init is de=
fined in include/grub/serial.h.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Could you check that please? I failed=
 to reproduce your problem,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0maybe I<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0did something different?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(master checked out)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/tmp/grub $ /path/to/grub-src/configu=
re --with-platform=3Defi<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/tmp/grub $ make -j12 # success<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(applied my three patches)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/tmp/grub $ make clean<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/tmp/grub $ make -j12 # success<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Matthias.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; On Wed, Mar 1, 2017 at 3:27 PM, =
Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gail=
u96@gmail.com</a> &lt;mailto:<a href=3D"mailto:gailu96@gmail.com" target=3D=
"_blank">gailu96@gmail.com</a>&gt;<br>
</div></div><span>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; &lt;mailto:<a =
href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a> &=
lt;mailto:<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gm=
ail.com</a>&gt;&gt;&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0Sorry for typ=
o. I meant 8250 instead of 8050 in last email<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0On Wed, Mar 1=
, 2017 at 3:21 PM, Gailu Singh &lt;<a href=3D"mailto:gailu96@gmail.com" tar=
get=3D"_blank">gailu96@gmail.com</a> &lt;mailto:<a href=3D"mailto:gailu96@g=
mail.com" target=3D"_blank">gailu96@gmail.com</a>&gt;<br>
</span><span>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0=
&lt;mailto:<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@g=
mail.com</a> &lt;mailto:<a href=3D"mailto:gailu96@gmail.com" target=3D"_bla=
nk">gailu96@gmail.com</a>&gt;&gt;&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0My board is Intel Oxbohill CRB (Apollo lake). On my board UART<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0are not connected to PCI.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0I am using grub2 payload loaded by coreboot. UART works fine in<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0coreboot by using memory mapped 8050 driver<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0(<a href=3D"https://github.com/coreboot/coreboot/blob/master/src/drivers=
/uart/uart8250mem.c" rel=3D"noreferrer" target=3D"_blank">https://github.co=
m/coreboot/<wbr>coreboot/blob/master/src/drive<wbr>rs/uart/uart8250mem.c</a=
><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://github.com/cor=
eboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"noreferre=
r" target=3D"_blank">https://github.com/coreboot/<wbr>coreboot/blob/master/=
src/drive<wbr>rs/uart/uart8250mem.c</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;<a href=3D"https://github.com/co=
reboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"noreferr=
er" target=3D"_blank">https://github.com/coreboot/c<wbr>oreboot/blob/master=
/src/driver<wbr>s/uart/uart8250mem.c</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://github.com/cor=
eboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"noreferre=
r" target=3D"_blank">https://github.com/coreboot/<wbr>coreboot/blob/master/=
src/drive<wbr>rs/uart/uart8250mem.c</a>&gt;&gt;),<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0however when grub2 is loaded it refuses to recognize UART.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0&lt;<a href=3D"mailto:matthias.lange@kernkonzept.com" target=3D"_blank">=
matthias.lange@kernkonzept.c<wbr>om</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:matthias=
.lange@kernkonzept.com" target=3D"_blank">matthias.lange@kernko<wbr>nzept.c=
om</a>&gt;<br>
</span>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&lt;mailto:<a href=3D"mailto:matthias.lange@kernkonzept.com" targ=
et=3D"_blank">matthias.lange@kernko<wbr>nzept.com</a><br>
<span class=3D"m_-1825281968855674633im m_-1825281968855674633HOEnZb">&gt;=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:matthias.lan=
ge@kernkonzept.com" target=3D"_blank">matthias.lange@kernko<wbr>nzept.com</=
a>&gt;&gt;&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0Hi,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt; please test patches from Matthias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt; <a href=3D"https://lists.gnu.org/archive/html/grub-de=
vel/2017-02/msg00104.html" rel=3D"noreferrer" target=3D"_blank">https://lis=
ts.gnu.org/archive/<wbr>html/grub-devel/2017-02/msg001<wbr>04.html</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://lists.gnu.org/=
archive/html/grub-devel/2017-02/msg00104.html" rel=3D"noreferrer" target=3D=
"_blank">https://lists.gnu.org/archiv<wbr>e/html/grub-devel/2017-02/<wbr>ms=
g00104.html</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://lists.gnu.org/archive/html/grub-dev=
el/2017-02/msg00104.html" rel=3D"noreferrer" target=3D"_blank">https://list=
s.gnu.org/archiv<wbr>e/html/grub-devel/2017-02/<wbr>msg00104.html</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://lists.gnu.org/=
archive/html/grub-devel/2017-02/msg00104.html" rel=3D"noreferrer" target=3D=
"_blank">https://lists.gnu.org/archiv<wbr>e/html/grub-devel/2017-02/<wbr>ms=
g00104.html</a>&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt; On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"mailto:gailu96@gmail.c=
om" target=3D"_blank">gailu96@gmail.com</a> &lt;mailto:<a href=3D"mailto:ga=
ilu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt;<br>
</span><div class=3D"m_-1825281968855674633HOEnZb"><div class=3D"m_-1825281=
968855674633h5">&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D=
"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a> &lt;mail=
to:<a href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com=
</a>&gt;&gt;&gt; wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt; Hi Experts,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt; I am using GRUB2 on intel apollo lake board.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0This board does not have IO<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt; mapped uart instead it has 8250 memory mapped UAR=
T.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0Could you share some details about the board?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt; GRUB2 does not recognize memory mapped uart and<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gives error (&quot;serial port<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt; COM0 not found). There is a 8250 memory mapped<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0driver available in coreboot.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&gt;&gt; Is it possible to port that driver to Grub2?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0My patch set adds support for 8250 MMIO PCI cards.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Is the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0UART on your<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0board connected via PCI?<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0Best,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0Matthias.<br>
<br>
<br>
</div></div><span class=3D"m_-1825281968855674633HOEnZb"><font color=3D"#88=
8888">--<br>
Matthias Lange, <a href=3D"mailto:matthias.lange@kernkonzept.com" target=3D=
"_blank">matthias.lange@kernkonzept.com</a><wbr>, +49-351-41 888 614<br>
<br>
Kernkonzept GmbH.=C2=A0 Sitz: Dresden.=C2=A0 Amtsgericht Dresden, HRB 31129=
.<br>
Gesch=C3=A4ftsf=C3=BChrer: Dr.-Ing. Michael Hohmuth<br>
<br>
</font></span></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--001a114dfe76f77847054bba1bc5--

