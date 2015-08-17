Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZRfOA-0008QI-Eh
	for mharc-grub-devel@gnu.org; Tue, 18 Aug 2015 07:49:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37519)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1ZRSAQ-0005Cl-04
	for grub-devel@gnu.org; Mon, 17 Aug 2015 17:42:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1ZRSAF-0001UU-GT
	for grub-devel@gnu.org; Mon, 17 Aug 2015 17:42:05 -0400
Received: from mail.gw90.de ([188.40.100.199]:36282)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <paulepanter@users.sourceforge.net>)
	id 1ZRSAE-0001Tq-T1
	for grub-devel@gnu.org; Mon, 17 Aug 2015 17:41:55 -0400
Received: from p5de41b97.dip0.t-ipconnect.de ([93.228.27.151] helo=mattotaupa)
	by mail.gw90.de with esmtpsa (TLS1.2:RSA_AES_128_CBC_SHA1:128)
	(Exim 4.80) (envelope-from <paulepanter@users.sourceforge.net>)
	id 1ZRSA9-0007aZ-Aw
	for grub-devel@gnu.org; Mon, 17 Aug 2015 21:41:49 +0000
Message-ID: <1439847705.3248.24.camel@users.sourceforge.net>
Subject: Keyboard not working with QEMU and coreboot and GRUB payload
From: Paul Menzel <paulepanter@users.sourceforge.net>
To: grub-devel@gnu.org
Date: Mon, 17 Aug 2015 23:41:45 +0200
Content-Type: multipart/signed; micalg="pgp-sha1";
	protocol="application/pgp-signature"; 
	boundary="=-jEIew97vaHwtBPXaFCsg"
X-Mailer: Evolution 3.16.3-1 
Mime-Version: 1.0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 188.40.100.199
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
X-List-Received-Date: Tue, 18 Aug 2015 11:49:07 -0000


--=-jEIew97vaHwtBPXaFCsg
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear GRUB folks,


just a note that using QEMU with coreboot and GRUB payload, I am unable
to enter anything.

Using libpayload based payloads, the keyboard works, so I think it=E2=80=99=
s
GRUB related.


Thanks,

Paul


$ qemu-system-i386 -M q35 -bios 20150808--coreboot-qemu-q35-with-grub.rom -=
serial stdio
QEMU debugcon not found [port 0x402]


coreboot-4.1-190-g6de27da Sat Aug  8 10:06:32 UTC 2015 romstage starting...
CBMEM:
IMD: root @ 07fff000 254 entries.
IMD: root @ 07ffec00 62 entries.
CBFS provider active.
CBFS @ 0 size 3fcc0
CBFS: Locating 'fallback/ramstage'
CBFS: Found @ offset 5040 size b888
'fallback/ramstage' located at offset: 5078 size: b888
QEMU debugcon not found [port 0x402]


coreboot-4.1-190-g6de27da Sat Aug  8 10:06:32 UTC 2015 ramstage starting...
Moving GDT to 07ffe8c0...ok
Initializing i82801ix southbridge...
Enumerating buses...
Show all devs... Before device enumeration.
Root Device: enabled 1
CPU_CLUSTER: 0: enabled 1
APIC: 00: enabled 1
DOMAIN: 0000: enabled 1
PCI: 00:00.0: enabled 1
PCI: 00:1f.0: enabled 1
PCI: 00:1f.2: enabled 1
PCI: 00:1f.3: enabled 1
PCI: 00:1a.0: enabled 1
PCI: 00:1a.1: enabled 1
PCI: 00:1a.2: enabled 1
PCI: 00:1a.7: enabled 1
PCI: 00:1b.0: enabled 1
PCI: 00:1c.0: enabled 1
PCI: 00:1c.1: enabled 1
PCI: 00:1c.2: enabled 1
PCI: 00:1c.3: enabled 1
PCI: 00:1c.4: enabled 1
PCI: 00:1c.5: enabled 1
PCI: 00:1d.0: enabled 1
PCI: 00:1d.1: enabled 1
PCI: 00:1d.2: enabled 1
PCI: 00:1d.7: enabled 1
PCI: 00:19.0: enabled 0
PCI: 00:1f.5: enabled 0
PCI: 00:1f.6: enabled 0
Compare with tree...
Root Device: enabled 1
 CPU_CLUSTER: 0: enabled 1
  APIC: 00: enabled 1
 DOMAIN: 0000: enabled 1
  PCI: 00:00.0: enabled 1
  PCI: 00:1f.0: enabled 1
  PCI: 00:1f.2: enabled 1
  PCI: 00:1f.3: enabled 1
  PCI: 00:1a.0: enabled 1
  PCI: 00:1a.1: enabled 1
  PCI: 00:1a.2: enabled 1
  PCI: 00:1a.7: enabled 1
  PCI: 00:1b.0: enabled 1
  PCI: 00:1c.0: enabled 1
  PCI: 00:1c.1: enabled 1
  PCI: 00:1c.2: enabled 1
  PCI: 00:1c.3: enabled 1
  PCI: 00:1c.4: enabled 1
  PCI: 00:1c.5: enabled 1
  PCI: 00:1d.0: enabled 1
  PCI: 00:1d.1: enabled 1
  PCI: 00:1d.2: enabled 1
  PCI: 00:1d.7: enabled 1
  PCI: 00:19.0: enabled 0
  PCI: 00:1f.5: enabled 0
  PCI: 00:1f.6: enabled 0
Root Device scanning...
root_dev_scan_bus for Root Device
CPU_CLUSTER: 0 enabled
DOMAIN: 0000 enabled
CPU_CLUSTER: 0 scanning...
QEMU: firmware config interface detected
QEMU: max_cpus is 1
CPU: APIC: 00 enabled
DOMAIN: 0000 scanning...
PCI: pci_scan_bus for bus 00
PCI: 00:00.0 [8086/29c0] ops
PCI: 00:00.0 [8086/29c0] enabled
PCI: 00:01.0 [1234/1111] ops
PCI: 00:01.0 [1234/1111] enabled
PCI: 00:02.0 [8086/100e] enabled
PCI: Static device PCI: 00:1a.0 not found, disabling it.
PCI: Static device PCI: 00:1a.1 not found, disabling it.
PCI: Static device PCI: 00:1a.2 not found, disabling it.
PCI: Static device PCI: 00:1a.7 not found, disabling it.
PCI: Static device PCI: 00:1b.0 not found, disabling it.
PCI: Static device PCI: 00:1c.0 not found, disabling it.
PCI: Static device PCI: 00:1c.1 not found, disabling it.
PCI: Static device PCI: 00:1c.2 not found, disabling it.
PCI: Static device PCI: 00:1c.3 not found, disabling it.
PCI: Static device PCI: 00:1c.4 not found, disabling it.
PCI: Static device PCI: 00:1c.5 not found, disabling it.
PCI: Static device PCI: 00:1d.0 not found, disabling it.
PCI: Static device PCI: 00:1d.1 not found, disabling it.
PCI: Static device PCI: 00:1d.2 not found, disabling it.
PCI: Static device PCI: 00:1d.7 not found, disabling it.
PCI: 00:1f.0 [8086/0000] bus ops
PCI: 00:1f.0 [8086/2918] enabled
PCI: 00:1f.2 [8086/0000] ops
PCI: 00:1f.2 [8086/2922] enabled
PCI: 00:1f.3 [8086/0000] bus ops
PCI: 00:1f.3 [8086/2930] enabled
PCI: 00:1f.0 scanning...
scan_lpc_bus for PCI: 00:1f.0
scan_lpc_bus for PCI: 00:1f.0 done
PCI: 00:1f.3 scanning...
scan_smbus for PCI: 00:1f.3
scan_smbus for PCI: 00:1f.3 done
root_dev_scan_bus for Root Device done
done
found VGA at PCI: 00:01.0
Setting up VGA for PCI: 00:01.0
Setting PCI_BRIDGE_CTL_VGA for bridge DOMAIN: 0000
Setting PCI_BRIDGE_CTL_VGA for bridge Root Device
Allocating resources...
Reading resources...
Root Device read_resources bus 0 link: 0
CPU_CLUSTER: 0 read_resources bus 0 link: 0
APIC: 00 missing read_resources
CPU_CLUSTER: 0 read_resources bus 0 link: 0 done
QEMU: 10 files in fw_cfg
QEMU:     etc/boot-fail-wait [size=3D4]
QEMU:     etc/smbios/smbios-tables [size=3D308]
QEMU:     etc/smbios/smbios-anchor [size=3D31]
QEMU:     etc/e820 [size=3D20]
QEMU:     genroms/kvmvapic.bin [size=3D9216]
QEMU:     etc/acpi/tables [size=3D131072]
QEMU:     etc/table-loader [size=3D4096]
QEMU:     etc/tpm/log [size=3D0]
QEMU:     etc/acpi/rsdp [size=3D36]
QEMU:     bootorder [size=3D0]
QEMU: e820/ram: 0x00000000 +0x08000000
QEMU: reserve ioports 0x0510-0x0511 [firmware-config]
QEMU: reserve ioports 0x5658-0x5658 [vmware-port]
DOMAIN: 0000 read_resources bus 0 link: 0
DOMAIN: 0000 read_resources bus 0 link: 0 done
Root Device read_resources bus 0 link: 0 done
Done reading resources.
Show resources in subtree (Root Device)...After reading.
 Root Device child on link 0 CPU_CLUSTER: 0
  CPU_CLUSTER: 0 child on link 0 APIC: 00
   APIC: 00
  DOMAIN: 0000 child on link 0 PCI: 00:00.0
  DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffff flags 40040=
100 index 10000000
  DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffffffff flags 4=
0040200 index 10000100
  DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e000=
4200 index a
  DOMAIN: 0000 resource base c0000 size 7f40000 align 0 gran 0 limit 0 flag=
s e0004200 index b
  DOMAIN: 0000 resource base 510 size 2 align 0 gran 0 limit ffff flags e00=
00100 index c
  DOMAIN: 0000 resource base 5658 size 1 align 0 gran 0 limit ffff flags e0=
000100 index d
  DOMAIN: 0000 resource base 8000000 size a8000000 align 0 gran 0 limit fff=
fffff flags e0000200 index e
  DOMAIN: 0000 resource base fee00000 size 10000 align 0 gran 0 limit fffff=
fff flags e0000200 index 3
   PCI: 00:00.0
   PCI: 00:00.0 resource base b0000000 size 10000000 align 0 gran 0 limit 0=
 flags f0000200 index 2
   PCI: 00:01.0
   PCI: 00:01.0 resource base 0 size 1000000 align 24 gran 24 limit fffffff=
f flags 1200 index 10
   PCI: 00:01.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff f=
lags 200 index 18
   PCI: 00:01.0 resource base 0 size 10000 align 16 gran 16 limit ffffffff =
flags 2200 index 30
   PCI: 00:02.0
   PCI: 00:02.0 resource base 0 size 20000 align 17 gran 17 limit ffffffff =
flags 200 index 10
   PCI: 00:02.0 resource base 0 size 40 align 6 gran 6 limit ffff flags 100=
 index 14
   PCI: 00:02.0 resource base 0 size 40000 align 18 gran 18 limit ffffffff =
flags 2200 index 30
   PCI: 00:19.0
   PCI: 00:1a.0
   PCI: 00:1a.1
   PCI: 00:1a.2
   PCI: 00:1a.7
   PCI: 00:1b.0
   PCI: 00:1c.0
   PCI: 00:1c.1
   PCI: 00:1c.2
   PCI: 00:1c.3
   PCI: 00:1c.4
   PCI: 00:1c.5
   PCI: 00:1d.0
   PCI: 00:1d.1
   PCI: 00:1d.2
   PCI: 00:1d.7
   PCI: 00:1f.0
   PCI: 00:1f.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c004=
0100 index 10000000
   PCI: 00:1f.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 f=
lags c0040200 index 10000100
   PCI: 00:1f.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 fla=
gs c0000200 index 3
   PCI: 00:1f.2
   PCI: 00:1f.2 resource base 0 size 20 align 5 gran 5 limit ffff flags 100=
 index 20
   PCI: 00:1f.2 resource base 0 size 1000 align 12 gran 12 limit ffffffff f=
lags 200 index 24
   PCI: 00:1f.3
   PCI: 00:1f.3 resource base 400 size 20 align 0 gran 0 limit 41f flags f0=
000100 index 20
   PCI: 00:1f.3 resource base 0 size 0 align 0 gran 0 limit 0 flags 0 index=
 10
   PCI: 00:1f.5
   PCI: 00:1f.6
DOMAIN: 0000 io: base: 0 size: 0 align: 0 gran: 0 limit: ffff
PCI: 00:02.0 14 *  [0x0 - 0x3f] io
PCI: 00:1f.2 20 *  [0x40 - 0x5f] io
DOMAIN: 0000 io: base: 60 size: 60 align: 6 gran: 0 limit: ffff done
DOMAIN: 0000 mem: base: 0 size: 0 align: 0 gran: 0 limit: ffffffff
PCI: 00:01.0 10 *  [0x0 - 0xffffff] prefmem
PCI: 00:02.0 30 *  [0x1000000 - 0x103ffff] mem
PCI: 00:02.0 10 *  [0x1040000 - 0x105ffff] mem
PCI: 00:01.0 30 *  [0x1060000 - 0x106ffff] mem
PCI: 00:01.0 18 *  [0x1070000 - 0x1070fff] mem
PCI: 00:1f.2 24 *  [0x1071000 - 0x1071fff] mem
DOMAIN: 0000 mem: base: 1072000 size: 1072000 align: 24 gran: 0 limit: ffff=
ffff done
avoid_fixed_resources: DOMAIN: 0000
avoid_fixed_resources:@DOMAIN: 0000 10000000 limit 0000ffff
avoid_fixed_resources:@DOMAIN: 0000 10000100 limit ffffffff
constrain_resources: DOMAIN: 0000 0a base 00000000 limit 0009ffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 0b base 000c0000 limit 07ffffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 0c base 00000510 limit 00000511 io (fixed=
)
constrain_resources: DOMAIN: 0000 0d base 00005658 limit 00005658 io (fixed=
)
constrain_resources: DOMAIN: 0000 0e base 08000000 limit afffffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 03 base fee00000 limit fee0ffff mem (fixe=
d)
constrain_resources: PCI: 00:00.0 02 base b0000000 limit bfffffff mem (fixe=
d)
constrain_resources: PCI: 00:1f.0 03 base fec00000 limit fec00fff mem (fixe=
d)
avoid_fixed_resources:@DOMAIN: 0000 10000000 base 00005659 limit 0000ffff
avoid_fixed_resources:@DOMAIN: 0000 10000100 base fd000000 limit febfffff
Setting resources...
DOMAIN: 0000 io: base:5659 size:60 align:6 gran:0 limit:ffff
PCI: 00:02.0 14 *  [0x5800 - 0x583f] io
PCI: 00:1f.2 20 *  [0x5840 - 0x585f] io
DOMAIN: 0000 io: next_base: 5860 size: 60 align: 6 gran: 0 done
DOMAIN: 0000 mem: base:fd000000 size:1072000 align:24 gran:0 limit:febfffff
PCI: 00:01.0 10 *  [0xfd000000 - 0xfdffffff] prefmem
PCI: 00:02.0 30 *  [0xfe000000 - 0xfe03ffff] mem
PCI: 00:02.0 10 *  [0xfe040000 - 0xfe05ffff] mem
PCI: 00:01.0 30 *  [0xfe060000 - 0xfe06ffff] mem
PCI: 00:01.0 18 *  [0xfe070000 - 0xfe070fff] mem
PCI: 00:1f.2 24 *  [0xfe071000 - 0xfe071fff] mem
DOMAIN: 0000 mem: next_base: fe072000 size: 1072000 align: 24 gran: 0 done
Root Device assign_resources, bus 0 link: 0
DOMAIN: 0000 assign_resources, bus 0 link: 0
PCI: 00:01.0 10 <- [0x00fd000000 - 0x00fdffffff] size 0x01000000 gran 0x18 =
prefmem
PCI: 00:01.0 18 <- [0x00fe070000 - 0x00fe070fff] size 0x00001000 gran 0x0c =
mem
PCI: 00:01.0 30 <- [0x00fe060000 - 0x00fe06ffff] size 0x00010000 gran 0x10 =
romem
PCI: 00:02.0 10 <- [0x00fe040000 - 0x00fe05ffff] size 0x00020000 gran 0x11 =
mem
PCI: 00:02.0 14 <- [0x0000005800 - 0x000000583f] size 0x00000040 gran 0x06 =
io
PCI: 00:02.0 30 <- [0x00fe000000 - 0x00fe03ffff] size 0x00040000 gran 0x12 =
romem
PCI: 00:1f.2 20 <- [0x0000005840 - 0x000000585f] size 0x00000020 gran 0x05 =
io
PCI: 00:1f.2 24 <- [0x00fe071000 - 0x00fe071fff] size 0x00001000 gran 0x0c =
mem
ERROR: PCI: 00:1f.3 10 unused size: 0x0000000000 not assigned
DOMAIN: 0000 assign_resources, bus 0 link: 0
Root Device assign_resources, bus 0 link: 0
Done setting resources.
Show resources in subtree (Root Device)...After assigning values.
 Root Device child on link 0 CPU_CLUSTER: 0
  CPU_CLUSTER: 0 child on link 0 APIC: 00
   APIC: 00
  DOMAIN: 0000 child on link 0 PCI: 00:00.0
  DOMAIN: 0000 resource base 5659 size 60 align 6 gran 0 limit ffff flags 4=
0040100 index 10000000
  DOMAIN: 0000 resource base fd000000 size 1072000 align 24 gran 0 limit fe=
bfffff flags 40040200 index 10000100
  DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e000=
4200 index a
  DOMAIN: 0000 resource base c0000 size 7f40000 align 0 gran 0 limit 0 flag=
s e0004200 index b
  DOMAIN: 0000 resource base 510 size 2 align 0 gran 0 limit ffff flags e00=
00100 index c
  DOMAIN: 0000 resource base 5658 size 1 align 0 gran 0 limit ffff flags e0=
000100 index d
  DOMAIN: 0000 resource base 8000000 size a8000000 align 0 gran 0 limit fff=
fffff flags e0000200 index e
  DOMAIN: 0000 resource base fee00000 size 10000 align 0 gran 0 limit fffff=
fff flags e0000200 index 3
   PCI: 00:00.0
   PCI: 00:00.0 resource base b0000000 size 10000000 align 0 gran 0 limit 0=
 flags f0000200 index 2
   PCI: 00:01.0
   PCI: 00:01.0 resource base fd000000 size 1000000 align 24 gran 24 limit =
fdffffff flags 60001200 index 10
   PCI: 00:01.0 resource base fe070000 size 1000 align 12 gran 12 limit fe0=
70fff flags 60000200 index 18
   PCI: 00:01.0 resource base fe060000 size 10000 align 16 gran 16 limit fe=
06ffff flags 60002200 index 30
   PCI: 00:02.0
   PCI: 00:02.0 resource base fe040000 size 20000 align 17 gran 17 limit fe=
05ffff flags 60000200 index 10
   PCI: 00:02.0 resource base 5800 size 40 align 6 gran 6 limit 583f flags =
60000100 index 14
   PCI: 00:02.0 resource base fe000000 size 40000 align 18 gran 18 limit fe=
03ffff flags 60002200 index 30
   PCI: 00:19.0
   PCI: 00:1a.0
   PCI: 00:1a.1
   PCI: 00:1a.2
   PCI: 00:1a.7
   PCI: 00:1b.0
   PCI: 00:1c.0
   PCI: 00:1c.1
   PCI: 00:1c.2
   PCI: 00:1c.3
   PCI: 00:1c.4
   PCI: 00:1c.5
   PCI: 00:1d.0
   PCI: 00:1d.1
   PCI: 00:1d.2
   PCI: 00:1d.7
   PCI: 00:1f.0
   PCI: 00:1f.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c004=
0100 index 10000000
   PCI: 00:1f.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 f=
lags c0040200 index 10000100
   PCI: 00:1f.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 fla=
gs c0000200 index 3
   PCI: 00:1f.2
   PCI: 00:1f.2 resource base 5840 size 20 align 5 gran 5 limit 585f flags =
60000100 index 20
   PCI: 00:1f.2 resource base fe071000 size 1000 align 12 gran 12 limit fe0=
71fff flags 60000200 index 24
   PCI: 00:1f.3
   PCI: 00:1f.3 resource base 400 size 20 align 0 gran 0 limit 41f flags f0=
000100 index 20
   PCI: 00:1f.3 resource base 0 size 0 align 0 gran 0 limit 0 flags 0 index=
 10
   PCI: 00:1f.5
   PCI: 00:1f.6
Done allocating resources.
Enabling resources...
PCI: 00:00.0 cmd <- 00
PCI: 00:01.0 cmd <- 03
PCI: 00:02.0 cmd <- 03
PCI: 00:1f.0 subsystem <- 0000/0000
PCI: 00:1f.0 cmd <- 100
PCI: 00:1f.2 subsystem <- 0000/0000
PCI: 00:1f.2 cmd <- 103
PCI: 00:1f.3 subsystem <- 0000/0000
PCI: 00:1f.3 cmd <- 100
done.
Initializing devices...
Root Device init ...
CPU_CLUSTER: 0 init ...
Initializing SMM handler... ... pmbase =3D 0x0600

SMI_STS:=20
PM1_STS: TMROF=20
GPE0_STS:=20
ALT_GP_SMI_STS: GPI15 GPI14 GPI13 GPI12 GPI11 GPI10 GPI9 GPI8 GPI7 GPI6 GPI=
5 GPI4 GPI3 GPI2 GPI1 GPI0=20
TCO_STS: SMLINK_SLV BOOT SECOND_TO INTRD_DET DMISERR DMISMI DMISCI BIOSWR N=
EWCENTURY TIMEOUT TCO_INT SW_TCO NMI2SMI=20
  ... raise SMI#
Initializing CPU #0
CPU: vendor Intel device 663
CPU: family 06, model 06, stepping 03
CPU #0 initialized
PCI: 00:00.0 init ...
Keyboard init...
Assigning IRQ 11 to 0:2.0
Assigning IRQ 10 to 0:1f.2
Assigning IRQ 10 to 0:1f.3
PCI: 00:01.0 init ...
PCI: 00:02.0 init ...
PCI: 00:1f.0 init ...
i82801ix: lpc_init
IOAPIC: Initializing IOAPIC at 0xfec00000
IOAPIC: Bootstrap Processor Local APIC =3D 0x00
IOAPIC: ID =3D 0x02
IOAPIC: Dumping registers
  reg 0x0000: 0x02000000
  reg 0x0001: 0x00170011
  reg 0x0002: 0x00000000
IOAPIC: 24 interrupts
IOAPIC: Enabling interrupts on APIC serial bus
IOAPIC: reg 0x00000000 value 0x00000000 0x00000700
IOAPIC: reg 0x00000001 value 0x00000000 0x00010000
IOAPIC: reg 0x00000002 value 0x00000000 0x00010000
IOAPIC: reg 0x00000003 value 0x00000000 0x00010000
IOAPIC: reg 0x00000004 value 0x00000000 0x00010000
IOAPIC: reg 0x00000005 value 0x00000000 0x00010000
IOAPIC: reg 0x00000006 value 0x00000000 0x00010000
IOAPIC: reg 0x00000007 value 0x00000000 0x00010000
IOAPIC: reg 0x00000008 value 0x00000000 0x00010000
IOAPIC: reg 0x00000009 value 0x00000000 0x00010000
IOAPIC: reg 0x0000000a value 0x00000000 0x00010000
IOAPIC: reg 0x0000000b value 0x00000000 0x00010000
IOAPIC: reg 0x0000000c value 0x00000000 0x00010000
IOAPIC: reg 0x0000000d value 0x00000000 0x00010000
IOAPIC: reg 0x0000000e value 0x00000000 0x00010000
IOAPIC: reg 0x0000000f value 0x00000000 0x00010000
IOAPIC: reg 0x00000010 value 0x00000000 0x00010000
IOAPIC: reg 0x00000011 value 0x00000000 0x00010000
IOAPIC: reg 0x00000012 value 0x00000000 0x00010000
IOAPIC: reg 0x00000013 value 0x00000000 0x00010000
IOAPIC: reg 0x00000014 value 0x00000000 0x00010000
IOAPIC: reg 0x00000015 value 0x00000000 0x00010000
IOAPIC: reg 0x00000016 value 0x00000000 0x00010000
IOAPIC: reg 0x00000017 value 0x00000000 0x00010000
Set power on after power failure.
NMI sources disabled.
rtc_failed =3D 0x0
RTC Init
Disabling ACPI via APMC:
done.
Locking SMM.
PCI: 00:1f.2 init ...
i82801ix_sata: initializing...
SATA controller in AHCI mode.
ABAR: fe071000
PCI: 00:1f.3 init ...
Devices initialized
Show all devs... After init.
Root Device: enabled 1
CPU_CLUSTER: 0: enabled 1
APIC: 00: enabled 1
DOMAIN: 0000: enabled 1
PCI: 00:00.0: enabled 1
PCI: 00:1f.0: enabled 1
PCI: 00:1f.2: enabled 1
PCI: 00:1f.3: enabled 1
PCI: 00:1a.0: enabled 0
PCI: 00:1a.1: enabled 0
PCI: 00:1a.2: enabled 0
PCI: 00:1a.7: enabled 0
PCI: 00:1b.0: enabled 0
PCI: 00:1c.0: enabled 0
PCI: 00:1c.1: enabled 0
PCI: 00:1c.2: enabled 0
PCI: 00:1c.3: enabled 0
PCI: 00:1c.4: enabled 0
PCI: 00:1c.5: enabled 0
PCI: 00:1d.0: enabled 0
PCI: 00:1d.1: enabled 0
PCI: 00:1d.2: enabled 0
PCI: 00:1d.7: enabled 0
PCI: 00:19.0: enabled 0
PCI: 00:1f.5: enabled 0
PCI: 00:1f.6: enabled 0
PCI: 00:01.0: enabled 1
PCI: 00:02.0: enabled 1
Finalize devices...
Devices finalized
QEMU: found acpi tables in fw_cfg.
QEMU: loading "etc/acpi/rsdp" to 0x7fb9000 (len 36)
QEMU: loading "etc/acpi/tables" to 0x7fb9040 (len 131072)
QEMU: loaded acpi tables from fw_cfg.
ACPI tables: 131136 bytes.
smbios_write_tables: 07fb8000
Root Device (Emulation QEMU x86 q35/ich9)
CPU_CLUSTER: 0 (QEMU Northbridge q35)
APIC: 00 (unknown)
DOMAIN: 0000 (QEMU Northbridge q35)
QEMU: found smbios tables in fw_cfg (len 308).
QEMU: coreboot type0 table found at 0x7fb8020.
QEMU: loading smbios tables to 0x7fb805e
PCI: 00:00.0 (QEMU Northbridge q35)
PCI: 00:1f.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.3 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.7 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1b.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.3 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.4 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.5 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.7 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:19.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.5 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.6 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:01.0 (unknown)
PCI: 00:02.0 (unknown)
SMBIOS tables: 402 bytes.
Writing table forward entry at 0x00000500
Wrote coreboot table at: 00000500, 0x10 bytes, checksum f7e3
Table forward entry ends at 0x00000528.
... aligned to 0x00001000
Writing coreboot table at 0x07fb0000
rom_table_end =3D 0x07fb0000
... aligned to 0x07fb0000
 0. 0000000000000000-0000000000000fff: CONFIGURATION TABLES
 1. 0000000000001000-000000000009ffff: RAM
 2. 00000000000c0000-0000000007faffff: RAM
 3. 0000000007fb0000-0000000007ffffff: CONFIGURATION TABLES
 4. 00000000b0000000-00000000bfffffff: RESERVED
CBFS @ 0 size 3fcc0
No FMAP found at 0 offset.
Wrote coreboot table at: 07fb0000, 0x170 bytes, checksum 5fb
coreboot table: 392 bytes.
IMD ROOT    0. 07fff000 00001000
IMD SMALL   1. 07ffe000 00001000
CONSOLE     2. 07fde000 00020000
TIME STAMP  3. 07fdd000 000002e0
ACPI        4. 07fb9000 00024000
SMBIOS      5. 07fb8000 00000800
COREBOOT    6. 07fb0000 00008000
IMD small region:
  IMD ROOT    0. 07ffec00 00000400
  CAR GLOBALS 1. 07ffeae0 0000010c
  ROMSTAGE    2. 07ffeac0 00000004
  GDT         3. 07ffe8c0 00000200
CBFS provider active.
CBFS @ 0 size 3fcc0
CBFS: Locating 'fallback/payload'
CBFS: Found @ offset 11900 size 2bb47
'fallback/payload' located at offset: 11938 size: 2bb47
Loading segment from rom address 0xfffd1938
  code (compression=3D1)
  New segment dstaddr 0x8200 memsize 0x174ec srcaddr 0xfffd198c filesize 0x=
829d
Loading segment from rom address 0xfffd1954
  code (compression=3D1)
  New segment dstaddr 0x100000 memsize 0x74200 srcaddr 0xfffd9c29 filesize =
0x23856
Loading segment from rom address 0xfffd1970
  Entry Point 0x00008200
Bounce Buffer at 07f11000, 649100 bytes
Loading Segment: addr: 0x0000000000008200 memsz: 0x00000000000174ec filesz:=
 0x000000000000829d
lb: [0x0000000000100000, 0x000000000012a58c)
Post relocation: addr: 0x0000000000008200 memsz: 0x00000000000174ec filesz:=
 0x000000000000829d
using LZMA
[ 0x00008200, 00017da3, 0x0001f6ec) <- fffd198c
Clearing Segment: addr: 0x0000000000017da3 memsz: 0x0000000000007949
dest 00008200, end 0001f6ec, bouncebuffer 7f11000
Loading Segment: addr: 0x0000000000100000 memsz: 0x0000000000074200 filesz:=
 0x0000000000023856
lb: [0x0000000000100000, 0x000000000012a58c)
segment: [0x0000000000100000, 0x0000000000123856, 0x0000000000174200)
 bounce: [0x00$ qemu-system-i386 -M q35 -bios 20150808--coreboot-qemu-q35-w=
ith-grub.rom -serial stdio
QEMU debugcon not found [port 0x402]


coreboot-4.1-190-g6de27da Sat Aug  8 10:06:32 UTC 2015 romstage starting...
CBMEM:
IMD: root @ 07fff000 254 entries.
IMD: root @ 07ffec00 62 entries.
CBFS provider active.
CBFS @ 0 size 3fcc0
CBFS: Locating 'fallback/ramstage'
CBFS: Found @ offset 5040 size b888
'fallback/ramstage' located at offset: 5078 size: b888
QEMU debugcon not found [port 0x402]


coreboot-4.1-190-g6de27da Sat Aug  8 10:06:32 UTC 2015 ramstage starting...
Moving GDT to 07ffe8c0...ok
Initializing i82801ix southbridge...
Enumerating buses...
Show all devs... Before device enumeration.
Root Device: enabled 1
CPU_CLUSTER: 0: enabled 1
APIC: 00: enabled 1
DOMAIN: 0000: enabled 1
PCI: 00:00.0: enabled 1
PCI: 00:1f.0: enabled 1
PCI: 00:1f.2: enabled 1
PCI: 00:1f.3: enabled 1
PCI: 00:1a.0: enabled 1
PCI: 00:1a.1: enabled 1
PCI: 00:1a.2: enabled 1
PCI: 00:1a.7: enabled 1
PCI: 00:1b.0: enabled 1
PCI: 00:1c.0: enabled 1
PCI: 00:1c.1: enabled 1
PCI: 00:1c.2: enabled 1
PCI: 00:1c.3: enabled 1
PCI: 00:1c.4: enabled 1
PCI: 00:1c.5: enabled 1
PCI: 00:1d.0: enabled 1
PCI: 00:1d.1: enabled 1
PCI: 00:1d.2: enabled 1
PCI: 00:1d.7: enabled 1
PCI: 00:19.0: enabled 0
PCI: 00:1f.5: enabled 0
PCI: 00:1f.6: enabled 0
Compare with tree...
Root Device: enabled 1
 CPU_CLUSTER: 0: enabled 1
  APIC: 00: enabled 1
 DOMAIN: 0000: enabled 1
  PCI: 00:00.0: enabled 1
  PCI: 00:1f.0: enabled 1
  PCI: 00:1f.2: enabled 1
  PCI: 00:1f.3: enabled 1
  PCI: 00:1a.0: enabled 1
  PCI: 00:1a.1: enabled 1
  PCI: 00:1a.2: enabled 1
  PCI: 00:1a.7: enabled 1
  PCI: 00:1b.0: enabled 1
  PCI: 00:1c.0: enabled 1
  PCI: 00:1c.1: enabled 1
  PCI: 00:1c.2: enabled 1
  PCI: 00:1c.3: enabled 1
  PCI: 00:1c.4: enabled 1
  PCI: 00:1c.5: enabled 1
  PCI: 00:1d.0: enabled 1
  PCI: 00:1d.1: enabled 1
  PCI: 00:1d.2: enabled 1
  PCI: 00:1d.7: enabled 1
  PCI: 00:19.0: enabled 0
  PCI: 00:1f.5: enabled 0
  PCI: 00:1f.6: enabled 0
Root Device scanning...
root_dev_scan_bus for Root Device
CPU_CLUSTER: 0 enabled
DOMAIN: 0000 enabled
CPU_CLUSTER: 0 scanning...
QEMU: firmware config interface detected
QEMU: max_cpus is 1
CPU: APIC: 00 enabled
DOMAIN: 0000 scanning...
PCI: pci_scan_bus for bus 00
PCI: 00:00.0 [8086/29c0] ops
PCI: 00:00.0 [8086/29c0] enabled
PCI: 00:01.0 [1234/1111] ops
PCI: 00:01.0 [1234/1111] enabled
PCI: 00:02.0 [8086/100e] enabled
PCI: Static device PCI: 00:1a.0 not found, disabling it.
PCI: Static device PCI: 00:1a.1 not found, disabling it.
PCI: Static device PCI: 00:1a.2 not found, disabling it.
PCI: Static device PCI: 00:1a.7 not found, disabling it.
PCI: Static device PCI: 00:1b.0 not found, disabling it.
PCI: Static device PCI: 00:1c.0 not found, disabling it.
PCI: Static device PCI: 00:1c.1 not found, disabling it.
PCI: Static device PCI: 00:1c.2 not found, disabling it.
PCI: Static device PCI: 00:1c.3 not found, disabling it.
PCI: Static device PCI: 00:1c.4 not found, disabling it.
PCI: Static device PCI: 00:1c.5 not found, disabling it.
PCI: Static device PCI: 00:1d.0 not found, disabling it.
PCI: Static device PCI: 00:1d.1 not found, disabling it.
PCI: Static device PCI: 00:1d.2 not found, disabling it.
PCI: Static device PCI: 00:1d.7 not found, disabling it.
PCI: 00:1f.0 [8086/0000] bus ops
PCI: 00:1f.0 [8086/2918] enabled
PCI: 00:1f.2 [8086/0000] ops
PCI: 00:1f.2 [8086/2922] enabled
PCI: 00:1f.3 [8086/0000] bus ops
PCI: 00:1f.3 [8086/2930] enabled
PCI: 00:1f.0 scanning...
scan_lpc_bus for PCI: 00:1f.0
scan_lpc_bus for PCI: 00:1f.0 done
PCI: 00:1f.3 scanning...
scan_smbus for PCI: 00:1f.3
scan_smbus for PCI: 00:1f.3 done
root_dev_scan_bus for Root Device done
done
found VGA at PCI: 00:01.0
Setting up VGA for PCI: 00:01.0
Setting PCI_BRIDGE_CTL_VGA for bridge DOMAIN: 0000
Setting PCI_BRIDGE_CTL_VGA for bridge Root Device
Allocating resources...
Reading resources...
Root Device read_resources bus 0 link: 0
CPU_CLUSTER: 0 read_resources bus 0 link: 0
APIC: 00 missing read_resources
CPU_CLUSTER: 0 read_resources bus 0 link: 0 done
QEMU: 10 files in fw_cfg
QEMU:     etc/boot-fail-wait [size=3D4]
QEMU:     etc/smbios/smbios-tables [size=3D308]
QEMU:     etc/smbios/smbios-anchor [size=3D31]
QEMU:     etc/e820 [size=3D20]
QEMU:     genroms/kvmvapic.bin [size=3D9216]
QEMU:     etc/acpi/tables [size=3D131072]
QEMU:     etc/table-loader [size=3D4096]
QEMU:     etc/tpm/log [size=3D0]
QEMU:     etc/acpi/rsdp [size=3D36]
QEMU:     bootorder [size=3D0]
QEMU: e820/ram: 0x00000000 +0x08000000
QEMU: reserve ioports 0x0510-0x0511 [firmware-config]
QEMU: reserve ioports 0x5658-0x5658 [vmware-port]
DOMAIN: 0000 read_resources bus 0 link: 0
DOMAIN: 0000 read_resources bus 0 link: 0 done
Root Device read_resources bus 0 link: 0 done
Done reading resources.
Show resources in subtree (Root Device)...After reading.
 Root Device child on link 0 CPU_CLUSTER: 0
  CPU_CLUSTER: 0 child on link 0 APIC: 00
   APIC: 00
  DOMAIN: 0000 child on link 0 PCI: 00:00.0
  DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffff flags 40040=
100 index 10000000
  DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffffffff flags 4=
0040200 index 10000100
  DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e000=
4200 index a
  DOMAIN: 0000 resource base c0000 size 7f40000 align 0 gran 0 limit 0 flag=
s e0004200 index b
  DOMAIN: 0000 resource base 510 size 2 align 0 gran 0 limit ffff flags e00=
00100 index c
  DOMAIN: 0000 resource base 5658 size 1 align 0 gran 0 limit ffff flags e0=
000100 index d
  DOMAIN: 0000 resource base 8000000 size a8000000 align 0 gran 0 limit fff=
fffff flags e0000200 index e
  DOMAIN: 0000 resource base fee00000 size 10000 align 0 gran 0 limit fffff=
fff flags e0000200 index 3
   PCI: 00:00.0
   PCI: 00:00.0 resource base b0000000 size 10000000 align 0 gran 0 limit 0=
 flags f0000200 index 2
   PCI: 00:01.0
   PCI: 00:01.0 resource base 0 size 1000000 align 24 gran 24 limit fffffff=
f flags 1200 index 10
   PCI: 00:01.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff f=
lags 200 index 18
   PCI: 00:01.0 resource base 0 size 10000 align 16 gran 16 limit ffffffff =
flags 2200 index 30
   PCI: 00:02.0
   PCI: 00:02.0 resource base 0 size 20000 align 17 gran 17 limit ffffffff =
flags 200 index 10
   PCI: 00:02.0 resource base 0 size 40 align 6 gran 6 limit ffff flags 100=
 index 14
   PCI: 00:02.0 resource base 0 size 40000 align 18 gran 18 limit ffffffff =
flags 2200 index 30
   PCI: 00:19.0
   PCI: 00:1a.0
   PCI: 00:1a.1
   PCI: 00:1a.2
   PCI: 00:1a.7
   PCI: 00:1b.0
   PCI: 00:1c.0
   PCI: 00:1c.1
   PCI: 00:1c.2
   PCI: 00:1c.3
   PCI: 00:1c.4
   PCI: 00:1c.5
   PCI: 00:1d.0
   PCI: 00:1d.1
   PCI: 00:1d.2
   PCI: 00:1d.7
   PCI: 00:1f.0
   PCI: 00:1f.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c004=
0100 index 10000000
   PCI: 00:1f.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 f=
lags c0040200 index 10000100
   PCI: 00:1f.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 fla=
gs c0000200 index 3
   PCI: 00:1f.2
   PCI: 00:1f.2 resource base 0 size 20 align 5 gran 5 limit ffff flags 100=
 index 20
   PCI: 00:1f.2 resource base 0 size 1000 align 12 gran 12 limit ffffffff f=
lags 200 index 24
   PCI: 00:1f.3
   PCI: 00:1f.3 resource base 400 size 20 align 0 gran 0 limit 41f flags f0=
000100 index 20
   PCI: 00:1f.3 resource base 0 size 0 align 0 gran 0 limit 0 flags 0 index=
 10
   PCI: 00:1f.5
   PCI: 00:1f.6
DOMAIN: 0000 io: base: 0 size: 0 align: 0 gran: 0 limit: ffff
PCI: 00:02.0 14 *  [0x0 - 0x3f] io
PCI: 00:1f.2 20 *  [0x40 - 0x5f] io
DOMAIN: 0000 io: base: 60 size: 60 align: 6 gran: 0 limit: ffff done
DOMAIN: 0000 mem: base: 0 size: 0 align: 0 gran: 0 limit: ffffffff
PCI: 00:01.0 10 *  [0x0 - 0xffffff] prefmem
PCI: 00:02.0 30 *  [0x1000000 - 0x103ffff] mem
PCI: 00:02.0 10 *  [0x1040000 - 0x105ffff] mem
PCI: 00:01.0 30 *  [0x1060000 - 0x106ffff] mem
PCI: 00:01.0 18 *  [0x1070000 - 0x1070fff] mem
PCI: 00:1f.2 24 *  [0x1071000 - 0x1071fff] mem
DOMAIN: 0000 mem: base: 1072000 size: 1072000 align: 24 gran: 0 limit: ffff=
ffff done
avoid_fixed_resources: DOMAIN: 0000
avoid_fixed_resources:@DOMAIN: 0000 10000000 limit 0000ffff
avoid_fixed_resources:@DOMAIN: 0000 10000100 limit ffffffff
constrain_resources: DOMAIN: 0000 0a base 00000000 limit 0009ffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 0b base 000c0000 limit 07ffffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 0c base 00000510 limit 00000511 io (fixed=
)
constrain_resources: DOMAIN: 0000 0d base 00005658 limit 00005658 io (fixed=
)
constrain_resources: DOMAIN: 0000 0e base 08000000 limit afffffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 03 base fee00000 limit fee0ffff mem (fixe=
d)
constrain_resources: PCI: 00:00.0 02 base b0000000 limit bfffffff mem (fixe=
d)
constrain_resources: PCI: 00:1f.0 03 base fec00000 limit fec00fff mem (fixe=
d)
avoid_fixed_resources:@DOMAIN: 0000 10000000 base 00005659 limit 0000ffff
avoid_fixed_resources:@DOMAIN: 0000 10000100 base fd000000 limit febfffff
Setting resources...
DOMAIN: 0000 io: base:5659 size:60 align:6 gran:0 limit:ffff
PCI: 00:02.0 14 *  [0x5800 - 0x583f] io
PCI: 00:1f.2 20 *  [0x5840 - 0x585f] io
DOMAIN: 0000 io: next_base: 5860 size: 60 align: 6 gran: 0 done
DOMAIN: 0000 mem: base:fd000000 size:1072000 align:24 gran:0 limit:febfffff
PCI: 00:01.0 10 *  [0xfd000000 - 0xfdffffff] prefmem
PCI: 00:02.0 30 *  [0xfe000000 - 0xfe03ffff] mem
PCI: 00:02.0 10 *  [0xfe040000 - 0xfe05ffff] mem
PCI: 00:01.0 30 *  [0xfe060000 - 0xfe06ffff] mem
PCI: 00:01.0 18 *  [0xfe070000 - 0xfe070fff] mem
PCI: 00:1f.2 24 *  [0xfe071000 - 0xfe071fff] mem
DOMAIN: 0000 mem: next_base: fe072000 size: 1072000 align: 24 gran: 0 done
Root Device assign_resources, bus 0 link: 0
DOMAIN: 0000 assign_resources, bus 0 link: 0
PCI: 00:01.0 10 <- [0x00fd000000 - 0x00fdffffff] size 0x01000000 gran 0x18 =
prefmem
PCI: 00:01.0 18 <- [0x00fe070000 - 0x00fe070fff] size 0x00001000 gran 0x0c =
mem
PCI: 00:01.0 30 <- [0x00fe060000 - 0x00fe06ffff] size 0x00010000 gran 0x10 =
romem
PCI: 00:02.0 10 <- [0x00fe040000 - 0x00fe05ffff] size 0x00020000 gran 0x11 =
mem
PCI: 00:02.0 14 <- [0x0000005800 - 0x000000583f] size 0x00000040 gran 0x06 =
io
PCI: 00:02.0 30 <- [0x00fe000000 - 0x00fe03ffff] size 0x00040000 gran 0x12 =
romem
PCI: 00:1f.2 20 <- [0x0000005840 - 0x000000585f] size 0x00000020 gran 0x05 =
io
PCI: 00:1f.2 24 <- [0x00fe071000 - 0x00fe071fff] size 0x00001000 gran 0x0c =
mem
ERROR: PCI: 00:1f.3 10 unused size: 0x0000000000 not assigned
DOMAIN: 0000 assign_resources, bus 0 link: 0
Root Device assign_resources, bus 0 link: 0
Done setting resources.
Show resources in subtree (Root Device)...After assigning values.
 Root Device child on link 0 CPU_CLUSTER: 0
  CPU_CLUSTER: 0 child on link 0 APIC: 00
   APIC: 00
  DOMAIN: 0000 child on link 0 PCI: 00:00.0
  DOMAIN: 0000 resource base 5659 size 60 align 6 gran 0 limit ffff flags 4=
0040100 index 10000000
  DOMAIN: 0000 resource base fd000000 size 1072000 align 24 gran 0 limit fe=
bfffff flags 40040200 index 10000100
  DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e000=
4200 index a
  DOMAIN: 0000 resource base c0000 size 7f40000 align 0 gran 0 limit 0 flag=
s e0004200 index b
  DOMAIN: 0000 resource base 510 size 2 align 0 gran 0 limit ffff flags e00=
00100 index c
  DOMAIN: 0000 resource base 5658 size 1 align 0 gran 0 limit ffff flags e0=
000100 index d
  DOMAIN: 0000 resource base 8000000 size a8000000 align 0 gran 0 limit fff=
fffff flags e0000200 index e
  DOMAIN: 0000 resource base fee00000 size 10000 align 0 gran 0 limit fffff=
fff flags e0000200 index 3
   PCI: 00:00.0
   PCI: 00:00.0 resource base b0000000 size 10000000 align 0 gran 0 limit 0=
 flags f0000200 index 2
   PCI: 00:01.0
   PCI: 00:01.0 resource base fd000000 size 1000000 align 24 gran 24 limit =
fdffffff flags 60001200 index 10
   PCI: 00:01.0 resource base fe070000 size 1000 align 12 gran 12 limit fe0=
70fff flags 60000200 index 18
   PCI: 00:01.0 resource base fe060000 size 10000 align 16 gran 16 limit fe=
06ffff flags 60002200 index 30
   PCI: 00:02.0
   PCI: 00:02.0 resource base fe040000 size 20000 align 17 gran 17 limit fe=
05ffff flags 60000200 index 10
   PCI: 00:02.0 resource base 5800 size 40 align 6 gran 6 limit 583f flags =
60000100 index 14
   PCI: 00:02.0 resource base fe000000 size 40000 align 18 gran 18 limit fe=
03ffff flags 60002200 index 30
   PCI: 00:19.0
   PCI: 00:1a.0
   PCI: 00:1a.1
   PCI: 00:1a.2
   PCI: 00:1a.7
   PCI: 00:1b.0
   PCI: 00:1c.0
   PCI: 00:1c.1
   PCI: 00:1c.2
   PCI: 00:1c.3
   PCI: 00:1c.4
   PCI: 00:1c.5
   PCI: 00:1d.0
   PCI: 00:1d.1
   PCI: 00:1d.2
   PCI: 00:1d.7
   PCI: 00:1f.0
   PCI: 00:1f.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c004=
0100 index 10000000
   PCI: 00:1f.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 f=
lags c0040200 index 10000100
   PCI: 00:1f.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 fla=
gs c0000200 index 3
   PCI: 00:1f.2
   PCI: 00:1f.2 resource base 5840 size 20 align 5 gran 5 limit 585f flags =
60000100 index 20
   PCI: 00:1f.2 resource base fe071000 size 1000 align 12 gran 12 limit fe0=
71fff flags 60000200 index 24
   PCI: 00:1f.3
   PCI: 00:1f.3 resource base 400 size 20 align 0 gran 0 limit 41f flags f0=
000100 index 20
   PCI: 00:1f.3 resource base 0 size 0 align 0 gran 0 limit 0 flags 0 index=
 10
   PCI: 00:1f.5
   PCI: 00:1f.6
Done allocating resources.
Enabling resources...
PCI: 00:00.0 cmd <- 00
PCI: 00:01.0 cmd <- 03
PCI: 00:02.0 cmd <- 03
PCI: 00:1f.0 subsystem <- 0000/0000
PCI: 00:1f.0 cmd <- 100
PCI: 00:1f.2 subsystem <- 0000/0000
PCI: 00:1f.2 cmd <- 103
PCI: 00:1f.3 subsystem <- 0000/0000
PCI: 00:1f.3 cmd <- 100
done.
Initializing devices...
Root Device init ...
CPU_CLUSTER: 0 init ...
Initializing SMM handler... ... pmbase =3D 0x0600

SMI_STS:=20
PM1_STS: TMROF=20
GPE0_STS:=20
ALT_GP_SMI_STS: GPI15 GPI14 GPI13 GPI12 GPI11 GPI10 GPI9 GPI8 GPI7 GPI6 GPI=
5 GPI4 GPI3 GPI2 GPI1 GPI0=20
TCO_STS: SMLINK_SLV BOOT SECOND_TO INTRD_DET DMISERR DMISMI DMISCI BIOSWR N=
EWCENTURY TIMEOUT TCO_INT SW_TCO NMI2SMI=20
  ... raise SMI#
Initializing CPU #0
CPU: vendor Intel device 663
CPU: family 06, model 06, stepping 03
CPU #0 initialized
PCI: 00:00.0 init ...
Keyboard init...
Assigning IRQ 11 to 0:2.0
Assigning IRQ 10 to 0:1f.2
Assigning IRQ 10 to 0:1f.3
PCI: 00:01.0 init ...
PCI: 00:02.0 init ...
PCI: 00:1f.0 init ...
i82801ix: lpc_init
IOAPIC: Initializing IOAPIC at 0xfec00000
IOAPIC: Bootstrap Processor Local APIC =3D 0x00
IOAPIC: ID =3D 0x02
IOAPIC: Dumping registers
  reg 0x0000: 0x02000000
  reg 0x0001: 0x00170011
  reg 0x0002: 0x00000000
IOAPIC: 24 interrupts
IOAPIC: Enabling interrupts on APIC serial bus
IOAPIC: reg 0x00000000 value 0x00000000 0x00000700
IOAPIC: reg 0x00000001 value 0x00000000 0x00010000
IOAPIC: reg 0x00000002 value 0x00000000 0x00010000
IOAPIC: reg 0x00000003 value 0x00000000 0x00010000
IOAPIC: reg 0x00000004 value 0x00000000 0x00010000
IOAPIC: reg 0x00000005 value 0x00000000 0x00010000
IOAPIC: reg 0x00000006 value 0x00000000 0x00010000
IOAPIC: reg 0x00000007 value 0x00000000 0x00010000
IOAPIC: reg 0x00000008 value 0x00000000 0x00010000
IOAPIC: reg 0x00000009 value 0x00000000 0x00010000
IOAPIC: reg 0x0000000a value 0x00000000 0x00010000
IOAPIC: reg 0x0000000b value 0x00000000 0x00010000
IOAPIC: reg 0x0000000c value 0x00000000 0x00010000
IOAPIC: reg 0x0000000d value 0x00000000 0x00010000
IOAPIC: reg 0x0000000e value 0x00000000 0x00010000
IOAPIC: reg 0x0000000f value 0x00000000 0x00010000
IOAPIC: reg 0x00000010 value 0x00000000 0x00010000
IOAPIC: reg 0x00000011 value 0x00000000 0x00010000
IOAPIC: reg 0x00000012 value 0x00000000 0x00010000
IOAPIC: reg 0x00000013 value 0x00000000 0x00010000
IOAPIC: reg 0x00000014 value 0x00000000 0x00010000
IOAPIC: reg 0x00000015 value 0x00000000 0x00010000
IOAPIC: reg 0x00000016 value 0x00000000 0x00010000
IOAPIC: reg 0x00000017 value 0x00000000 0x00010000
Set power on after power failure.
NMI sources disabled.
rtc_failed =3D 0x0
RTC Init
Disabling ACPI via APMC:
done.
Locking SMM.
PCI: 00:1f.2 init ...
i82801ix_sata: initializing...
SATA controller in AHCI mode.
ABAR: fe071000
PCI: 00:1f.3 init ...
Devices initialized
Show all devs... After init.
Root Device: enabled 1
CPU_CLUSTER: 0: enabled 1
APIC: 00: enabled 1
DOMAIN: 0000: enabled 1
PCI: 00:00.0: enabled 1
PCI: 00:1f.0: enabled 1
PCI: 00:1f.2: enabled 1
PCI: 00:1f.3: enabled 1
PCI: 00:1a.0: enabled 0
PCI: 00:1a.1: enabled 0
PCI: 00:1a.2: enabled 0
PCI: 00:1a.7: enabled 0
PCI: 00:1b.0: enabled 0
PCI: 00:1c.0: enabled 0
PCI: 00:1c.1: enabled 0
PCI: 00:1c.2: enabled 0
PCI: 00:1c.3: enabled 0
PCI: 00:1c.4: enabled 0
PCI: 00:1c.5: enabled 0
PCI: 00:1d.0: enabled 0
PCI: 00:1d.1: enabled 0
PCI: 00:1d.2: enabled 0
PCI: 00:1d.7: enabled 0
PCI: 00:19.0: enabled 0
PCI: 00:1f.5: enabled 0
PCI: 00:1f.6: enabled 0
PCI: 00:01.0: enabled 1
PCI: 00:02.0: enabled 1
Finalize devices...
Devices finalized
QEMU: found acpi tables in fw_cfg.
QEMU: loading "etc/acpi/rsdp" to 0x7fb9000 (len 36)
QEMU: loading "etc/acpi/tables" to 0x7fb9040 (len 131072)
QEMU: loaded acpi tables from fw_cfg.
ACPI tables: 131136 bytes.
smbios_write_tables: 07fb8000
Root Device (Emulation QEMU x86 q35/ich9)
CPU_CLUSTER: 0 (QEMU Northbridge q35)
APIC: 00 (unknown)
DOMAIN: 0000 (QEMU Northbridge q35)
QEMU: found smbios tables in fw_cfg (len 308).
QEMU: coreboot type0 table found at 0x7fb8020.
QEMU: loading smbios tables to 0x7fb805e
PCI: 00:00.0 (QEMU Northbridge q35)
PCI: 00:1f.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.3 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.7 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1b.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.3 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.4 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.5 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.7 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:19.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.5 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.6 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:01.0 (unknown)
PCI: 00:02.0 (unknown)
SMBIOS tables: 402 bytes.
Writing table forward entry at 0x00000500
Wrote coreboot table at: 00000500, 0x10 bytes, checksum f7e3
Table forward entry ends at 0x00000528.
... aligned to 0x00001000
Writing coreboot table at 0x07fb0000
rom_table_end =3D 0x07fb0000
... aligned to 0x07fb0000
 0. 0000000000000000-0000000000000fff: CONFIGURATION TABLES
 1. 0000000000001000-000000000009ffff: RAM
 2. 00000000000c0000-0000000007faffff: RAM
 3. 0000000007fb0000-0000000007ffffff: CONFIGURATION TABLES
 4. 00000000b0000000-00000000bfffffff: RESERVED
CBFS @ 0 size 3fcc0
No FMAP found at 0 offset.
Wrote coreboot table at: 07fb0000, 0x170 bytes, checksum 5fb
coreboot table: 392 bytes.
IMD ROOT    0. 07fff000 00001000
IMD SMALL   1. 07ffe000 00001000
CONSOLE     2. 07fde000 00020000
TIME STAMP  3. 07fdd000 000002e0
ACPI        4. 07fb9000 00024000
SMBIOS      5. 07fb8000 00000800
COREBOOT    6. 07fb0000 00008000
IMD small region:
  IMD ROOT    0. 07ffec00 00000400
  CAR GLOBALS 1. 07ffeae0 0000010c
  ROMSTAGE    2. 07ffeac0 00000004
  GDT         3. 07ffe8c0 00000200
CBFS provider active.
CBFS @ 0 size 3fcc0
CBFS: Locating 'fallback/payload'
CBFS: Found @ offset 11900 size 2bb47
'fallback/payload' located at offset: 11938 size: 2bb47
Loading segment from rom address 0xfffd1938
  code (compression=3D1)
  New segment dstaddr 0x8200 memsize 0x174ec srcaddr 0xfffd198c filesize 0x=
829d
Loading segment from rom address 0xfffd1954
  code (compression=3D1)
  New segment dstaddr 0x100000 memsize 0x74200 srcaddr 0xfffd9c29 filesize =
0x23856
Loading segment from rom address 0xfffd1970
  Entry Point 0x00008200
Bounce Buffer at 07f11000, 649100 bytes
Loading Segment: addr: 0x0000000000008200 memsz: 0x00000000000174ec filesz:=
 0x000000000000829d
lb: [0x0000000000100000, 0x000000000012a58c)
Post relocation: addr: 0x0000000000008200 memsz: 0x00000000000174ec filesz:=
 0x000000000000829d
using LZMA
[ 0x00008200, 00017da3, 0x0001f6ec) <- fffd198c
Clearing Segment: addr: 0x0000000000017da3 memsz: 0x0000000000007949
dest 00008200, end 0001f6ec, bouncebuffer 7f11000
Loading Segment: addr: 0x0000000000100000 memsz: 0x0000000000074200 filesz:=
 0x0000000000023856
lb: [0x0000000000100000, 0x000000000012a58c)
segment: [0x0000000000100000, 0x0000000000123856, 0x0000000000174200)
 bounce: [0x0000000007f11000, 0x0000000007f34856, 0x0000000007f85200)
Post relocation: addr: 0x0000000007f11000 memsz: 0x0000000000074200 filesz:=
 0x0000000000023856
using LZMA
[ 0x07f11000, 07f85200, 0x07f85200) <- fffd9c29
dest 07f11000, end 07f85200, bouncebuffer 7f11000
move suffix around: from 7f3b58c, to 12a58c, amount: 49c74
Loaded segments
ICH7 watchdog disabled
Jumping to boot code at 00008200(07fb0000)
CPU0: stack: 00121000 - 00122000, lowest used address 00121c14, stack used:=
 1004 bytes
entry    =3D 0x00008200
lb_start =3D 0x00100000
lb_size  =3D 0x0002a58c
buffer   =3D 0x07f11000$ qemu-system-i386 -M q35 -bios 20150808--coreboot-q=
emu-q35-with-grub.rom -serial stdio
QEMU debugcon not found [port 0x402]


coreboot-4.1-190-g6de27da Sat Aug  8 10:06:32 UTC 2015 romstage starting...
CBMEM:
IMD: root @ 07fff000 254 entries.
IMD: root @ 07ffec00 62 entries.
CBFS provider active.
CBFS @ 0 size 3fcc0
CBFS: Locating 'fallback/ramstage'
CBFS: Found @ offset 5040 size b888
'fallback/ramstage' located at offset: 5078 size: b888
QEMU debugcon not found [port 0x402]


coreboot-4.1-190-g6de27da Sat Aug  8 10:06:32 UTC 2015 ramstage starting...
Moving GDT to 07ffe8c0...ok
Initializing i82801ix southbridge...
Enumerating buses...
Show all devs... Before device enumeration.
Root Device: enabled 1
CPU_CLUSTER: 0: enabled 1
APIC: 00: enabled 1
DOMAIN: 0000: enabled 1
PCI: 00:00.0: enabled 1
PCI: 00:1f.0: enabled 1
PCI: 00:1f.2: enabled 1
PCI: 00:1f.3: enabled 1
PCI: 00:1a.0: enabled 1
PCI: 00:1a.1: enabled 1
PCI: 00:1a.2: enabled 1
PCI: 00:1a.7: enabled 1
PCI: 00:1b.0: enabled 1
PCI: 00:1c.0: enabled 1
PCI: 00:1c.1: enabled 1
PCI: 00:1c.2: enabled 1
PCI: 00:1c.3: enabled 1
PCI: 00:1c.4: enabled 1
PCI: 00:1c.5: enabled 1
PCI: 00:1d.0: enabled 1
PCI: 00:1d.1: enabled 1
PCI: 00:1d.2: enabled 1
PCI: 00:1d.7: enabled 1
PCI: 00:19.0: enabled 0
PCI: 00:1f.5: enabled 0
PCI: 00:1f.6: enabled 0
Compare with tree...
Root Device: enabled 1
 CPU_CLUSTER: 0: enabled 1
  APIC: 00: enabled 1
 DOMAIN: 0000: enabled 1
  PCI: 00:00.0: enabled 1
  PCI: 00:1f.0: enabled 1
  PCI: 00:1f.2: enabled 1
  PCI: 00:1f.3: enabled 1
  PCI: 00:1a.0: enabled 1
  PCI: 00:1a.1: enabled 1
  PCI: 00:1a.2: enabled 1
  PCI: 00:1a.7: enabled 1
  PCI: 00:1b.0: enabled 1
  PCI: 00:1c.0: enabled 1
  PCI: 00:1c.1: enabled 1
  PCI: 00:1c.2: enabled 1
  PCI: 00:1c.3: enabled 1
  PCI: 00:1c.4: enabled 1
  PCI: 00:1c.5: enabled 1
  PCI: 00:1d.0: enabled 1
  PCI: 00:1d.1: enabled 1
  PCI: 00:1d.2: enabled 1
  PCI: 00:1d.7: enabled 1
  PCI: 00:19.0: enabled 0
  PCI: 00:1f.5: enabled 0
  PCI: 00:1f.6: enabled 0
Root Device scanning...
root_dev_scan_bus for Root Device
CPU_CLUSTER: 0 enabled
DOMAIN: 0000 enabled
CPU_CLUSTER: 0 scanning...
QEMU: firmware config interface detected
QEMU: max_cpus is 1
CPU: APIC: 00 enabled
DOMAIN: 0000 scanning...
PCI: pci_scan_bus for bus 00
PCI: 00:00.0 [8086/29c0] ops
PCI: 00:00.0 [8086/29c0] enabled
PCI: 00:01.0 [1234/1111] ops
PCI: 00:01.0 [1234/1111] enabled
PCI: 00:02.0 [8086/100e] enabled
PCI: Static device PCI: 00:1a.0 not found, disabling it.
PCI: Static device PCI: 00:1a.1 not found, disabling it.
PCI: Static device PCI: 00:1a.2 not found, disabling it.
PCI: Static device PCI: 00:1a.7 not found, disabling it.
PCI: Static device PCI: 00:1b.0 not found, disabling it.
PCI: Static device PCI: 00:1c.0 not found, disabling it.
PCI: Static device PCI: 00:1c.1 not found, disabling it.
PCI: Static device PCI: 00:1c.2 not found, disabling it.
PCI: Static device PCI: 00:1c.3 not found, disabling it.
PCI: Static device PCI: 00:1c.4 not found, disabling it.
PCI: Static device PCI: 00:1c.5 not found, disabling it.
PCI: Static device PCI: 00:1d.0 not found, disabling it.
PCI: Static device PCI: 00:1d.1 not found, disabling it.
PCI: Static device PCI: 00:1d.2 not found, disabling it.
PCI: Static device PCI: 00:1d.7 not found, disabling it.
PCI: 00:1f.0 [8086/0000] bus ops
PCI: 00:1f.0 [8086/2918] enabled
PCI: 00:1f.2 [8086/0000] ops
PCI: 00:1f.2 [8086/2922] enabled
PCI: 00:1f.3 [8086/0000] bus ops
PCI: 00:1f.3 [8086/2930] enabled
PCI: 00:1f.0 scanning...
scan_lpc_bus for PCI: 00:1f.0
scan_lpc_bus for PCI: 00:1f.0 done
PCI: 00:1f.3 scanning...
scan_smbus for PCI: 00:1f.3
scan_smbus for PCI: 00:1f.3 done
root_dev_scan_bus for Root Device done
done
found VGA at PCI: 00:01.0
Setting up VGA for PCI: 00:01.0
Setting PCI_BRIDGE_CTL_VGA for bridge DOMAIN: 0000
Setting PCI_BRIDGE_CTL_VGA for bridge Root Device
Allocating resources...
Reading resources...
Root Device read_resources bus 0 link: 0
CPU_CLUSTER: 0 read_resources bus 0 link: 0
APIC: 00 missing read_resources
CPU_CLUSTER: 0 read_resources bus 0 link: 0 done
QEMU: 10 files in fw_cfg
QEMU:     etc/boot-fail-wait [size=3D4]
QEMU:     etc/smbios/smbios-tables [size=3D308]
QEMU:     etc/smbios/smbios-anchor [size=3D31]
QEMU:     etc/e820 [size=3D20]
QEMU:     genroms/kvmvapic.bin [size=3D9216]
QEMU:     etc/acpi/tables [size=3D131072]
QEMU:     etc/table-loader [size=3D4096]
QEMU:     etc/tpm/log [size=3D0]
QEMU:     etc/acpi/rsdp [size=3D36]
QEMU:     bootorder [size=3D0]
QEMU: e820/ram: 0x00000000 +0x08000000
QEMU: reserve ioports 0x0510-0x0511 [firmware-config]
QEMU: reserve ioports 0x5658-0x5658 [vmware-port]
DOMAIN: 0000 read_resources bus 0 link: 0
DOMAIN: 0000 read_resources bus 0 link: 0 done
Root Device read_resources bus 0 link: 0 done
Done reading resources.
Show resources in subtree (Root Device)...After reading.
 Root Device child on link 0 CPU_CLUSTER: 0
  CPU_CLUSTER: 0 child on link 0 APIC: 00
   APIC: 00
  DOMAIN: 0000 child on link 0 PCI: 00:00.0
  DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffff flags 40040=
100 index 10000000
  DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffffffff flags 4=
0040200 index 10000100
  DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e000=
4200 index a
  DOMAIN: 0000 resource base c0000 size 7f40000 align 0 gran 0 limit 0 flag=
s e0004200 index b
  DOMAIN: 0000 resource base 510 size 2 align 0 gran 0 limit ffff flags e00=
00100 index c
  DOMAIN: 0000 resource base 5658 size 1 align 0 gran 0 limit ffff flags e0=
000100 index d
  DOMAIN: 0000 resource base 8000000 size a8000000 align 0 gran 0 limit fff=
fffff flags e0000200 index e
  DOMAIN: 0000 resource base fee00000 size 10000 align 0 gran 0 limit fffff=
fff flags e0000200 index 3
   PCI: 00:00.0
   PCI: 00:00.0 resource base b0000000 size 10000000 align 0 gran 0 limit 0=
 flags f0000200 index 2
   PCI: 00:01.0
   PCI: 00:01.0 resource base 0 size 1000000 align 24 gran 24 limit fffffff=
f flags 1200 index 10
   PCI: 00:01.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff f=
lags 200 index 18
   PCI: 00:01.0 resource base 0 size 10000 align 16 gran 16 limit ffffffff =
flags 2200 index 30
   PCI: 00:02.0
   PCI: 00:02.0 resource base 0 size 20000 align 17 gran 17 limit ffffffff =
flags 200 index 10
   PCI: 00:02.0 resource base 0 size 40 align 6 gran 6 limit ffff flags 100=
 index 14
   PCI: 00:02.0 resource base 0 size 40000 align 18 gran 18 limit ffffffff =
flags 2200 index 30
   PCI: 00:19.0
   PCI: 00:1a.0
   PCI: 00:1a.1
   PCI: 00:1a.2
   PCI: 00:1a.7
   PCI: 00:1b.0
   PCI: 00:1c.0
   PCI: 00:1c.1
   PCI: 00:1c.2
   PCI: 00:1c.3
   PCI: 00:1c.4
   PCI: 00:1c.5
   PCI: 00:1d.0
   PCI: 00:1d.1
   PCI: 00:1d.2
   PCI: 00:1d.7
   PCI: 00:1f.0
   PCI: 00:1f.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c004=
0100 index 10000000
   PCI: 00:1f.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 f=
lags c0040200 index 10000100
   PCI: 00:1f.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 fla=
gs c0000200 index 3
   PCI: 00:1f.2
   PCI: 00:1f.2 resource base 0 size 20 align 5 gran 5 limit ffff flags 100=
 index 20
   PCI: 00:1f.2 resource base 0 size 1000 align 12 gran 12 limit ffffffff f=
lags 200 index 24
   PCI: 00:1f.3
   PCI: 00:1f.3 resource base 400 size 20 align 0 gran 0 limit 41f flags f0=
000100 index 20
   PCI: 00:1f.3 resource base 0 size 0 align 0 gran 0 limit 0 flags 0 index=
 10
   PCI: 00:1f.5
   PCI: 00:1f.6
DOMAIN: 0000 io: base: 0 size: 0 align: 0 gran: 0 limit: ffff
PCI: 00:02.0 14 *  [0x0 - 0x3f] io
PCI: 00:1f.2 20 *  [0x40 - 0x5f] io
DOMAIN: 0000 io: base: 60 size: 60 align: 6 gran: 0 limit: ffff done
DOMAIN: 0000 mem: base: 0 size: 0 align: 0 gran: 0 limit: ffffffff
PCI: 00:01.0 10 *  [0x0 - 0xffffff] prefmem
PCI: 00:02.0 30 *  [0x1000000 - 0x103ffff] mem
PCI: 00:02.0 10 *  [0x1040000 - 0x105ffff] mem
PCI: 00:01.0 30 *  [0x1060000 - 0x106ffff] mem
PCI: 00:01.0 18 *  [0x1070000 - 0x1070fff] mem
PCI: 00:1f.2 24 *  [0x1071000 - 0x1071fff] mem
DOMAIN: 0000 mem: base: 1072000 size: 1072000 align: 24 gran: 0 limit: ffff=
ffff done
avoid_fixed_resources: DOMAIN: 0000
avoid_fixed_resources:@DOMAIN: 0000 10000000 limit 0000ffff
avoid_fixed_resources:@DOMAIN: 0000 10000100 limit ffffffff
constrain_resources: DOMAIN: 0000 0a base 00000000 limit 0009ffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 0b base 000c0000 limit 07ffffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 0c base 00000510 limit 00000511 io (fixed=
)
constrain_resources: DOMAIN: 0000 0d base 00005658 limit 00005658 io (fixed=
)
constrain_resources: DOMAIN: 0000 0e base 08000000 limit afffffff mem (fixe=
d)
constrain_resources: DOMAIN: 0000 03 base fee00000 limit fee0ffff mem (fixe=
d)
constrain_resources: PCI: 00:00.0 02 base b0000000 limit bfffffff mem (fixe=
d)
constrain_resources: PCI: 00:1f.0 03 base fec00000 limit fec00fff mem (fixe=
d)
avoid_fixed_resources:@DOMAIN: 0000 10000000 base 00005659 limit 0000ffff
avoid_fixed_resources:@DOMAIN: 0000 10000100 base fd000000 limit febfffff
Setting resources...
DOMAIN: 0000 io: base:5659 size:60 align:6 gran:0 limit:ffff
PCI: 00:02.0 14 *  [0x5800 - 0x583f] io
PCI: 00:1f.2 20 *  [0x5840 - 0x585f] io
DOMAIN: 0000 io: next_base: 5860 size: 60 align: 6 gran: 0 done
DOMAIN: 0000 mem: base:fd000000 size:1072000 align:24 gran:0 limit:febfffff
PCI: 00:01.0 10 *  [0xfd000000 - 0xfdffffff] prefmem
PCI: 00:02.0 30 *  [0xfe000000 - 0xfe03ffff] mem
PCI: 00:02.0 10 *  [0xfe040000 - 0xfe05ffff] mem
PCI: 00:01.0 30 *  [0xfe060000 - 0xfe06ffff] mem
PCI: 00:01.0 18 *  [0xfe070000 - 0xfe070fff] mem
PCI: 00:1f.2 24 *  [0xfe071000 - 0xfe071fff] mem
DOMAIN: 0000 mem: next_base: fe072000 size: 1072000 align: 24 gran: 0 done
Root Device assign_resources, bus 0 link: 0
DOMAIN: 0000 assign_resources, bus 0 link: 0
PCI: 00:01.0 10 <- [0x00fd000000 - 0x00fdffffff] size 0x01000000 gran 0x18 =
prefmem
PCI: 00:01.0 18 <- [0x00fe070000 - 0x00fe070fff] size 0x00001000 gran 0x0c =
mem
PCI: 00:01.0 30 <- [0x00fe060000 - 0x00fe06ffff] size 0x00010000 gran 0x10 =
romem
PCI: 00:02.0 10 <- [0x00fe040000 - 0x00fe05ffff] size 0x00020000 gran 0x11 =
mem
PCI: 00:02.0 14 <- [0x0000005800 - 0x000000583f] size 0x00000040 gran 0x06 =
io
PCI: 00:02.0 30 <- [0x00fe000000 - 0x00fe03ffff] size 0x00040000 gran 0x12 =
romem
PCI: 00:1f.2 20 <- [0x0000005840 - 0x000000585f] size 0x00000020 gran 0x05 =
io
PCI: 00:1f.2 24 <- [0x00fe071000 - 0x00fe071fff] size 0x00001000 gran 0x0c =
mem
ERROR: PCI: 00:1f.3 10 unused size: 0x0000000000 not assigned
DOMAIN: 0000 assign_resources, bus 0 link: 0
Root Device assign_resources, bus 0 link: 0
Done setting resources.
Show resources in subtree (Root Device)...After assigning values.
 Root Device child on link 0 CPU_CLUSTER: 0
  CPU_CLUSTER: 0 child on link 0 APIC: 00
   APIC: 00
  DOMAIN: 0000 child on link 0 PCI: 00:00.0
  DOMAIN: 0000 resource base 5659 size 60 align 6 gran 0 limit ffff flags 4=
0040100 index 10000000
  DOMAIN: 0000 resource base fd000000 size 1072000 align 24 gran 0 limit fe=
bfffff flags 40040200 index 10000100
  DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e000=
4200 index a
  DOMAIN: 0000 resource base c0000 size 7f40000 align 0 gran 0 limit 0 flag=
s e0004200 index b
  DOMAIN: 0000 resource base 510 size 2 align 0 gran 0 limit ffff flags e00=
00100 index c
  DOMAIN: 0000 resource base 5658 size 1 align 0 gran 0 limit ffff flags e0=
000100 index d
  DOMAIN: 0000 resource base 8000000 size a8000000 align 0 gran 0 limit fff=
fffff flags e0000200 index e
  DOMAIN: 0000 resource base fee00000 size 10000 align 0 gran 0 limit fffff=
fff flags e0000200 index 3
   PCI: 00:00.0
   PCI: 00:00.0 resource base b0000000 size 10000000 align 0 gran 0 limit 0=
 flags f0000200 index 2
   PCI: 00:01.0
   PCI: 00:01.0 resource base fd000000 size 1000000 align 24 gran 24 limit =
fdffffff flags 60001200 index 10
   PCI: 00:01.0 resource base fe070000 size 1000 align 12 gran 12 limit fe0=
70fff flags 60000200 index 18
   PCI: 00:01.0 resource base fe060000 size 10000 align 16 gran 16 limit fe=
06ffff flags 60002200 index 30
   PCI: 00:02.0
   PCI: 00:02.0 resource base fe040000 size 20000 align 17 gran 17 limit fe=
05ffff flags 60000200 index 10
   PCI: 00:02.0 resource base 5800 size 40 align 6 gran 6 limit 583f flags =
60000100 index 14
   PCI: 00:02.0 resource base fe000000 size 40000 align 18 gran 18 limit fe=
03ffff flags 60002200 index 30
   PCI: 00:19.0
   PCI: 00:1a.0
   PCI: 00:1a.1
   PCI: 00:1a.2
   PCI: 00:1a.7
   PCI: 00:1b.0
   PCI: 00:1c.0
   PCI: 00:1c.1
   PCI: 00:1c.2
   PCI: 00:1c.3
   PCI: 00:1c.4
   PCI: 00:1c.5
   PCI: 00:1d.0
   PCI: 00:1d.1
   PCI: 00:1d.2
   PCI: 00:1d.7
   PCI: 00:1f.0
   PCI: 00:1f.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c004=
0100 index 10000000
   PCI: 00:1f.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 f=
lags c0040200 index 10000100
   PCI: 00:1f.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 fla=
gs c0000200 index 3
   PCI: 00:1f.2
   PCI: 00:1f.2 resource base 5840 size 20 align 5 gran 5 limit 585f flags =
60000100 index 20
   PCI: 00:1f.2 resource base fe071000 size 1000 align 12 gran 12 limit fe0=
71fff flags 60000200 index 24
   PCI: 00:1f.3
   PCI: 00:1f.3 resource base 400 size 20 align 0 gran 0 limit 41f flags f0=
000100 index 20
   PCI: 00:1f.3 resource base 0 size 0 align 0 gran 0 limit 0 flags 0 index=
 10
   PCI: 00:1f.5
   PCI: 00:1f.6
Done allocating resources.
Enabling resources...
PCI: 00:00.0 cmd <- 00
PCI: 00:01.0 cmd <- 03
PCI: 00:02.0 cmd <- 03
PCI: 00:1f.0 subsystem <- 0000/0000
PCI: 00:1f.0 cmd <- 100
PCI: 00:1f.2 subsystem <- 0000/0000
PCI: 00:1f.2 cmd <- 103
PCI: 00:1f.3 subsystem <- 0000/0000
PCI: 00:1f.3 cmd <- 100
done.
Initializing devices...
Root Device init ...
CPU_CLUSTER: 0 init ...
Initializing SMM handler... ... pmbase =3D 0x0600

SMI_STS:=20
PM1_STS: TMROF=20
GPE0_STS:=20
ALT_GP_SMI_STS: GPI15 GPI14 GPI13 GPI12 GPI11 GPI10 GPI9 GPI8 GPI7 GPI6 GPI=
5 GPI4 GPI3 GPI2 GPI1 GPI0=20
TCO_STS: SMLINK_SLV BOOT SECOND_TO INTRD_DET DMISERR DMISMI DMISCI BIOSWR N=
EWCENTURY TIMEOUT TCO_INT SW_TCO NMI2SMI=20
  ... raise SMI#
Initializing CPU #0
CPU: vendor Intel device 663
CPU: family 06, model 06, stepping 03
CPU #0 initialized
PCI: 00:00.0 init ...
Keyboard init...
Assigning IRQ 11 to 0:2.0
Assigning IRQ 10 to 0:1f.2
Assigning IRQ 10 to 0:1f.3
PCI: 00:01.0 init ...
PCI: 00:02.0 init ...
PCI: 00:1f.0 init ...
i82801ix: lpc_init
IOAPIC: Initializing IOAPIC at 0xfec00000
IOAPIC: Bootstrap Processor Local APIC =3D 0x00
IOAPIC: ID =3D 0x02
IOAPIC: Dumping registers
  reg 0x0000: 0x02000000
  reg 0x0001: 0x00170011
  reg 0x0002: 0x00000000
IOAPIC: 24 interrupts
IOAPIC: Enabling interrupts on APIC serial bus
IOAPIC: reg 0x00000000 value 0x00000000 0x00000700
IOAPIC: reg 0x00000001 value 0x00000000 0x00010000
IOAPIC: reg 0x00000002 value 0x00000000 0x00010000
IOAPIC: reg 0x00000003 value 0x00000000 0x00010000
IOAPIC: reg 0x00000004 value 0x00000000 0x00010000
IOAPIC: reg 0x00000005 value 0x00000000 0x00010000
IOAPIC: reg 0x00000006 value 0x00000000 0x00010000
IOAPIC: reg 0x00000007 value 0x00000000 0x00010000
IOAPIC: reg 0x00000008 value 0x00000000 0x00010000
IOAPIC: reg 0x00000009 value 0x00000000 0x00010000
IOAPIC: reg 0x0000000a value 0x00000000 0x00010000
IOAPIC: reg 0x0000000b value 0x00000000 0x00010000
IOAPIC: reg 0x0000000c value 0x00000000 0x00010000
IOAPIC: reg 0x0000000d value 0x00000000 0x00010000
IOAPIC: reg 0x0000000e value 0x00000000 0x00010000
IOAPIC: reg 0x0000000f value 0x00000000 0x00010000
IOAPIC: reg 0x00000010 value 0x00000000 0x00010000
IOAPIC: reg 0x00000011 value 0x00000000 0x00010000
IOAPIC: reg 0x00000012 value 0x00000000 0x00010000
IOAPIC: reg 0x00000013 value 0x00000000 0x00010000
IOAPIC: reg 0x00000014 value 0x00000000 0x00010000
IOAPIC: reg 0x00000015 value 0x00000000 0x00010000
IOAPIC: reg 0x00000016 value 0x00000000 0x00010000
IOAPIC: reg 0x00000017 value 0x00000000 0x00010000
Set power on after power failure.
NMI sources disabled.
rtc_failed =3D 0x0
RTC Init
Disabling ACPI via APMC:
done.
Locking SMM.
PCI: 00:1f.2 init ...
i82801ix_sata: initializing...
SATA controller in AHCI mode.
ABAR: fe071000
PCI: 00:1f.3 init ...
Devices initialized
Show all devs... After init.
Root Device: enabled 1
CPU_CLUSTER: 0: enabled 1
APIC: 00: enabled 1
DOMAIN: 0000: enabled 1
PCI: 00:00.0: enabled 1
PCI: 00:1f.0: enabled 1
PCI: 00:1f.2: enabled 1
PCI: 00:1f.3: enabled 1
PCI: 00:1a.0: enabled 0
PCI: 00:1a.1: enabled 0
PCI: 00:1a.2: enabled 0
PCI: 00:1a.7: enabled 0
PCI: 00:1b.0: enabled 0
PCI: 00:1c.0: enabled 0
PCI: 00:1c.1: enabled 0
PCI: 00:1c.2: enabled 0
PCI: 00:1c.3: enabled 0
PCI: 00:1c.4: enabled 0
PCI: 00:1c.5: enabled 0
PCI: 00:1d.0: enabled 0
PCI: 00:1d.1: enabled 0
PCI: 00:1d.2: enabled 0
PCI: 00:1d.7: enabled 0
PCI: 00:19.0: enabled 0
PCI: 00:1f.5: enabled 0
PCI: 00:1f.6: enabled 0
PCI: 00:01.0: enabled 1
PCI: 00:02.0: enabled 1
Finalize devices...
Devices finalized
QEMU: found acpi tables in fw_cfg.
QEMU: loading "etc/acpi/rsdp" to 0x7fb9000 (len 36)
QEMU: loading "etc/acpi/tables" to 0x7fb9040 (len 131072)
QEMU: loaded acpi tables from fw_cfg.
ACPI tables: 131136 bytes.
smbios_write_tables: 07fb8000
Root Device (Emulation QEMU x86 q35/ich9)
CPU_CLUSTER: 0 (QEMU Northbridge q35)
APIC: 00 (unknown)
DOMAIN: 0000 (QEMU Northbridge q35)
QEMU: found smbios tables in fw_cfg (len 308).
QEMU: coreboot type0 table found at 0x7fb8020.
QEMU: loading smbios tables to 0x7fb805e
PCI: 00:00.0 (QEMU Northbridge q35)
PCI: 00:1f.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.3 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1a.7 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1b.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.3 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.4 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1c.5 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.1 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.2 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1d.7 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:19.0 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.5 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:1f.6 (Intel ICH9/ICH9-M (82801Ix) Series Southbridge)
PCI: 00:01.0 (unknown)
PCI: 00:02.0 (unknown)
SMBIOS tables: 402 bytes.
Writing table forward entry at 0x00000500
Wrote coreboot table at: 00000500, 0x10 bytes, checksum f7e3
Table forward entry ends at 0x00000528.
... aligned to 0x00001000
Writing coreboot table at 0x07fb0000
rom_table_end =3D 0x07fb0000
... aligned to 0x07fb0000
 0. 0000000000000000-0000000000000fff: CONFIGURATION TABLES
 1. 0000000000001000-000000000009ffff: RAM
 2. 00000000000c0000-0000000007faffff: RAM
 3. 0000000007fb0000-0000000007ffffff: CONFIGURATION TABLES
 4. 00000000b0000000-00000000bfffffff: RESERVED
CBFS @ 0 size 3fcc0
No FMAP found at 0 offset.
Wrote coreboot table at: 07fb0000, 0x170 bytes, checksum 5fb
coreboot table: 392 bytes.
IMD ROOT    0. 07fff000 00001000
IMD SMALL   1. 07ffe000 00001000
CONSOLE     2. 07fde000 00020000
TIME STAMP  3. 07fdd000 000002e0
ACPI        4. 07fb9000 00024000
SMBIOS      5. 07fb8000 00000800
COREBOOT    6. 07fb0000 00008000
IMD small region:
  IMD ROOT    0. 07ffec00 00000400
  CAR GLOBALS 1. 07ffeae0 0000010c
  ROMSTAGE    2. 07ffeac0 00000004
  GDT         3. 07ffe8c0 00000200
CBFS provider active.
CBFS @ 0 size 3fcc0
CBFS: Locating 'fallback/payload'
CBFS: Found @ offset 11900 size 2bb47
'fallback/payload' located at offset: 11938 size: 2bb47
Loading segment from rom address 0xfffd1938
  code (compression=3D1)
  New segment dstaddr 0x8200 memsize 0x174ec srcaddr 0xfffd198c filesize 0x=
829d
Loading segment from rom address 0xfffd1954
  code (compression=3D1)
  New segment dstaddr 0x100000 memsize 0x74200 srcaddr 0xfffd9c29 filesize =
0x23856
Loading segment from rom address 0xfffd1970
  Entry Point 0x00008200
Bounce Buffer at 07f11000, 649100 bytes
Loading Segment: addr: 0x0000000000008200 memsz: 0x00000000000174ec filesz:=
 0x000000000000829d
lb: [0x0000000000100000, 0x000000000012a58c)
Post relocation: addr: 0x0000000000008200 memsz: 0x00000000000174ec filesz:=
 0x000000000000829d
using LZMA
[ 0x00008200, 00017da3, 0x0001f6ec) <- fffd198c
Clearing Segment: addr: 0x0000000000017da3 memsz: 0x0000000000007949
dest 00008200, end 0001f6ec, bouncebuffer 7f11000
Loading Segment: addr: 0x0000000000100000 memsz: 0x0000000000074200 filesz:=
 0x0000000000023856
lb: [0x0000000000100000, 0x000000000012a58c)
segment: [0x0000000000100000, 0x0000000000123856, 0x0000000000174200)
 bounce: [0x0000000007f11000, 0x0000000007f34856, 0x0000000007f85200)
Post relocation: addr: 0x0000000007f11000 memsz: 0x0000000000074200 filesz:=
 0x0000000000023856
using LZMA
[ 0x07f11000, 07f85200, 0x07f85200) <- fffd9c29
dest 07f11000, end 07f85200, bouncebuffer 7f11000
move suffix around: from 7f3b58c, to 12a58c, amount: 49c74
Loaded segments
ICH7 watchdog disabled
Jumping to boot code at 00008200(07fb0000)
CPU0: stack: 00121000 - 00122000, lowest used address 00121c14, stack used:=
 1004 bytes
entry    =3D 0x00008200
lb_start =3D 0x00100000
lb_size  =3D 0x0002a58c
buffer   =3D 0x07f1100000000007f11000, 0x0000000007f34856, 0x0000000007f852=
00)
Post relocation: addr: 0x0000000007f11000 memsz: 0x0000000000074200 filesz:=
 0x0000000000023856
using LZMA
[ 0x07f11000, 07f85200, 0x07f85200) <- fffd9c29
dest 07f11000, end 07f85200, bouncebuffer 7f11000
move suffix around: from 7f3b58c, to 12a58c, amount: 49c74
Loaded segments
ICH7 watchdog disabled
Jumping to boot code at 00008200(07fb0000)
CPU0: stack: 00121000 - 00122000, lowest used address 00121c14, stack used:=
 1004 bytes
entry    =3D 0x00008200
lb_start =3D 0x00100000
lb_size  =3D 0x0002a58c
buffer   =3D 0x07f11000
--=-jEIew97vaHwtBPXaFCsg
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: This is a digitally signed message part
Content-Transfer-Encoding: 7bit

-----BEGIN PGP SIGNATURE-----
Version: GnuPG v1

iEYEABECAAYFAlXSVRoACgkQPX1aK2wOHVgLdwCeIhrPHtubNbyHQXgbg/YaRAxR
184An0Zc0tFgbvRjztmv1OxFOV1w8Y69
=WjAk
-----END PGP SIGNATURE-----

--=-jEIew97vaHwtBPXaFCsg--


