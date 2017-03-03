Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cjlw3-0002DN-DH
	for mharc-grub-devel@gnu.org; Fri, 03 Mar 2017 07:03:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35436)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cjlvy-0002AY-Uu
	for grub-devel@gnu.org; Fri, 03 Mar 2017 07:03:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cjlvw-0006gH-6C
	for grub-devel@gnu.org; Fri, 03 Mar 2017 07:03:42 -0500
Received: from mail-ua0-x22b.google.com ([2607:f8b0:400c:c08::22b]:34657)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cjlvv-0006em-Ti
	for grub-devel@gnu.org; Fri, 03 Mar 2017 07:03:40 -0500
Received: by mail-ua0-x22b.google.com with SMTP id f54so111119279uaa.1
	for <grub-devel@gnu.org>; Fri, 03 Mar 2017 04:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=mHJvz39Ml3DrWrFE6oalcH+W0ibGmBAmFx3X5W1Gfoo=;
	b=qAb+a7m3tqwu+6xbEFu7DJxiWyCBo+fPcN+hCXYgT9YefPQrg3Wp364Qqru9BuPYoQ
	GiDfxJUxbB1yEdnl0QSjHwFTq75agDe3KlEFnLJAmie7TzCueUVAEXQOEV1+McrYOfCU
	YcIC2/nehJq+l6krTRSk8Xq2kWTRJRoklKgciHAQmjL09XfPVh4yGjsXLbcumGnuO1bd
	HFnWYVvh1NyMON/1yc4MoEH1J5a+yJbJMU0P8/nenS1h7uLDbBSSASturqGOJzFK63qB
	Dci8rm/DzMogLytlmXM0+nH4vsdAAWDz6Sy1wZCTG/ZpVUqUzyK7Uj8MvakPinB99iC2
	S8ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=mHJvz39Ml3DrWrFE6oalcH+W0ibGmBAmFx3X5W1Gfoo=;
	b=mSKoXRTd2TEQLF4LfR43tDZkvS1Tc8a9Yg8xC8JuLv91Pn0kQCYqD6tQPKIN+LBJOx
	/U0AXXVswEN00sGMcm1JpxKMS2Hy3tfcb1MZuezpo9kUpIhiQ7va5INaNZIi+MDnN7SI
	MhHa1wS9TPr9Pl2zEcM45B8bpK9/gVV60OnYQmsWWoerz8hFnfyQ/RW32O8w5MIpUS9f
	75Gbd7tQk0VqOk2ZuvtVD89PDlD+3sicxUHyy1onwt10IBWEpRC0uq+rlvEBOIivpMQN
	5AgN9+PcHnzh3YESvmQWISScLj/zza8JcS1jvwKlkkR3T6xzh/DnTwQFb8A3HCGQ+z86
	LGAw==
X-Gm-Message-State: AMke39l8gMuoGF1BidRqPCud+vCRHp1JgYNjwcBcHUDNp7d6uMfcMhbmruLdbqEQWHHz3Z8EFinnBEWv2y4QZQ==
X-Received: by 10.159.56.130 with SMTP id t2mr989434uaf.160.1488542617616;
	Fri, 03 Mar 2017 04:03:37 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Fri, 3 Mar 2017 04:03:37 -0800 (PST)
In-Reply-To: <CAOifn+0vhXeFDzyp5N8QDsBwMv8j_v++ZP+REhOspOsBKipipg@mail.gmail.com>
References: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
	<CAOifn+0ZbGJFgF916_kOLL-iRX5-Ca_49dR9hozPXoR5EBZWfw@mail.gmail.com>
	<CAA91j0UAK8ihK0hrHJsr8a+UQ78Ri6XgKHyvWu+6NrQgCF_zCA@mail.gmail.com>
	<947f7550-489b-0d54-dd43-422f01fdc7c6@kernkonzept.com>
	<CAOifn+0Uo4ynFES0D+MCzSRhd0r65Ovhp=DCEUTn7h3_UOCiyg@mail.gmail.com>
	<CAOifn+3x-pSgR0Li+FpbNg0w9pNE69q=9SAmK4eDY4RSu10=bw@mail.gmail.com>
	<CAOifn+0tYkNd13oeDdJQye0d1chSd3p2mCprCQ8PXEmd6AQoZQ@mail.gmail.com>
	<666bf4a9-4f91-985e-d526-3df19cba3697@kernkonzept.com>
	<CAOifn+0vhXeFDzyp5N8QDsBwMv8j_v++ZP+REhOspOsBKipipg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Fri, 3 Mar 2017 17:33:37 +0530
Message-ID: <CAOifn+0UU6BcmOF4ib9WprXPA=yC1xn-peYFdOHuTbE4AbtOfg@mail.gmail.com>
Subject: Re: 8250 memory mapped UART
To: Matthias Lange <matthias.lange@kernkonzept.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045e6484f4c9bf0549d255fc
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::22b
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
X-List-Received-Date: Fri, 03 Mar 2017 12:03:45 -0000

--f403045e6484f4c9bf0549d255fc
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Sorry it took some time to boot board with Linux. Not sure how to determine
correct Device ID, Vendor ID seems to be all 8086 on the oard  My lspci -nn
command output is

root@localhost:~# lspci -nn
00:00.0 Host bridge [0600]: Intel Corporation Device [8086:5af0] (rev 0b)
00:00.1 Signal processing controller [1180]: Intel Corporation Device
[8086:5a8c] (rev 0b)
00:02.0 VGA compatible controller [0300]: Intel Corporation Device
[8086:5a84] (rev 0b)
00:0e.0 Audio device [0403]: Intel Corporation Device [8086:5a98] (rev 0b)
00:0f.0 Communication controller [0780]: Intel Corporation Device
[8086:5a9a] (rev 0b)
00:11.0 Unclassified device [0050]: Intel Corporation Device [8086:5aa2]
(rev 0b)
00:12.0 SATA controller [0106]: Intel Corporation Device [8086:5ae3] (rev
0b)
00:13.0 PCI bridge [0604]: Intel Corporation Device [8086:5ad8] (rev fb)
00:13.2 PCI bridge [0604]: Intel Corporation Device [8086:5ada] (rev fb)
00:13.3 PCI bridge [0604]: Intel Corporation Device [8086:5adb] (rev fb)
00:14.0 PCI bridge [0604]: Intel Corporation Device [8086:5ad6] (rev fb)
00:14.1 PCI bridge [0604]: Intel Corporation Device [8086:5ad7] (rev fb)
00:15.0 USB controller [0c03]: Intel Corporation Device [8086:5aa8] (rev 0b=
)
00:15.1 USB controller [0c03]: Intel Corporation Device [8086:5aaa] (rev 0b=
)
00:16.0 Signal processing controller [1180]: Intel Corporation Device
[8086:5aac] (rev 0b)
00:16.1 Signal processing controller [1180]: Intel Corporation Device
[8086:5aae] (rev 0b)
00:16.2 Signal processing controller [1180]: Intel Corporation Device
[8086:5ab0] (rev 0b)
00:16.3 Signal processing controller [1180]: Intel Corporation Device
[8086:5ab2] (rev 0b)
00:17.0 Signal processing controller [1180]: Intel Corporation Device
[8086:5ab4] (rev 0b)
00:17.1 Signal processing controller [1180]: Intel Corporation Device
[8086:5ab6] (rev 0b)
00:17.2 Signal processing controller [1180]: Intel Corporation Device
[8086:5ab8] (rev 0b)
00:17.3 Signal processing controller [1180]: Intel Corporation Device
[8086:5aba] (rev 0b)
00:18.0 Signal processing controller [1180]: Intel Corporation Device
[8086:5abc] (rev 0b)
00:18.1 Signal processing controller [1180]: Intel Corporation Device
[8086:5abe] (rev 0b)
00:18.2 Signal processing controller [1180]: Intel Corporation Device
[8086:5ac0] (rev 0b)
00:18.3 Signal processing controller [1180]: Intel Corporation Device
[8086:5aee] (rev 0b)
00:19.0 Signal processing controller [1180]: Intel Corporation Device
[8086:5ac2] (rev 0b)
00:19.1 Signal processing controller [1180]: Intel Corporation Device
[8086:5ac4] (rev 0b)
00:19.2 Signal processing controller [1180]: Intel Corporation Device
[8086:5ac6] (rev 0b)
00:1b.0 SD Host controller [0805]: Intel Corporation Device [8086:5aca]
(rev 0b)
00:1c.0 SD Host controller [0805]: Intel Corporation Device [8086:5acc]
(rev 0b)
00:1e.0 SD Host controller [0805]: Intel Corporation Device [8086:5ad0]
(rev 0b)
00:1f.0 ISA bridge [0601]: Intel Corporation Device [8086:5ae8] (rev 0b)
00:1f.1 SMBus [0c05]: Intel Corporation Device [8086:5ad4] (rev 0b)
02:00.0 Ethernet controller [0200]: Intel Corporation I210 Gigabit Network
Connection [8086:157b] (rev 03)
root@localhost:~#

In coreboot it initializes as

uintptr_t uart_platform_base(int idx)
{
u8      *pcie;
u32      tmp;
idx  =3D idx & 3;
pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);
tmp  =3D read32 (pcie + PCI_BASE_ADDRESS_0);
if (tmp =3D=3D 0xFFFFFFFF) {
/* the device might be hidden */
return LPSS_UART_BASE_ADDRESS;
} else {
return (uintptr_t) (tmp & 0xFFFFFFF0);
}
}

#define PCIE_MMIO(Bus, Device, Function, Register ) \
          ( (UINTN)CONFIG_MMCONF_BASE_ADDRESS + \
            (UINTN)(Bus << 20) + \
            (UINTN)(Device << 15) + \
            (UINTN)(Function << 12) + \
            (UINTN)(Register) \
          )


#define PCH_DEV_SLOT_UART 0x18

There are 4 uarts (idx 0 to 3)

Is above information sufficient to find the required information?

On Wed, Mar 1, 2017 at 4:34 PM, Gailu Singh <gailu96@gmail.com> wrote:

> Build problem was due to not running ./configure. I only did make clean
> and make. Build issue  is now resolved after running configure. Only
> cosmetic change in your patch.
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> static void
> read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
> {
>   for (unsigned bar =3D 0; bar < NUM_BARS; ++bar)
>
> changed to
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> static void
> read_bars(grub_pci_device_t dev, struct grub_serial_board *board)
> {
>   unsigned bar;
>
>   for (bar =3D 0; bar < NUM_BARS; ++bar)
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>
> I was getting error for C99 enforcement error during build(=E2=80=98for=
=E2=80=99 loop
> initial declarations are only allowed in C99 mode)
>
>
> I will check PCI vendor ID and Device ID and get back to you.
>
>
>
> On Wed, Mar 1, 2017 at 4:27 PM, Matthias Lange <
> matthias.lange@kernkonzept.com> wrote:
>
>> On 03/01/2017 11:32 AM, Gailu Singh wrote:
>> > I checked coreboot where in the memory it is mapped and it seems to be
>> > on PCIE. Relevant code from coreboot. So I am hopeful that patch will
>> work.
>> > ---------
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
>> > ---------
>>
>> This looks promising. Could you extract the PCI vendor and device ID
>> please? My current implementation currently only supports OXSemi chips.
>>
>> >  I applied the patches and run make clean followed by make but build
>> > failed as follows
>> > ------------------------
>> > cat syminfo.lst | sort | gawk -f ./genmoddep.awk > moddep.lst || (rm -=
f
>> > moddep.lst; exit 1)
>> > grub_ns8250_pci_mmio_init in serial is not defined
>> > make[3]: *** [moddep.lst] Error 1
>> > ------------------------
>>
>> Hmmm, grub_ns8250_pci_mmio_init is defined in include/grub/serial.h.
>> Could you check that please? I failed to reproduce your problem, maybe I
>> did something different?
>>
>> (master checked out)
>> /tmp/grub $ /path/to/grub-src/configure --with-platform=3Defi
>> /tmp/grub $ make -j12 # success
>> (applied my three patches)
>> /tmp/grub $ make clean
>> /tmp/grub $ make -j12 # success
>>
>> Matthias.
>>
>> > On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh <gailu96@gmail.com
>> > <mailto:gailu96@gmail.com>> wrote:
>> >
>> >     Sorry for typo. I meant 8250 instead of 8050 in last email
>> >
>> >     On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh <gailu96@gmail.com
>> >     <mailto:gailu96@gmail.com>> wrote:
>> >
>> >         My board is Intel Oxbohill CRB (Apollo lake). On my board UART
>> >         are not connected to PCI.
>> >
>> >         I am using grub2 payload loaded by coreboot. UART works fine i=
n
>> >         coreboot by using memory mapped 8050 driver
>> >         (https://github.com/coreboot/coreboot/blob/master/src/drive
>> rs/uart/uart8250mem.c
>> >         <https://github.com/coreboot/coreboot/blob/master/src/drive
>> rs/uart/uart8250mem.c>),
>> >         however when grub2 is loaded it refuses to recognize UART.
>> >
>> >
>> >
>> >         On Wed, Mar 1, 2017 at 3:08 PM, Matthias Lange
>> >         <matthias.lange@kernkonzept.com
>> >         <mailto:matthias.lange@kernkonzept.com>> wrote:
>> >
>> >             Hi,
>> >
>> >             On 03/01/2017 08:00 AM, Andrei Borzenkov wrote:
>> >             > please test patches from Matthias Lange
>> >             >
>> >             > https://lists.gnu.org/archive/
>> html/grub-devel/2017-02/msg00104.html
>> >             <https://lists.gnu.org/archive/html/grub-devel/2017-02/
>> msg00104.html>
>> >             >
>> >             >
>> >             > On Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh <
>> gailu96@gmail.com <mailto:gailu96@gmail.com>> wrote:
>> >             >> Hi Experts,
>> >             >>
>> >             >> I am using GRUB2 on intel apollo lake board. This board
>> does not have IO
>> >             >> mapped uart instead it has 8250 memory mapped UART.
>> >
>> >             Could you share some details about the board?
>> >
>> >             >> GRUB2 does not recognize memory mapped uart and gives
>> error ("serial port
>> >             >> COM0 not found). There is a 8250 memory mapped driver
>> available in coreboot.
>> >             >> Is it possible to port that driver to Grub2?
>> >
>> >             My patch set adds support for 8250 MMIO PCI cards. Is the
>> >             UART on your
>> >             board connected via PCI?
>> >
>> >             Best,
>> >             Matthias.
>>
>
>

--f403045e6484f4c9bf0549d255fc
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Sorry it took some time to boot board with Linux. Not sure=
 how to determine correct Device ID, Vendor ID seems to be all 8086 on the =
oard =C2=A0My lspci -nn command output is<div><br></div><div><div><div>root=
@localhost:~# lspci -nn</div><div>00:00.0 Host bridge [0600]: Intel Corpora=
tion Device [8086:5af0] (rev 0b)</div><div>00:00.1 Signal processing contro=
ller [1180]: Intel Corporation Device [8086:5a8c] (rev 0b)</div><div>00:02.=
0 VGA compatible controller [0300]: Intel Corporation Device [8086:5a84] (r=
ev 0b)</div><div>00:0e.0 Audio device [0403]: Intel Corporation Device [808=
6:5a98] (rev 0b)</div><div>00:0f.0 Communication controller [0780]: Intel C=
orporation Device [8086:5a9a] (rev 0b)</div><div>00:11.0 Unclassified devic=
e [0050]: Intel Corporation Device [8086:5aa2] (rev 0b)</div><div>00:12.0 S=
ATA controller [0106]: Intel Corporation Device [8086:5ae3] (rev 0b)</div><=
div>00:13.0 PCI bridge [0604]: Intel Corporation Device [8086:5ad8] (rev fb=
)</div><div>00:13.2 PCI bridge [0604]: Intel Corporation Device [8086:5ada]=
 (rev fb)</div><div>00:13.3 PCI bridge [0604]: Intel Corporation Device [80=
86:5adb] (rev fb)</div><div>00:14.0 PCI bridge [0604]: Intel Corporation De=
vice [8086:5ad6] (rev fb)</div><div>00:14.1 PCI bridge [0604]: Intel Corpor=
ation Device [8086:5ad7] (rev fb)</div><div>00:15.0 USB controller [0c03]: =
Intel Corporation Device [8086:5aa8] (rev 0b)</div><div>00:15.1 USB control=
ler [0c03]: Intel Corporation Device [8086:5aaa] (rev 0b)</div><div>00:16.0=
 Signal processing controller [1180]: Intel Corporation Device [8086:5aac] =
(rev 0b)</div><div>00:16.1 Signal processing controller [1180]: Intel Corpo=
ration Device [8086:5aae] (rev 0b)</div><div>00:16.2 Signal processing cont=
roller [1180]: Intel Corporation Device [8086:5ab0] (rev 0b)</div><div>00:1=
6.3 Signal processing controller [1180]: Intel Corporation Device [8086:5ab=
2] (rev 0b)</div><div>00:17.0 Signal processing controller [1180]: Intel Co=
rporation Device [8086:5ab4] (rev 0b)</div><div>00:17.1 Signal processing c=
ontroller [1180]: Intel Corporation Device [8086:5ab6] (rev 0b)</div><div>0=
0:17.2 Signal processing controller [1180]: Intel Corporation Device [8086:=
5ab8] (rev 0b)</div><div>00:17.3 Signal processing controller [1180]: Intel=
 Corporation Device [8086:5aba] (rev 0b)</div><div>00:18.0 Signal processin=
g controller [1180]: Intel Corporation Device [8086:5abc] (rev 0b)</div><di=
v>00:18.1 Signal processing controller [1180]: Intel Corporation Device [80=
86:5abe] (rev 0b)</div><div>00:18.2 Signal processing controller [1180]: In=
tel Corporation Device [8086:5ac0] (rev 0b)</div><div>00:18.3 Signal proces=
sing controller [1180]: Intel Corporation Device [8086:5aee] (rev 0b)</div>=
<div>00:19.0 Signal processing controller [1180]: Intel Corporation Device =
[8086:5ac2] (rev 0b)</div><div>00:19.1 Signal processing controller [1180]:=
 Intel Corporation Device [8086:5ac4] (rev 0b)</div><div>00:19.2 Signal pro=
cessing controller [1180]: Intel Corporation Device [8086:5ac6] (rev 0b)</d=
iv><div>00:1b.0 SD Host controller [0805]: Intel Corporation Device [8086:5=
aca] (rev 0b)</div><div>00:1c.0 SD Host controller [0805]: Intel Corporatio=
n Device [8086:5acc] (rev 0b)</div><div>00:1e.0 SD Host controller [0805]: =
Intel Corporation Device [8086:5ad0] (rev 0b)</div><div>00:1f.0 ISA bridge =
[0601]: Intel Corporation Device [8086:5ae8] (rev 0b)</div><div>00:1f.1 SMB=
us [0c05]: Intel Corporation Device [8086:5ad4] (rev 0b)</div><div>02:00.0 =
Ethernet controller [0200]: Intel Corporation I210 Gigabit Network Connecti=
on [8086:157b] (rev 03)</div><div>root@localhost:~#</div></div></div><div><=
br></div><div>In coreboot it initializes as</div><div><br></div><div><div>u=
intptr_t uart_platform_base(int idx)</div><div>{</div><div><span class=3D"g=
mail-Apple-tab-span" style=3D"white-space:pre">	</span>u8 =C2=A0 =C2=A0 =C2=
=A0*pcie;</div><div><span class=3D"gmail-Apple-tab-span" style=3D"white-spa=
ce:pre">	</span>u32 =C2=A0 =C2=A0 =C2=A0tmp;</div><div><span class=3D"gmail=
-Apple-tab-span" style=3D"white-space:pre">		</span></div><div><span class=
=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>idx =C2=A0=3D i=
dx &amp; 3;</div><div><span class=3D"gmail-Apple-tab-span" style=3D"white-s=
pace:pre">	</span>pcie =3D (u8 *)PCIE_MMIO(0, PCH_DEV_SLOT_UART, idx, 0);<s=
pan class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span></div>=
<div><span class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span=
>tmp =C2=A0=3D read32 (pcie + PCI_BASE_ADDRESS_0);</div><div><span class=3D=
"gmail-Apple-tab-span" style=3D"white-space:pre">		</span></div><div><span =
class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">	</span>if (tmp =
=3D=3D 0xFFFFFFFF) {</div><div><span class=3D"gmail-Apple-tab-span" style=
=3D"white-space:pre">		</span>/* the device might be hidden */</div><div><s=
pan class=3D"gmail-Apple-tab-span" style=3D"white-space:pre">		</span>retur=
n LPSS_UART_BASE_ADDRESS;</div><div><span class=3D"gmail-Apple-tab-span" st=
yle=3D"white-space:pre">	</span>} else {</div><div><span class=3D"gmail-App=
le-tab-span" style=3D"white-space:pre">		</span>return (uintptr_t) (tmp &am=
p; 0xFFFFFFF0);</div><div><span class=3D"gmail-Apple-tab-span" style=3D"whi=
te-space:pre">	</span>}<span class=3D"gmail-Apple-tab-span" style=3D"white-=
space:pre">	</span></div><div>}<span class=3D"gmail-Apple-tab-span" style=
=3D"white-space:pre">	</span>=C2=A0</div></div><div><br></div><div><div>#de=
fine PCIE_MMIO(Bus, Device, Function, Register ) \</div><div>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 ( (UINTN)CONFIG_MMCONF_BASE_ADDRESS + \</div><div>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (UINTN)(Bus &lt;&lt; 20) + \</div><d=
iv>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (UINTN)(Device &lt;&lt; 15) + =
\</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (UINTN)(Function &lt;=
&lt; 12) + \</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (UINTN)(Re=
gister) \</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 )</div></div><div><b=
r></div><div><br></div><div>#define PCH_DEV_SLOT_UART<span class=3D"gmail-A=
pple-tab-span" style=3D"white-space:pre">	</span>0x18<br></div><div><br></d=
iv><div>There are 4 uarts (idx 0 to 3)</div><div><br></div><div>Is above in=
formation sufficient to find the required information?</div></div><div clas=
s=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, Mar 1, 2017 at 4:3=
4 PM, Gailu Singh <span dir=3D"ltr">&lt;<a href=3D"mailto:gailu96@gmail.com=
" target=3D"_blank">gailu96@gmail.com</a>&gt;</span> wrote:<br><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex"><div dir=3D"ltr">Build problem was due to not running ./=
configure. I only did make clean and make. Build issue =C2=A0is now resolve=
d after running configure. Only cosmetic change in your patch.<div><br></di=
v><div>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div><div>static void</=
div><div>read_bars(grub_pci_device_t dev, struct grub_serial_board *board)<=
/div><div>{</div><div>=C2=A0 for (unsigned=C2=A0bar =3D 0; bar &lt; NUM_BAR=
S; ++bar)<br></div><div></div></div><div><br></div><div>changed to=C2=A0</d=
iv><div>=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D</div><div><div>static void<=
/div><div>read_bars(grub_pci_device_t dev, struct grub_serial_board *board)=
</div><div>{</div><div>=C2=A0 unsigned bar;</div><div><br></div><div>=C2=A0=
 for (bar =3D 0; bar &lt; NUM_BARS; ++bar)</div><div>=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D</div><div><br></div><div>I was getting error for C99 enforc=
ement error during build(=E2=80=98for=E2=80=99 loop initial declarations ar=
e only allowed in C99 mode)</div><div><br></div><div><br></div><div>I will =
check PCI vendor ID and Device ID and get back to you.</div><div><br></div>=
<div><br></div></div></div><div class=3D"HOEnZb"><div class=3D"h5"><div cla=
ss=3D"gmail_extra"><br><div class=3D"gmail_quote">On Wed, Mar 1, 2017 at 4:=
27 PM, Matthias Lange <span dir=3D"ltr">&lt;<a href=3D"mailto:matthias.lang=
e@kernkonzept.com" target=3D"_blank">matthias.lange@kernkonzept.<wbr>com</a=
>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 =
0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span>On 03/01/2017 1=
1:32 AM, Gailu Singh wrote:<br>
&gt; I checked coreboot where in the memory it is mapped and it seems to be=
<br>
&gt; on PCIE. Relevant code from coreboot. So I am hopeful that patch will =
work.<br>
&gt; ---------<br>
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
&gt; ---------<br>
<br>
</span>This looks promising. Could you extract the PCI vendor and device ID=
<br>
please? My current implementation currently only supports OXSemi chips.<br>
<span><br>
&gt;=C2=A0 I applied the patches and run make clean followed by make but bu=
ild<br>
&gt; failed as follows<br>
&gt; ------------------------<br>
&gt; cat syminfo.lst | sort | gawk -f ./genmoddep.awk &gt; moddep.lst || (r=
m -f<br>
&gt; moddep.lst; exit 1)<br>
&gt; grub_ns8250_pci_mmio_init in serial is not defined<br>
&gt; make[3]: *** [moddep.lst] Error 1<br>
&gt; ------------------------<br>
<br>
</span>Hmmm, grub_ns8250_pci_mmio_init is defined in include/grub/serial.h.=
<br>
Could you check that please? I failed to reproduce your problem, maybe I<br=
>
did something different?<br>
<br>
(master checked out)<br>
/tmp/grub $ /path/to/grub-src/configure --with-platform=3Defi<br>
/tmp/grub $ make -j12 # success<br>
(applied my three patches)<br>
/tmp/grub $ make clean<br>
/tmp/grub $ make -j12 # success<br>
<br>
Matthias.<br>
<span><br>
&gt; On Wed, Mar 1, 2017 at 3:27 PM, Gailu Singh &lt;<a href=3D"mailto:gail=
u96@gmail.com" target=3D"_blank">gailu96@gmail.com</a><br>
</span><span>&gt; &lt;mailto:<a href=3D"mailto:gailu96@gmail.com" target=3D=
"_blank">gailu96@gmail.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0Sorry for typo. I meant 8250 instead of 8050 in las=
t email<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0On Wed, Mar 1, 2017 at 3:21 PM, Gailu Singh &lt;<a =
href=3D"mailto:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a><b=
r>
</span><span>&gt;=C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:gailu96@g=
mail.com" target=3D"_blank">gailu96@gmail.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0My board is Intel Oxbohill CRB (Apoll=
o lake). On my board UART<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0are not connected to PCI.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0I am using grub2 payload loaded by co=
reboot. UART works fine in<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0coreboot by using memory mapped 8050 =
driver<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(<a href=3D"https://github.com/corebo=
ot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"noreferrer" =
target=3D"_blank">https://github.com/coreboot/<wbr>coreboot/blob/master/src=
/drive<wbr>rs/uart/uart8250mem.c</a><br>
</span>&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://github.=
com/coreboot/coreboot/blob/master/src/drivers/uart/uart8250mem.c" rel=3D"no=
referrer" target=3D"_blank">https://github.com/coreboot/<wbr>coreboot/blob/=
master/src/drive<wbr>rs/uart/uart8250mem.c</a>&gt;),<br>
<span class=3D"m_-5930726204400679705im m_-5930726204400679705HOEnZb">&gt;=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0however when grub2 is loaded it refuses t=
o recognize UART.<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0On Wed, Mar 1, 2017 at 3:08 PM, Matth=
ias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"mailto:matthias.lange@=
kernkonzept.com" target=3D"_blank">matthias.lange@kernkonzept.c<wbr>om</a><=
br>
</span><span class=3D"m_-5930726204400679705im m_-5930726204400679705HOEnZb=
">&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;mailto:<a href=3D"mailto:matthi=
as.lange@kernkonzept.com" target=3D"_blank">matthias.lange@kernko<wbr>nzept=
.com</a>&gt;&gt; wrote:<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Hi,<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0On 03/01/2017 08:00 AM,=
 Andrei Borzenkov wrote:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; please test patche=
s from Matthias Lange<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; <a href=3D"https:/=
/lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/archive/<wbr>html/grub-devel/=
2017-02/msg001<wbr>04.html</a><br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;<a href=3D"https://=
lists.gnu.org/archive/html/grub-devel/2017-02/msg00104.html" rel=3D"norefer=
rer" target=3D"_blank">https://lists.gnu.org/archiv<wbr>e/html/grub-devel/2=
017-02/<wbr>msg00104.html</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;<br>
</span><div class=3D"m_-5930726204400679705HOEnZb"><div class=3D"m_-5930726=
204400679705h5">&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt; On=
 Wed, Mar 1, 2017 at 9:15 AM, Gailu Singh &lt;<a href=3D"mailto:gailu96@gma=
il.com" target=3D"_blank">gailu96@gmail.com</a> &lt;mailto:<a href=3D"mailt=
o:gailu96@gmail.com" target=3D"_blank">gailu96@gmail.com</a>&gt;&gt; wrote:=
<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; Hi Experts,<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; I am using GRU=
B2 on intel apollo lake board. This board does not have IO<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; mapped uart in=
stead it has 8250 memory mapped UART.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Could you share some de=
tails about the board?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; GRUB2 does not=
 recognize memory mapped uart and gives error (&quot;serial port<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; COM0 not found=
). There is a 8250 memory mapped driver available in coreboot.<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; Is it possible=
 to port that driver to Grub2?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0My patch set adds suppo=
rt for 8250 MMIO PCI cards. Is the<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0UART on your<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0board connected via PCI=
?<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Best,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Matthias.<br>
</div></div></blockquote></div><br></div>
</div></div></blockquote></div><br></div>

--f403045e6484f4c9bf0549d255fc--

