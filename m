Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NYJNh-0000jN-JI
	for mharc-grub-devel@gnu.org; Fri, 22 Jan 2010 08:16:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NYJNf-0000iu-UK
	for grub-devel@gnu.org; Fri, 22 Jan 2010 08:16:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NYJNa-0000hC-Kv
	for grub-devel@gnu.org; Fri, 22 Jan 2010 08:16:55 -0500
Received: from [199.232.76.173] (port=41474 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NYJNa-0000gz-A2
	for grub-devel@gnu.org; Fri, 22 Jan 2010 08:16:50 -0500
Received: from fmmailgate01.web.de ([217.72.192.221]:50241)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <andi.mundt@web.de>) id 1NYJNY-0005wn-LJ
	for grub-devel@gnu.org; Fri, 22 Jan 2010 08:16:50 -0500
Received: from smtp05.web.de (fmsmtp05.dlan.cinetic.de [172.20.4.166])
	by fmmailgate01.web.de (Postfix) with ESMTP id ABF64145666ED;
	Fri, 22 Jan 2010 14:16:46 +0100 (CET)
Received: from [84.56.58.55] (helo=flashgordon)
	by smtp05.web.de with asmtp (TLSv1:AES256-SHA:256)
	(WEB.DE 4.110 #314)
	id 1NYJNO-00079j-00; Fri, 22 Jan 2010 14:16:39 +0100
Received: from andi by flashgordon with local (Exim 4.71)
	(envelope-from <andi.mundt@web.de>)
	id 1NYJNM-0001dG-MN; Fri, 22 Jan 2010 14:16:36 +0100
Date: Fri, 22 Jan 2010 14:16:36 +0100
From: "Andreas B. Mundt" <andi.mundt@web.de>
To: coreboot@coreboot.org
Message-ID: <20100122131636.GA5744@flashgordon>
Mail-Followup-To: coreboot@coreboot.org, grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="rwEMma7ioTxnRzrJ"
Content-Disposition: inline
User-Agent: Mutt/1.5.20 (2009-06-14)
Sender: andi.mundt@web.de
X-Sender: andi.mundt@web.de
X-Provags-ID: V01U2FsdGVkX19bUOkHVnxMe0XNf6GnuWszwbl7biHgbXoaA3If
	VAVuKtM5a5+BFCXYbxYj9usE630ZxOj/IwEbv+BHHXbK2aIJQp uUWwaFM4g=
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.4-2.6
Cc: grub-devel@gnu.org
Subject: grub payload fails on coreboot
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Jan 2010 13:16:56 -0000


--rwEMma7ioTxnRzrJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Dear list,

after some time of absence from the coreboot list and latest
development I tried to compile coreboot for m57sli (Revision: 5043)
which works fine with seabios but it failed with grub as payload
(revno: 2107, following http://grub.enbug.org/CoreBoot).    

The last messages observed on the serial console are: 

[...]
Jumping to boot code at 8200
entry    = 0x00008200
lb_start = 0x00100000
lb_size  = 0x0004a000
adjust   = 0xbfea6000
buffer   = 0xbff5c000
     elf_boot_notes = 0x0012f960
adjusted_boot_notes = 0xbffd5960

This behavior has also been shortly discussed in:

http://www.coreboot.org/pipermail/coreboot/2009-July/050977.html

and from the mailing list it looks to me as if nobody else uses grub
as payload anymore. Is this correct? If not, any help is appreciated.

I attach the full serial console log and cc the grub list, perhaps
someone there is also interested in getting it running. 

Cheers,

	Andi 

--rwEMma7ioTxnRzrJ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="minicom.cap_grub"

coreboot-2.0.0-r5043M_m57sli_Fallback Wed Jan 20 20:41:40 CET 2010 booting...
Enumerating buses...
Show all devs...Before Device Enumeration.
Root Device: enabled 1, 0 resources
APIC_CLUSTER: 0: enabled 1, 0 resources
APIC: 00: enabled 1, 0 resources
PCI_DOMAIN: 0000: enabled 1, 0 resources
PCI: 00:18.0: enabled 1, 0 resources
PCI: 00:00.0: enabled 1, 0 resources
PCI: 00:01.0: enabled 1, 0 resources
PNP: 002e.0: enabled 1, 4 resources
PNP: 002e.1: enabled 1, 2 resources
PNP: 002e.2: enabled 0, 2 resources
PNP: 002e.3: enabled 1, 2 resources
PNP: 002e.4: enabled 1, 3 resources
PNP: 002e.5: enabled 1, 3 resources
PNP: 002e.6: enabled 1, 1 resources
PNP: 002e.7: enabled 1, 13 resources
PNP: 002e.8: enabled 0, 2 resources
PNP: 002e.9: enabled 0, 1 resources
PNP: 002e.a: enabled 0, 0 resources
PCI: 00:01.1: enabled 1, 0 resources
I2C: 00:50: enabled 1, 0 resources
I2C: 00:51: enabled 1, 0 resources
I2C: 00:52: enabled 1, 0 resources
I2C: 00:53: enabled 1, 0 resources
I2C: 00:54: enabled 1, 0 resources
I2C: 00:55: enabled 1, 0 resources
I2C: 00:56: enabled 1, 0 resources
I2C: 00:57: enabled 1, 0 resources
I2C: 00:51: enabled 1, 0 resources
PCI: 00:02.0: enabled 1, 0 resources
PCI: 00:02.1: enabled 1, 0 resources
PCI: 00:04.0: enabled 1, 0 resources
PCI: 00:05.0: enabled 1, 0 resources
PCI: 00:05.1: enabled 1, 0 resources
PCI: 00:05.2: enabled 1, 0 resources
PCI: 00:06.0: enabled 1, 0 resources
PCI: 00:06.1: enabled 1, 0 resources
PCI: 00:08.0: enabled 1, 0 resources
PCI: 00:09.0: enabled 0, 0 resources
PCI: 00:0a.0: enabled 1, 0 resources
PCI: 00:0b.0: enabled 1, 0 resources
PCI: 00:0c.0: enabled 1, 0 resources
PCI: 00:0d.0: enabled 1, 0 resources
PCI: 00:0e.0: enabled 1, 0 resources
PCI: 00:0f.0: enabled 1, 0 resources
PCI: 00:18.1: enabled 1, 0 resources
PCI: 00:18.2: enabled 1, 0 resources
PCI: 00:18.3: enabled 1, 0 resources
Compare with tree...
Root Device: enabled 1, 0 resources
 APIC_CLUSTER: 0: enabled 1, 0 resources
  APIC: 00: enabled 1, 0 resources
 PCI_DOMAIN: 0000: enabled 1, 0 resources
  PCI: 00:18.0: enabled 1, 0 resources
   PCI: 00:00.0: enabled 1, 0 resources
   PCI: 00:01.0: enabled 1, 0 resources
    PNP: 002e.0: enabled 1, 4 resources
    PNP: 002e.1: enabled 1, 2 resources
    PNP: 002e.2: enabled 0, 2 resources
    PNP: 002e.3: enabled 1, 2 resources
    PNP: 002e.4: enabled 1, 3 resources
    PNP: 002e.5: enabled 1, 3 resources
    PNP: 002e.6: enabled 1, 1 resources
    PNP: 002e.7: enabled 1, 13 resources
    PNP: 002e.8: enabled 0, 2 resources
    PNP: 002e.9: enabled 0, 1 resources
    PNP: 002e.a: enabled 0, 0 resources
   PCI: 00:01.1: enabled 1, 0 resources
    I2C: 00:50: enabled 1, 0 resources
    I2C: 00:51: enabled 1, 0 resources
    I2C: 00:52: enabled 1, 0 resources
    I2C: 00:53: enabled 1, 0 resources
    I2C: 00:54: enabled 1, 0 resources
    I2C: 00:55: enabled 1, 0 resources
    I2C: 00:56: enabled 1, 0 resources
    I2C: 00:57: enabled 1, 0 resources
    I2C: 00:51: enabled 1, 0 resources
   PCI: 00:02.0: enabled 1, 0 resources
   PCI: 00:02.1: enabled 1, 0 resources
   PCI: 00:04.0: enabled 1, 0 resources
   PCI: 00:05.0: enabled 1, 0 resources
   PCI: 00:05.1: enabled 1, 0 resources
   PCI: 00:05.2: enabled 1, 0 resources
   PCI: 00:06.0: enabled 1, 0 resources
   PCI: 00:06.1: enabled 1, 0 resources
   PCI: 00:08.0: enabled 1, 0 resources
   PCI: 00:09.0: enabled 0, 0 resources
   PCI: 00:0a.0: enabled 1, 0 resources
   PCI: 00:0b.0: enabled 1, 0 resources
   PCI: 00:0c.0: enabled 1, 0 resources
   PCI: 00:0d.0: enabled 1, 0 resources
   PCI: 00:0e.0: enabled 1, 0 resources
   PCI: 00:0f.0: enabled 1, 0 resources
  PCI: 00:18.1: enabled 1, 0 resources
  PCI: 00:18.2: enabled 1, 0 resources
  PCI: 00:18.3: enabled 1, 0 resources
scan_static_bus for Root Device
APIC_CLUSTER: 0 enabled
PCI_DOMAIN: 0000 enabled
APIC_CLUSTER: 0 scanning...
  PCI: 00:18.3 siblings=1
CPU: APIC: 00 enabled
malloc Enter, size 1092, free_mem_ptr 00142000
malloc 00142000
CPU: APIC: 01 enabled
PCI_DOMAIN: 0000 scanning...
PCI: pci_scan_bus for bus 00
PCI: 00:18.0 [1022/1100] bus ops
PCI: 00:18.0 [1022/1100] enabled
PCI: 00:18.1 [1022/1101] enabled
PCI: 00:18.2 [1022/1102] enabled
PCI: 00:18.3 [1022/1103] ops
PCI: 00:18.3 [1022/1103] enabled
PCI: 00:18.4, bad id 0xffffffff
PCI: 00:18.5, bad id 0xffffffff
PCI: 00:18.6, bad id 0xffffffff
PCI: 00:18.7, bad id 0xffffffff
PCI: 00:19.0, bad id 0xffffffff
PCI: 00:1a.0, bad id 0xffffffff
PCI: 00:1b.0, bad id 0xffffffff
PCI: 00:1c.0, bad id 0xffffffff
PCI: 00:1d.0, bad id 0xffffffff
PCI: 00:1e.0, bad id 0xffffffff
PCI: 00:1f.0, bad id 0xffffffff
PCI: Using configuration type 1
PCI: 00:00.0 [10de/0369] ops
PCI: 00:00.0 [10de/0369] enabled
Capability: type 0x08 @ 0x44
flags: 0x01e0
PCI: 00:00.0 count: 000f static_count: 0010
PCI: 00:00.0 [10de/0369] enabled next_unitid: 0010
PCI: pci_scan_bus for bus 00
PCI: 00:00.0 [10de/0369] enabled
PCI: 00:01.0 [10de/0360] bus ops
PCI: 00:01.0 [10de/0360] enabled
PCI: 00:01.1 [10de/0368] bus ops
PCI: 00:01.1 [10de/0368] enabled
malloc Enter, size 1092, free_mem_ptr 00142444
malloc 00142444
PCI: 00:01.2 [10de/036a] enabled
malloc Enter, size 1092, free_mem_ptr 00142888
malloc 00142888
PCI: 00:01.3 [10de/036b] enabled
PCI: 00:01.4, bad id 0xffffffff
PCI: 00:01.5, bad id 0xffffffff
PCI: 00:01.6, bad id 0xffffffff
PCI: 00:01.7, bad id 0xffffffff
PCI: 00:02.0 [10de/036c] ops
PCI: 00:02.0 [10de/036c] enabled
PCI: 00:02.1 [10de/036d] ops
PCI: 00:02.1 [10de/036d] enabled
PCI: 00:02.2, bad id 0xffffffff
PCI: 00:02.3, bad id 0xffffffff
PCI: 00:02.4, bad id 0xffffffff
PCI: 00:02.5, bad id 0xffffffff
PCI: 00:02.6, bad id 0xffffffff
PCI: 00:02.7, bad id 0xffffffff
PCI: 00:03.0, bad id 0xffffffff
PCI: 00:04.0 [10de/036e] ops
PCI: 00:04.0 [10de/036e] enabled
PCI: 00:05.0 [10de/037f] ops
PCI: 00:05.0 [10de/037f] enabled
PCI: 00:05.1 [10de/037f] ops
PCI: 00:05.1 [10de/037f] enabled
PCI: 00:05.2 [10de/037f] ops
PCI: 00:05.2 [10de/037f] enabled
PCI: 00:05.3, bad id 0xffffffff
PCI: 00:05.4, bad id 0xffffffff
PCI: 00:05.5, bad id 0xffffffff
PCI: 00:05.6, bad id 0xffffffff
PCI: 00:05.7, bad id 0xffffffff
PCI: 00:06.0 [10de/0370] bus ops
PCI: 00:06.0 [10de/0370] enabled
PCI: 00:06.1 [10de/0371] ops
PCI: 00:06.1 [10de/0371] enabled
PCI: 00:06.2, bad id 0xffffffff
PCI: 00:06.3, bad id 0xffffffff
PCI: 00:06.4, bad id 0xffffffff
PCI: 00:06.5, bad id 0xffffffff
PCI: 00:06.6, bad id 0xffffffff
PCI: 00:06.7, bad id 0xffffffff
PCI: 00:07.0, bad id 0xffffffff
PCI: 00:08.0 [10de/0373] ops
PCI: 00:08.0 [10de/0373] enabled
PCI: 00:09.1, bad id 0xffffffff
PCI: 00:09.2, bad id 0xffffffff
PCI: 00:09.3, bad id 0xffffffff
PCI: 00:09.4, bad id 0xffffffff
PCI: 00:09.5, bad id 0xffffffff
PCI: 00:09.6, bad id 0xffffffff
PCI: 00:09.7, bad id 0xffffffff
PCI: 00:0a.0 [10de/0376] bus ops
PCI: 00:0a.0 [10de/0376] enabled
PCI: 00:0b.0 [10de/0374] bus ops
PCI: 00:0b.0 [10de/0374] enabled
PCI: 00:0c.0 [10de/0374] bus ops
PCI: 00:0c.0 [10de/0374] enabled
PCI: 00:0d.0 [10de/0378] bus ops
PCI: 00:0d.0 [10de/0378] enabled
PCI: 00:0e.0 [10de/0375] bus ops
PCI: 00:0e.0 [10de/0375] enabled
PCI: 00:0f.0 [10de/0377] bus ops
PCI: 00:0f.0 [10de/0377] enabled
scan_static_bus for PCI: 00:01.0
PNP: 002e.0 enabled
PNP: 002e.1 enabled
PNP: 002e.2 disabled
PNP: 002e.3 enabled
PNP: 002e.4 enabled
PNP: 002e.5 enabled
PNP: 002e.6 enabled
PNP: 002e.7 enabled
PNP: 002e.8 disabled
PNP: 002e.9 disabled
PNP: 002e.a disabled
scan_static_bus for PCI: 00:01.0 done
scan_static_bus for PCI: 00:01.1
smbus: PCI: 00:01.1[0]->I2C: 01:50 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:51 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:52 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:53 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:54 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:55 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:56 enabled
smbus: PCI: 00:01.1[0]->I2C: 01:57 enabled
smbus: PCI: 00:01.1[1]->I2C: 02:51 enabled
scan_static_bus for PCI: 00:01.1 done
do_pci_scan_bridge for PCI: 00:06.0
PCI: pci_scan_bus for bus 01
PCI: 01:00.0, bad id 0xffffffff
PCI: 01:01.0, bad id 0xffffffff
PCI: 01:02.0, bad id 0xffffffff
PCI: 01:03.0, bad id 0xffffffff
PCI: 01:04.0, bad id 0xffffffff
PCI: 01:05.0, bad id 0xffffffff
PCI: 01:06.0, bad id 0xffffffff
PCI: 01:07.0, bad id 0xffffffff
malloc Enter, size 1092, free_mem_ptr 00142ccc
malloc 00142ccc
PCI: 01:08.0 [14e4/4318] enabled
PCI: 01:09.0, bad id 0xffffffff
malloc Enter, size 1092, free_mem_ptr 00143110
malloc 00143110
PCI: 01:0a.0 [104c/8024] enabled
PCI: 01:0b.0, bad id 0xffffffff
PCI: 01:0c.0, bad id 0xffffffff
PCI: 01:0d.0, bad id 0xffffffff
PCI: 01:0e.0, bad id 0xffffffff
PCI: 01:0f.0, bad id 0xffffffff
PCI: 01:10.0, bad id 0xffffffff
PCI: 01:11.0, bad id 0xffffffff
PCI: 01:12.0, bad id 0xffffffff
PCI: 01:13.0, bad id 0xffffffff
PCI: 01:14.0, bad id 0xffffffff
PCI: 01:15.0, bad id 0xffffffff
PCI: 01:16.0, bad id 0xffffffff
PCI: 01:17.0, bad id 0xffffffff
PCI: 01:18.0, bad id 0xffffffff
PCI: 01:19.0, bad id 0xffffffff
PCI: 01:1a.0, bad id 0xffffffff
PCI: 01:1b.0, bad id 0xffffffff
PCI: 01:1c.0, bad id 0xffffffff
PCI: 01:1d.0, bad id 0xffffffff
PCI: 01:1e.0, bad id 0xffffffff
PCI: 01:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=001
do_pci_scan_bridge returns max 1
do_pci_scan_bridge for PCI: 00:0a.0
PCI: pci_scan_bus for bus 02
PCI: 02:00.0, bad id 0xffffffff
PCI: 02:01.0, bad id 0xffffffff
PCI: 02:02.0, bad id 0xffffffff
PCI: 02:03.0, bad id 0xffffffff
PCI: 02:04.0, bad id 0xffffffff
PCI: 02:05.0, bad id 0xffffffff
PCI: 02:06.0, bad id 0xffffffff
PCI: 02:07.0, bad id 0xffffffff
PCI: 02:08.0, bad id 0xffffffff
PCI: 02:09.0, bad id 0xffffffff
PCI: 02:0a.0, bad id 0xffffffff
PCI: 02:0b.0, bad id 0xffffffff
PCI: 02:0c.0, bad id 0xffffffff
PCI: 02:0d.0, bad id 0xffffffff
PCI: 02:0e.0, bad id 0xffffffff
PCI: 02:0f.0, bad id 0xffffffff
PCI: 02:10.0, bad id 0xffffffff
PCI: 02:11.0, bad id 0xffffffff
PCI: 02:12.0, bad id 0xffffffff
PCI: 02:13.0, bad id 0xffffffff
PCI: 02:14.0, bad id 0xffffffff
PCI: 02:15.0, bad id 0xffffffff
PCI: 02:16.0, bad id 0xffffffff
PCI: 02:17.0, bad id 0xffffffff
PCI: 02:18.0, bad id 0xffffffff
PCI: 02:19.0, bad id 0xffffffff
PCI: 02:1a.0, bad id 0xffffffff
PCI: 02:1b.0, bad id 0xffffffff
PCI: 02:1c.0, bad id 0xffffffff
PCI: 02:1d.0, bad id 0xffffffff
PCI: 02:1e.0, bad id 0xffffffff
PCI: 02:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=002
do_pci_scan_bridge returns max 2
do_pci_scan_bridge for PCI: 00:0b.0
PCI: pci_scan_bus for bus 03
PCI: 03:00.0, bad id 0xffffffff
PCI: 03:01.0, bad id 0xffffffff
PCI: 03:02.0, bad id 0xffffffff
PCI: 03:03.0, bad id 0xffffffff
PCI: 03:04.0, bad id 0xffffffff
PCI: 03:05.0, bad id 0xffffffff
PCI: 03:06.0, bad id 0xffffffff
PCI: 03:07.0, bad id 0xffffffff
PCI: 03:08.0, bad id 0xffffffff
PCI: 03:09.0, bad id 0xffffffff
PCI: 03:0a.0, bad id 0xffffffff
PCI: 03:0b.0, bad id 0xffffffff
PCI: 03:0c.0, bad id 0xffffffff
PCI: 03:0d.0, bad id 0xffffffff
PCI: 03:0e.0, bad id 0xffffffff
PCI: 03:0f.0, bad id 0xffffffff
PCI: 03:10.0, bad id 0xffffffff
PCI: 03:11.0, bad id 0xffffffff
PCI: 03:12.0, bad id 0xffffffff
PCI: 03:13.0, bad id 0xffffffff
PCI: 03:14.0, bad id 0xffffffff
PCI: 03:15.0, bad id 0xffffffff
PCI: 03:16.0, bad id 0xffffffff
PCI: 03:17.0, bad id 0xffffffff
PCI: 03:18.0, bad id 0xffffffff
PCI: 03:19.0, bad id 0xffffffff
PCI: 03:1a.0, bad id 0xffffffff
PCI: 03:1b.0, bad id 0xffffffff
PCI: 03:1c.0, bad id 0xffffffff
PCI: 03:1d.0, bad id 0xffffffff
PCI: 03:1e.0, bad id 0xffffffff
PCI: 03:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=003
do_pci_scan_bridge returns max 3
do_pci_scan_bridge for PCI: 00:0c.0
PCI: pci_scan_bus for bus 04
PCI: 04:00.0, bad id 0xffffffff
PCI: 04:01.0, bad id 0xffffffff
PCI: 04:02.0, bad id 0xffffffff
PCI: 04:03.0, bad id 0xffffffff
PCI: 04:04.0, bad id 0xffffffff
PCI: 04:05.0, bad id 0xffffffff
PCI: 04:06.0, bad id 0xffffffff
PCI: 04:07.0, bad id 0xffffffff
PCI: 04:08.0, bad id 0xffffffff
PCI: 04:09.0, bad id 0xffffffff
PCI: 04:0a.0, bad id 0xffffffff
PCI: 04:0b.0, bad id 0xffffffff
PCI: 04:0c.0, bad id 0xffffffff
PCI: 04:0d.0, bad id 0xffffffff
PCI: 04:0e.0, bad id 0xffffffff
PCI: 04:0f.0, bad id 0xffffffff
PCI: 04:10.0, bad id 0xffffffff
PCI: 04:11.0, bad id 0xffffffff
PCI: 04:12.0, bad id 0xffffffff
PCI: 04:13.0, bad id 0xffffffff
PCI: 04:14.0, bad id 0xffffffff
PCI: 04:15.0, bad id 0xffffffff
PCI: 04:16.0, bad id 0xffffffff
PCI: 04:17.0, bad id 0xffffffff
PCI: 04:18.0, bad id 0xffffffff
PCI: 04:19.0, bad id 0xffffffff
PCI: 04:1a.0, bad id 0xffffffff
PCI: 04:1b.0, bad id 0xffffffff
PCI: 04:1c.0, bad id 0xffffffff
PCI: 04:1d.0, bad id 0xffffffff
PCI: 04:1e.0, bad id 0xffffffff
PCI: 04:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=004
do_pci_scan_bridge returns max 4
do_pci_scan_bridge for PCI: 00:0d.0
PCI: pci_scan_bus for bus 05
PCI: 05:00.0, bad id 0xffffffff
PCI: 05:01.0, bad id 0xffffffff
PCI: 05:02.0, bad id 0xffffffff
PCI: 05:03.0, bad id 0xffffffff
PCI: 05:04.0, bad id 0xffffffff
PCI: 05:05.0, bad id 0xffffffff
PCI: 05:06.0, bad id 0xffffffff
PCI: 05:07.0, bad id 0xffffffff
PCI: 05:08.0, bad id 0xffffffff
PCI: 05:09.0, bad id 0xffffffff
PCI: 05:0a.0, bad id 0xffffffff
PCI: 05:0b.0, bad id 0xffffffff
PCI: 05:0c.0, bad id 0xffffffff
PCI: 05:0d.0, bad id 0xffffffff
PCI: 05:0e.0, bad id 0xffffffff
PCI: 05:0f.0, bad id 0xffffffff
PCI: 05:10.0, bad id 0xffffffff
PCI: 05:11.0, bad id 0xffffffff
PCI: 05:12.0, bad id 0xffffffff
PCI: 05:13.0, bad id 0xffffffff
PCI: 05:14.0, bad id 0xffffffff
PCI: 05:15.0, bad id 0xffffffff
PCI: 05:16.0, bad id 0xffffffff
PCI: 05:17.0, bad id 0xffffffff
PCI: 05:18.0, bad id 0xffffffff
PCI: 05:19.0, bad id 0xffffffff
PCI: 05:1a.0, bad id 0xffffffff
PCI: 05:1b.0, bad id 0xffffffff
PCI: 05:1c.0, bad id 0xffffffff
PCI: 05:1d.0, bad id 0xffffffff
PCI: 05:1e.0, bad id 0xffffffff
PCI: 05:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=005
do_pci_scan_bridge returns max 5
do_pci_scan_bridge for PCI: 00:0e.0
PCI: pci_scan_bus for bus 06
PCI: 06:00.0, bad id 0xffffffff
PCI: 06:01.0, bad id 0xffffffff
PCI: 06:02.0, bad id 0xffffffff
PCI: 06:03.0, bad id 0xffffffff
PCI: 06:04.0, bad id 0xffffffff
PCI: 06:05.0, bad id 0xffffffff
PCI: 06:06.0, bad id 0xffffffff
PCI: 06:07.0, bad id 0xffffffff
PCI: 06:08.0, bad id 0xffffffff
PCI: 06:09.0, bad id 0xffffffff
PCI: 06:0a.0, bad id 0xffffffff
PCI: 06:0b.0, bad id 0xffffffff
PCI: 06:0c.0, bad id 0xffffffff
PCI: 06:0d.0, bad id 0xffffffff
PCI: 06:0e.0, bad id 0xffffffff
PCI: 06:0f.0, bad id 0xffffffff
PCI: 06:10.0, bad id 0xffffffff
PCI: 06:11.0, bad id 0xffffffff
PCI: 06:12.0, bad id 0xffffffff
PCI: 06:13.0, bad id 0xffffffff
PCI: 06:14.0, bad id 0xffffffff
PCI: 06:15.0, bad id 0xffffffff
PCI: 06:16.0, bad id 0xffffffff
PCI: 06:17.0, bad id 0xffffffff
PCI: 06:18.0, bad id 0xffffffff
PCI: 06:19.0, bad id 0xffffffff
PCI: 06:1a.0, bad id 0xffffffff
PCI: 06:1b.0, bad id 0xffffffff
PCI: 06:1c.0, bad id 0xffffffff
PCI: 06:1d.0, bad id 0xffffffff
PCI: 06:1e.0, bad id 0xffffffff
PCI: 06:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=006
do_pci_scan_bridge returns max 6
do_pci_scan_bridge for PCI: 00:0f.0
PCI: pci_scan_bus for bus 07
malloc Enter, size 1092, free_mem_ptr 00143554
malloc 00143554
PCI: 07:00.0 [10de/0392] enabled
PCI: 07:01.0, bad id 0xffffffff
PCI: 07:02.0, bad id 0xffffffff
PCI: 07:03.0, bad id 0xffffffff
PCI: 07:04.0, bad id 0xffffffff
PCI: 07:05.0, bad id 0xffffffff
PCI: 07:06.0, bad id 0xffffffff
PCI: 07:07.0, bad id 0xffffffff
PCI: 07:08.0, bad id 0xffffffff
PCI: 07:09.0, bad id 0xffffffff
PCI: 07:0a.0, bad id 0xffffffff
PCI: 07:0b.0, bad id 0xffffffff
PCI: 07:0c.0, bad id 0xffffffff
PCI: 07:0d.0, bad id 0xffffffff
PCI: 07:0e.0, bad id 0xffffffff
PCI: 07:0f.0, bad id 0xffffffff
PCI: 07:10.0, bad id 0xffffffff
PCI: 07:11.0, bad id 0xffffffff
PCI: 07:12.0, bad id 0xffffffff
PCI: 07:13.0, bad id 0xffffffff
PCI: 07:14.0, bad id 0xffffffff
PCI: 07:15.0, bad id 0xffffffff
PCI: 07:16.0, bad id 0xffffffff
PCI: 07:17.0, bad id 0xffffffff
PCI: 07:18.0, bad id 0xffffffff
PCI: 07:19.0, bad id 0xffffffff
PCI: 07:1a.0, bad id 0xffffffff
PCI: 07:1b.0, bad id 0xffffffff
PCI: 07:1c.0, bad id 0xffffffff
PCI: 07:1d.0, bad id 0xffffffff
PCI: 07:1e.0, bad id 0xffffffff
PCI: 07:1f.0, bad id 0xffffffff
PCI: pci_scan_bus returning with max=007
do_pci_scan_bridge returns max 7
PCI: pci_scan_bus returning with max=007
PCI: pci_scan_bus returning with max=007
PCI_DOMAIN: 0000 passpw: enabled
scan_static_bus for Root Device done
done
Setting up VGA for PCI: 07:00.0
Setting PCI_BRIDGE_CTL_VGA for bridge PCI: 00:0f.0
Setting PCI_BRIDGE_CTL_VGA for bridge PCI: 00:18.0
Setting PCI_BRIDGE_CTL_VGA for bridge PCI_DOMAIN: 0000
Setting PCI_BRIDGE_CTL_VGA for bridge Root Device
Allocating resources...
Reading resources...
Root Device read_resources bus 0 link: 0
APIC_CLUSTER: 0 read_resources bus 0 link: 0
APIC: 00 missing read_resources
APIC: 01 missing read_resources
APIC_CLUSTER: 0 read_resources bus 0 link: 0 done
PCI_DOMAIN: 0000 read_resources bus 0 link: 0
VGA: PCI: 00:18.0 (aka node 0) link 0 has VGA device
PCI: 00:18.0 read_resources bus 0 link: 0
PCI: 00:01.0 read_resources bus 0 link: 0
PCI: 00:01.0 read_resources bus 0 link: 0 done
PCI: 00:01.1 read_resources bus 1 link: 0
I2C: 01:50 missing read_resources
I2C: 01:51 missing read_resources
I2C: 01:52 missing read_resources
I2C: 01:53 missing read_resources
I2C: 01:54 missing read_resources
I2C: 01:55 missing read_resources
I2C: 01:56 missing read_resources
I2C: 01:57 missing read_resources
PCI: 00:01.1 read_resources bus 1 link: 0 done
PCI: 00:01.1 read_resources bus 2 link: 1
I2C: 02:51 missing read_resources
PCI: 00:01.1 read_resources bus 2 link: 1 done
PCI: 00:06.0 read_resources bus 1 link: 0
PCI: 00:06.0 read_resources bus 1 link: 0 done
PCI: 00:0a.0 read_resources bus 2 link: 0
PCI: 00:0a.0 read_resources bus 2 link: 0 done
PCI: 00:0b.0 read_resources bus 3 link: 0
PCI: 00:0b.0 read_resources bus 3 link: 0 done
PCI: 00:0c.0 read_resources bus 4 link: 0
PCI: 00:0c.0 read_resources bus 4 link: 0 done
PCI: 00:0d.0 read_resources bus 5 link: 0
PCI: 00:0d.0 read_resources bus 5 link: 0 done
PCI: 00:0e.0 read_resources bus 6 link: 0
PCI: 00:0e.0 read_resources bus 6 link: 0 done
PCI: 00:0f.0 read_resources bus 7 link: 0
PCI: 00:0f.0 read_resources bus 7 link: 0 done
PCI: 00:18.0 read_resources bus 0 link: 0 done
PCI: 00:18.0 read_resources bus 0 link: 1
PCI: 00:18.0 read_resources bus 0 link: 1 done
PCI: 00:18.0 read_resources bus 0 link: 2
PCI: 00:18.0 read_resources bus 0 link: 2 done
PCI_DOMAIN: 0000 read_resources bus 0 link: 0 done
Root Device read_resources bus 0 link: 0 done
Done reading resources.
Show resources in subtree (Root Device)...After reading.
 Root Device links 1 child on link 0 APIC_CLUSTER: 0
  APIC_CLUSTER: 0 links 1 child on link 0 APIC: 00
   APIC: 00 links 0 child on link 0 NULL
   APIC: 01 links 0 child on link 0 NULL
  PCI_DOMAIN: 0000 links 1 child on link 0 PCI: 00:18.0
  PCI_DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffff flags 40040100 index 10000000
  PCI_DOMAIN: 0000 resource base 0 size 0 align 0 gran 0 limit ffffffff flags 40040200 index 10000100
   PCI: 00:18.0 links 3 child on link 0 PCI: 00:00.0
   PCI: 00:18.0 resource base 33 size 0 align 0 gran 0 limit 3000 flags 1 index 1c0
   PCI: 00:18.0 resource base 0 size 0 align 12 gran 12 limit ffff flags 80100 index 0
   PCI: 00:18.0 resource base 0 size 0 align 20 gran 20 limit ffffffffff flags 81200 index 2
   PCI: 00:18.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80200 index 1
   PCI: 00:18.0 resource base a0000 size 20000 align 0 gran 0 limit ffffffff flags c0000200 index 4
    PCI: 00:00.0 links 0 child on link 0 NULL
    PCI: 00:01.0 links 1 child on link 0 PNP: 002e.0
    PCI: 00:01.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff flags 200 index 14
    PCI: 00:01.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c0040100 index 10000000
    PCI: 00:01.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 flags c0040200 index 10000100
    PCI: 00:01.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 flags c0000200 index 3
     PNP: 002e.0 links 0 child on link 0 NULL
     PNP: 002e.0 resource base 11 size 0 align 0 gran 0 limit 0 flags c0000400 index 23
     PNP: 002e.0 resource base 3f0 size 8 align 3 gran 3 limit 7ff flags c0000100 index 60
     PNP: 002e.0 resource base 6 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.0 resource base 2 size 1 align 0 gran 0 limit 0 flags c0000800 index 74
     PNP: 002e.1 links 0 child on link 0 NULL
     PNP: 002e.1 resource base 3f8 size 8 align 3 gran 3 limit 7ff flags c0000100 index 60
     PNP: 002e.1 resource base 4 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.2 links 0 child on link 0 NULL
     PNP: 002e.2 resource base 2f8 size 8 align 3 gran 3 limit 7ff flags c0000100 index 60
     PNP: 002e.2 resource base 3 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.3 links 0 child on link 0 NULL
     PNP: 002e.3 resource base 378 size 8 align 3 gran 3 limit 7ff flags c0000100 index 60
     PNP: 002e.3 resource base 7 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.3 resource base 0 size 1 align 0 gran 0 limit 0 flags 800 index 74
     PNP: 002e.4 links 0 child on link 0 NULL
     PNP: 002e.4 resource base 290 size 8 align 3 gran 3 limit 7ff flags c0000100 index 60
     PNP: 002e.4 resource base 230 size 8 align 3 gran 3 limit 7ff flags c0000100 index 62
     PNP: 002e.4 resource base 9 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.5 links 0 child on link 0 NULL
     PNP: 002e.5 resource base 60 size 1 align 0 gran 0 limit ffffffff flags c0000100 index 60
     PNP: 002e.5 resource base 64 size 1 align 0 gran 0 limit ffffffff flags c0000100 index 62
     PNP: 002e.5 resource base 1 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.6 links 0 child on link 0 NULL
     PNP: 002e.6 resource base c size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.7 links 0 child on link 0 NULL
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags c0000400 index 25
     PNP: 002e.7 resource base 43 size 0 align 0 gran 0 limit 0 flags c0000400 index 26
     PNP: 002e.7 resource base 20 size 0 align 0 gran 0 limit 0 flags c0000400 index 27
     PNP: 002e.7 resource base 81 size 0 align 0 gran 0 limit 0 flags c0000400 index 29
     PNP: 002e.7 resource base 800 size 8 align 3 gran 3 limit 7ff flags c0000100 index 62
     PNP: 002e.7 resource base 820 size 8 align 3 gran 3 limit 7ff flags c0000100 index 64
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags c0000400 index 72
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags c0000400 index b8
     PNP: 002e.7 resource base 1 size 0 align 0 gran 0 limit 0 flags c0000400 index bc
     PNP: 002e.7 resource base 43 size 0 align 0 gran 0 limit 0 flags c0000400 index c1
     PNP: 002e.7 resource base 20 size 0 align 0 gran 0 limit 0 flags c0000400 index c2
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags c0000400 index c9
     PNP: 002e.7 resource base 28 size 0 align 0 gran 0 limit 0 flags c0000400 index f6
     PNP: 002e.8 links 0 child on link 0 NULL
     PNP: 002e.8 resource base 300 size 2 align 1 gran 1 limit 7ff flags c0000100 index 60
     PNP: 002e.8 resource base a size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.9 links 0 child on link 0 NULL
     PNP: 002e.9 resource base 220 size 1 align 0 gran 0 limit ffffffff flags c0000100 index 60
     PNP: 002e.a links 0 child on link 0 NULL
    PCI: 00:01.1 links 2 child on link 0 I2C: 01:50
    PCI: 00:01.1 resource base 0 size 40 align 6 gran 6 limit ffff flags 100 index 10
    PCI: 00:01.1 resource base 0 size 40 align 6 gran 6 limit ffff flags 100 index 20
    PCI: 00:01.1 resource base 0 size 40 align 6 gran 6 limit ffff flags 100 index 24
    PCI: 00:01.1 resource base 0 size 100 align 8 gran 8 limit ffff flags 100 index 60
    PCI: 00:01.1 resource base 0 size 100 align 8 gran 8 limit ffff flags 100 index 64
    PCI: 00:01.1 resource base 0 size 100 align 8 gran 8 limit ffff flags 100 index 68
     I2C: 01:50 links 0 child on link 0 NULL
     I2C: 01:51 links 0 child on link 0 NULL
     I2C: 01:52 links 0 child on link 0 NULL
     I2C: 01:53 links 0 child on link 0 NULL
     I2C: 01:54 links 0 child on link 0 NULL
     I2C: 01:55 links 0 child on link 0 NULL
     I2C: 01:56 links 0 child on link 0 NULL
     I2C: 01:57 links 0 child on link 0 NULL
     I2C: 02:51 links 0 child on link 0 NULL
    PCI: 00:01.2 links 0 child on link 0 NULL
    PCI: 00:01.3 links 0 child on link 0 NULL
    PCI: 00:01.3 resource base 0 size 40000 align 18 gran 18 limit ffffffff flags 200 index 10
    PCI: 00:02.0 links 0 child on link 0 NULL
    PCI: 00:02.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff flags 200 index 10
    PCI: 00:02.1 links 0 child on link 0 NULL
    PCI: 00:02.1 resource base 0 size 100 align 8 gran 8 limit ffffffff flags 200 index 10
    PCI: 00:04.0 links 0 child on link 0 NULL
    PCI: 00:04.0 resource base 0 size 10 align 4 gran 4 limit ffff flags 100 index 20
    PCI: 00:05.0 links 0 child on link 0 NULL
    PCI: 00:05.0 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 10
    PCI: 00:05.0 resource base 0 size 4 align 2 gran 2 limit ffff flags 100 index 14
    PCI: 00:05.0 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 18
    PCI: 00:05.0 resource base 0 size 4 align 2 gran 2 limit ffff flags 100 index 1c
    PCI: 00:05.0 resource base 0 size 10 align 4 gran 4 limit ffff flags 100 index 20
    PCI: 00:05.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff flags 200 index 24
    PCI: 00:05.1 links 0 child on link 0 NULL
    PCI: 00:05.1 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 10
    PCI: 00:05.1 resource base 0 size 4 align 2 gran 2 limit ffff flags 100 index 14
    PCI: 00:05.1 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 18
    PCI: 00:05.1 resource base 0 size 4 align 2 gran 2 limit ffff flags 100 index 1c
    PCI: 00:05.1 resource base 0 size 10 align 4 gran 4 limit ffff flags 100 index 20
    PCI: 00:05.1 resource base 0 size 1000 align 12 gran 12 limit ffffffff flags 200 index 24
    PCI: 00:05.2 links 0 child on link 0 NULL
    PCI: 00:05.2 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 10
    PCI: 00:05.2 resource base 0 size 4 align 2 gran 2 limit ffff flags 100 index 14
    PCI: 00:05.2 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 18
    PCI: 00:05.2 resource base 0 size 4 align 2 gran 2 limit ffff flags 100 index 1c
    PCI: 00:05.2 resource base 0 size 10 align 4 gran 4 limit ffff flags 100 index 20
    PCI: 00:05.2 resource base 0 size 1000 align 12 gran 12 limit ffffffff flags 200 index 24
    PCI: 00:06.0 links 1 child on link 0 PCI: 01:08.0
    PCI: 00:06.0 resource base 0 size 0 align 12 gran 12 limit ffff flags 80102 index 1c
    PCI: 00:06.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 81202 index 24
    PCI: 00:06.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
     PCI: 01:08.0 links 0 child on link 0 NULL
     PCI: 01:08.0 resource base 0 size 2000 align 13 gran 13 limit ffffffff flags 200 index 10
     PCI: 01:0a.0 links 0 child on link 0 NULL
     PCI: 01:0a.0 resource base 0 size 800 align 11 gran 11 limit ffffffff flags 200 index 10
     PCI: 01:0a.0 resource base 0 size 4000 align 14 gran 14 limit ffffffff flags 200 index 14
    PCI: 00:06.1 links 0 child on link 0 NULL
    PCI: 00:06.1 resource base 0 size 4000 align 14 gran 14 limit ffffffff flags 200 index 10
    PCI: 00:08.0 links 0 child on link 0 NULL
    PCI: 00:08.0 resource base 0 size 1000 align 12 gran 12 limit ffffffff flags 200 index 10
    PCI: 00:08.0 resource base 0 size 8 align 3 gran 3 limit ffff flags 100 index 14
    PCI: 00:08.0 resource base 0 size 100 align 8 gran 8 limit ffffffff flags 200 index 18
    PCI: 00:08.0 resource base 0 size 10 align 4 gran 4 limit ffffffff flags 200 index 1c
    PCI: 00:09.0 links 0 child on link 0 NULL
    PCI: 00:0a.0 links 1 child on link 0 NULL
    PCI: 00:0a.0 resource base 0 size 0 align 12 gran 12 limit ffffffff flags 80102 index 1c
    PCI: 00:0a.0 resource base 0 size 0 align 20 gran 20 limit ffffffffffffffff flags 81202 index 24
    PCI: 00:0a.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
    PCI: 00:0b.0 links 1 child on link 0 NULL
    PCI: 00:0b.0 resource base 0 size 0 align 12 gran 12 limit ffffffff flags 80102 index 1c
    PCI: 00:0b.0 resource base 0 size 0 align 20 gran 20 limit ffffffffffffffff flags 81202 index 24
    PCI: 00:0b.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
    PCI: 00:0c.0 links 1 child on link 0 NULL
    PCI: 00:0c.0 resource base 0 size 0 align 12 gran 12 limit ffffffff flags 80102 index 1c
    PCI: 00:0c.0 resource base 0 size 0 align 20 gran 20 limit ffffffffffffffff flags 81202 index 24
    PCI: 00:0c.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
    PCI: 00:0d.0 links 1 child on link 0 NULL
    PCI: 00:0d.0 resource base 0 size 0 align 12 gran 12 limit ffffffff flags 80102 index 1c
    PCI: 00:0d.0 resource base 0 size 0 align 20 gran 20 limit ffffffffffffffff flags 81202 index 24
    PCI: 00:0d.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
    PCI: 00:0e.0 links 1 child on link 0 NULL
    PCI: 00:0e.0 resource base 0 size 0 align 12 gran 12 limit ffffffff flags 80102 index 1c
    PCI: 00:0e.0 resource base 0 size 0 align 20 gran 20 limit ffffffffffffffff flags 81202 index 24
    PCI: 00:0e.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
    PCI: 00:0f.0 links 1 child on link 0 PCI: 07:00.0
    PCI: 00:0f.0 resource base 0 size 0 align 12 gran 12 limit ffffffff flags 80102 index 1c
    PCI: 00:0f.0 resource base 0 size 0 align 20 gran 20 limit ffffffffffffffff flags 81202 index 24
    PCI: 00:0f.0 resource base 0 size 0 align 20 gran 20 limit ffffffff flags 80202 index 20
     PCI: 07:00.0 links 0 child on link 0 NULL
     PCI: 07:00.0 resource base 0 size 1000000 align 24 gran 24 limit ffffffff flags 200 index 10
     PCI: 07:00.0 resource base 0 size 10000000 align 28 gran 28 limit ffffffffffffffff flags 1201 index 14
     PCI: 07:00.0 resource base 0 size 1000000 align 24 gran 24 limit ffffffffffffffff flags 201 index 1c
     PCI: 07:00.0 resource base 0 size 80 align 7 gran 7 limit ffff flags 100 index 24
     PCI: 07:00.0 resource base 0 size 20000 align 17 gran 17 limit ffffffff flags 2200 index 30
   PCI: 00:18.1 links 0 child on link 0 NULL
   PCI: 00:18.2 links 0 child on link 0 NULL
   PCI: 00:18.3 links 0 child on link 0 NULL
   PCI: 00:18.3 resource base 0 size 4000000 align 26 gran 26 limit ffffffff flags 200 index 94
PCI_DOMAIN: 0000 compute_resources_io: base: 0 size: 0 align: 0 gran: 0 limit: ffff
PCI: 00:18.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffff
PCI: 00:06.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffff
PCI: 00:06.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffff done
PCI: 00:0a.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff
PCI: 00:0a.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff done
PCI: 00:0b.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff
PCI: 00:0b.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff done
PCI: 00:0c.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff
PCI: 00:0c.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff done
PCI: 00:0d.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff
PCI: 00:0d.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff done
PCI: 00:0e.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff
PCI: 00:0e.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff done
PCI: 00:0f.0 compute_resources_io: base: 0 size: 0 align: 12 gran: 12 limit: ffffffff
PCI: 07:00.0 24 *  [0x0 - 0x7f] io
PCI: 00:0f.0 compute_resources_io: base: 80 size: 1000 align: 12 gran: 12 limit: ffff done
PCI: 00:0f.0 1c *  [0x0 - 0xfff] io
PCI: 00:01.1 60 *  [0x1000 - 0x10ff] io
PCI: 00:01.1 64 *  [0x1400 - 0x14ff] io
PCI: 00:01.1 68 *  [0x1800 - 0x18ff] io
PCI: 00:01.1 10 *  [0x1c00 - 0x1c3f] io
PCI: 00:01.1 20 *  [0x1c40 - 0x1c7f] io
PCI: 00:01.1 24 *  [0x1c80 - 0x1cbf] io
PCI: 00:04.0 20 *  [0x1cc0 - 0x1ccf] io
PCI: 00:05.0 20 *  [0x1cd0 - 0x1cdf] io
PCI: 00:05.1 20 *  [0x1ce0 - 0x1cef] io
PCI: 00:05.2 20 *  [0x1cf0 - 0x1cff] io
PCI: 00:05.0 10 *  [0x2000 - 0x2007] io
PCI: 00:05.0 18 *  [0x2008 - 0x200f] io
PCI: 00:05.1 10 *  [0x2010 - 0x2017] io
PCI: 00:05.1 18 *  [0x2018 - 0x201f] io
PCI: 00:05.2 10 *  [0x2020 - 0x2027] io
PCI: 00:05.2 18 *  [0x2028 - 0x202f] io
PCI: 00:08.0 14 *  [0x2030 - 0x2037] io
PCI: 00:05.0 14 *  [0x2038 - 0x203b] io
PCI: 00:05.0 1c *  [0x203c - 0x203f] io
PCI: 00:05.1 14 *  [0x2040 - 0x2043] io
PCI: 00:05.1 1c *  [0x2044 - 0x2047] io
PCI: 00:05.2 14 *  [0x2048 - 0x204b] io
PCI: 00:05.2 1c *  [0x204c - 0x204f] io
PCI: 00:18.0 compute_resources_io: base: 2050 size: 3000 align: 12 gran: 12 limit: ffff done
PCI: 00:18.0 00 *  [0x0 - 0x2fff] io
PCI_DOMAIN: 0000 compute_resources_io: base: 3000 size: 3000 align: 12 gran: 0 limit: ffff done
PCI_DOMAIN: 0000 compute_resources_mem: base: 0 size: 0 align: 0 gran: 0 limit: ffffffff
PCI: 00:18.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffff
PCI: 00:06.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:06.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0a.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff
PCI: 00:0a.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff done
PCI: 00:0b.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff
PCI: 00:0b.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff done
PCI: 00:0c.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff
PCI: 00:0c.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff done
PCI: 00:0d.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff
PCI: 00:0d.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff done
PCI: 00:0e.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff
PCI: 00:0e.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff done
PCI: 00:0f.0 compute_resources_prefmem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffffffffffff
PCI: 07:00.0 14 *  [0x0 - 0xfffffff] prefmem
PCI: 00:0f.0 compute_resources_prefmem: base: 10000000 size: 10000000 align: 28 gran: 20 limit: ffffffffffffffff done
PCI: 00:0f.0 24 *  [0x0 - 0xfffffff] prefmem
PCI: 00:18.0 compute_resources_prefmem: base: 10000000 size: 10000000 align: 28 gran: 20 limit: ffffffffff done
PCI: 00:18.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:06.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 01:0a.0 14 *  [0x0 - 0x3fff] mem
PCI: 01:08.0 10 *  [0x4000 - 0x5fff] mem
PCI: 01:0a.0 10 *  [0x6000 - 0x67ff] mem
PCI: 00:06.0 compute_resources_mem: base: 6800 size: 100000 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0a.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:0a.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0b.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:0b.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0c.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:0c.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0d.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:0d.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0e.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 00:0e.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff done
PCI: 00:0f.0 compute_resources_mem: base: 0 size: 0 align: 20 gran: 20 limit: ffffffff
PCI: 07:00.0 10 *  [0x0 - 0xffffff] mem
PCI: 07:00.0 1c *  [0x1000000 - 0x1ffffff] mem
PCI: 07:00.0 30 *  [0x2000000 - 0x201ffff] mem
PCI: 00:0f.0 compute_resources_mem: base: 2020000 size: 2100000 align: 24 gran: 20 limit: ffffffff done
PCI: 00:0f.0 20 *  [0x0 - 0x20fffff] mem
PCI: 00:06.0 20 *  [0x2100000 - 0x21fffff] mem
PCI: 00:01.3 10 *  [0x2200000 - 0x223ffff] mem
PCI: 00:06.1 10 *  [0x2240000 - 0x2243fff] mem
PCI: 00:01.0 14 *  [0x2244000 - 0x2244fff] mem
PCI: 00:02.0 10 *  [0x2245000 - 0x2245fff] mem
PCI: 00:05.0 24 *  [0x2246000 - 0x2246fff] mem
PCI: 00:05.1 24 *  [0x2247000 - 0x2247fff] mem
PCI: 00:05.2 24 *  [0x2248000 - 0x2248fff] mem
PCI: 00:08.0 10 *  [0x2249000 - 0x2249fff] mem
PCI: 00:02.1 10 *  [0x224a000 - 0x224a0ff] mem
PCI: 00:08.0 18 *  [0x224a100 - 0x224a1ff] mem
PCI: 00:08.0 1c *  [0x224a200 - 0x224a20f] mem
PCI: 00:18.0 compute_resources_mem: base: 224a210 size: 2300000 align: 24 gran: 20 limit: ffffffff done
PCI: 00:18.0 02 *  [0x0 - 0xfffffff] prefmem
PCI: 00:18.3 94 *  [0x10000000 - 0x13ffffff] mem
PCI: 00:18.0 01 *  [0x14000000 - 0x162fffff] mem
PCI_DOMAIN: 0000 compute_resources_mem: base: 16300000 size: 16300000 align: 28 gran: 0 limit: ffffffff done
avoid_fixed_resources: PCI_DOMAIN: 0000
avoid_fixed_resources:@PCI_DOMAIN: 0000 10000000 limit 0000ffff
avoid_fixed_resources:@PCI_DOMAIN: 0000 10000100 limit ffffffff
constrain_resources: PCI_DOMAIN: 0000
constrain_resources: PCI: 00:18.0
constrain_resources: PCI: 00:00.0
constrain_resources: PCI: 00:01.0
constrain_resources: PNP: 002e.0
skipping PNP: 002e.0@23 fixed resource, size=0!
constrain_resources: PNP: 002e.1
constrain_resources: PNP: 002e.3
constrain_resources: PNP: 002e.4
constrain_resources: PNP: 002e.5
constrain_resources: PNP: 002e.6
constrain_resources: PNP: 002e.7
skipping PNP: 002e.7@25 fixed resource, size=0!
skipping PNP: 002e.7@26 fixed resource, size=0!
skipping PNP: 002e.7@27 fixed resource, size=0!
skipping PNP: 002e.7@29 fixed resource, size=0!
skipping PNP: 002e.7@72 fixed resource, size=0!
skipping PNP: 002e.7@b8 fixed resource, size=0!
skipping PNP: 002e.7@bc fixed resource, size=0!
skipping PNP: 002e.7@c1 fixed resource, size=0!
skipping PNP: 002e.7@c2 fixed resource, size=0!
skipping PNP: 002e.7@c9 fixed resource, size=0!
skipping PNP: 002e.7@f6 fixed resource, size=0!
constrain_resources: PCI: 00:01.1
constrain_resources: I2C: 01:50
constrain_resources: I2C: 01:51
constrain_resources: I2C: 01:52
constrain_resources: I2C: 01:53
constrain_resources: I2C: 01:54
constrain_resources: I2C: 01:55
constrain_resources: I2C: 01:56
constrain_resources: I2C: 01:57
constrain_resources: I2C: 02:51
constrain_resources: PCI: 00:01.2
constrain_resources: PCI: 00:01.3
constrain_resources: PCI: 00:02.0
constrain_resources: PCI: 00:02.1
constrain_resources: PCI: 00:04.0
constrain_resources: PCI: 00:05.0
constrain_resources: PCI: 00:05.1
constrain_resources: PCI: 00:05.2
constrain_resources: PCI: 00:06.0
constrain_resources: PCI: 01:08.0
constrain_resources: PCI: 01:0a.0
constrain_resources: PCI: 00:06.1
constrain_resources: PCI: 00:08.0
constrain_resources: PCI: 00:0a.0
constrain_resources: PCI: 00:0b.0
constrain_resources: PCI: 00:0c.0
constrain_resources: PCI: 00:0d.0
constrain_resources: PCI: 00:0e.0
constrain_resources: PCI: 00:0f.0
constrain_resources: PCI: 07:00.0
constrain_resources: PCI: 00:18.1
constrain_resources: PCI: 00:18.2
constrain_resources: PCI: 00:18.3
avoid_fixed_resources2: PCI_DOMAIN: 0000@10000000 limit 0000ffff
	lim->base 00001000 lim->limit 0000ffff
avoid_fixed_resources2: PCI_DOMAIN: 0000@10000100 limit ffffffff
	lim->base 000c0000 lim->limit febfffff
Setting resources...
PCI_DOMAIN: 0000 allocate_resources_io: base:1000 size:3000 align:12 gran:0 limit:ffff
Assigned: PCI: 00:18.0 00 *  [0x1000 - 0x3fff] io
PCI_DOMAIN: 0000 allocate_resources_io: next_base: 4000 size: 3000 align: 12 gran: 0 done
PCI: 00:18.0 allocate_resources_io: base:1000 size:3000 align:12 gran:12 limit:ffff
Assigned: PCI: 00:0f.0 1c *  [0x1000 - 0x1fff] io
Assigned: PCI: 00:01.1 60 *  [0x2000 - 0x20ff] io
Assigned: PCI: 00:01.1 64 *  [0x2400 - 0x24ff] io
Assigned: PCI: 00:01.1 68 *  [0x2800 - 0x28ff] io
Assigned: PCI: 00:01.1 10 *  [0x2c00 - 0x2c3f] io
Assigned: PCI: 00:01.1 20 *  [0x2c40 - 0x2c7f] io
Assigned: PCI: 00:01.1 24 *  [0x2c80 - 0x2cbf] io
Assigned: PCI: 00:04.0 20 *  [0x2cc0 - 0x2ccf] io
Assigned: PCI: 00:05.0 20 *  [0x2cd0 - 0x2cdf] io
Assigned: PCI: 00:05.1 20 *  [0x2ce0 - 0x2cef] io
Assigned: PCI: 00:05.2 20 *  [0x2cf0 - 0x2cff] io
Assigned: PCI: 00:05.0 10 *  [0x3000 - 0x3007] io
Assigned: PCI: 00:05.0 18 *  [0x3008 - 0x300f] io
Assigned: PCI: 00:05.1 10 *  [0x3010 - 0x3017] io
Assigned: PCI: 00:05.1 18 *  [0x3018 - 0x301f] io
Assigned: PCI: 00:05.2 10 *  [0x3020 - 0x3027] io
Assigned: PCI: 00:05.2 18 *  [0x3028 - 0x302f] io
Assigned: PCI: 00:08.0 14 *  [0x3030 - 0x3037] io
Assigned: PCI: 00:05.0 14 *  [0x3038 - 0x303b] io
Assigned: PCI: 00:05.0 1c *  [0x303c - 0x303f] io
Assigned: PCI: 00:05.1 14 *  [0x3040 - 0x3043] io
Assigned: PCI: 00:05.1 1c *  [0x3044 - 0x3047] io
Assigned: PCI: 00:05.2 14 *  [0x3048 - 0x304b] io
Assigned: PCI: 00:05.2 1c *  [0x304c - 0x304f] io
PCI: 00:18.0 allocate_resources_io: next_base: 3050 size: 3000 align: 12 gran: 12 done
PCI: 00:06.0 allocate_resources_io: base:ffff size:0 align:12 gran:12 limit:ffff
PCI: 00:06.0 allocate_resources_io: next_base: ffff size: 0 align: 12 gran: 12 done
PCI: 00:0a.0 allocate_resources_io: base:ffff size:0 align:12 gran:12 limit:ffff
PCI: 00:0a.0 allocate_resources_io: next_base: ffff size: 0 align: 12 gran: 12 done
PCI: 00:0b.0 allocate_resources_io: base:ffff size:0 align:12 gran:12 limit:ffff
PCI: 00:0b.0 allocate_resources_io: next_base: ffff size: 0 align: 12 gran: 12 done
PCI: 00:0c.0 allocate_resources_io: base:ffff size:0 align:12 gran:12 limit:ffff
PCI: 00:0c.0 allocate_resources_io: next_base: ffff size: 0 align: 12 gran: 12 done
PCI: 00:0d.0 allocate_resources_io: base:ffff size:0 align:12 gran:12 limit:ffff
PCI: 00:0d.0 allocate_resources_io: next_base: ffff size: 0 align: 12 gran: 12 done
PCI: 00:0e.0 allocate_resources_io: base:ffff size:0 align:12 gran:12 limit:ffff
PCI: 00:0e.0 allocate_resources_io: next_base: ffff size: 0 align: 12 gran: 12 done
PCI: 00:0f.0 allocate_resources_io: base:1000 size:1000 align:12 gran:12 limit:ffff
Assigned: PCI: 07:00.0 24 *  [0x1000 - 0x107f] io
PCI: 00:0f.0 allocate_resources_io: next_base: 1080 size: 1000 align: 12 gran: 12 done
PCI_DOMAIN: 0000 allocate_resources_mem: base:e0000000 size:16300000 align:28 gran:0 limit:febfffff
Assigned: PCI: 00:18.0 02 *  [0xe0000000 - 0xefffffff] prefmem
Assigned: PCI: 00:18.3 94 *  [0xf0000000 - 0xf3ffffff] mem
Assigned: PCI: 00:18.0 01 *  [0xf4000000 - 0xf62fffff] mem
PCI_DOMAIN: 0000 allocate_resources_mem: next_base: f6300000 size: 16300000 align: 28 gran: 0 done
PCI: 00:18.0 allocate_resources_prefmem: base:e0000000 size:10000000 align:28 gran:20 limit:febfffff
Assigned: PCI: 00:0f.0 24 *  [0xe0000000 - 0xefffffff] prefmem
PCI: 00:18.0 allocate_resources_prefmem: next_base: f0000000 size: 10000000 align: 28 gran: 20 done
PCI: 00:06.0 allocate_resources_prefmem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:06.0 allocate_resources_prefmem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0a.0 allocate_resources_prefmem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0a.0 allocate_resources_prefmem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0b.0 allocate_resources_prefmem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0b.0 allocate_resources_prefmem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0c.0 allocate_resources_prefmem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0c.0 allocate_resources_prefmem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0d.0 allocate_resources_prefmem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0d.0 allocate_resources_prefmem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0e.0 allocate_resources_prefmem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0e.0 allocate_resources_prefmem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0f.0 allocate_resources_prefmem: base:e0000000 size:10000000 align:28 gran:20 limit:febfffff
Assigned: PCI: 07:00.0 14 *  [0xe0000000 - 0xefffffff] prefmem
PCI: 00:0f.0 allocate_resources_prefmem: next_base: f0000000 size: 10000000 align: 28 gran: 20 done
PCI: 00:18.0 allocate_resources_mem: base:f4000000 size:2300000 align:24 gran:20 limit:febfffff
Assigned: PCI: 00:0f.0 20 *  [0xf4000000 - 0xf60fffff] mem
Assigned: PCI: 00:06.0 20 *  [0xf6100000 - 0xf61fffff] mem
Assigned: PCI: 00:01.3 10 *  [0xf6200000 - 0xf623ffff] mem
Assigned: PCI: 00:06.1 10 *  [0xf6240000 - 0xf6243fff] mem
Assigned: PCI: 00:01.0 14 *  [0xf6244000 - 0xf6244fff] mem
Assigned: PCI: 00:02.0 10 *  [0xf6245000 - 0xf6245fff] mem
Assigned: PCI: 00:05.0 24 *  [0xf6246000 - 0xf6246fff] mem
Assigned: PCI: 00:05.1 24 *  [0xf6247000 - 0xf6247fff] mem
Assigned: PCI: 00:05.2 24 *  [0xf6248000 - 0xf6248fff] mem
Assigned: PCI: 00:08.0 10 *  [0xf6249000 - 0xf6249fff] mem
Assigned: PCI: 00:02.1 10 *  [0xf624a000 - 0xf624a0ff] mem
Assigned: PCI: 00:08.0 18 *  [0xf624a100 - 0xf624a1ff] mem
Assigned: PCI: 00:08.0 1c *  [0xf624a200 - 0xf624a20f] mem
PCI: 00:18.0 allocate_resources_mem: next_base: f624a210 size: 2300000 align: 24 gran: 20 done
PCI: 00:06.0 allocate_resources_mem: base:f6100000 size:100000 align:20 gran:20 limit:febfffff
Assigned: PCI: 01:0a.0 14 *  [0xf6100000 - 0xf6103fff] mem
Assigned: PCI: 01:08.0 10 *  [0xf6104000 - 0xf6105fff] mem
Assigned: PCI: 01:0a.0 10 *  [0xf6106000 - 0xf61067ff] mem
PCI: 00:06.0 allocate_resources_mem: next_base: f6106800 size: 100000 align: 20 gran: 20 done
PCI: 00:0a.0 allocate_resources_mem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0a.0 allocate_resources_mem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0b.0 allocate_resources_mem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0b.0 allocate_resources_mem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0c.0 allocate_resources_mem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0c.0 allocate_resources_mem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0d.0 allocate_resources_mem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0d.0 allocate_resources_mem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0e.0 allocate_resources_mem: base:febfffff size:0 align:20 gran:20 limit:febfffff
PCI: 00:0e.0 allocate_resources_mem: next_base: febfffff size: 0 align: 20 gran: 20 done
PCI: 00:0f.0 allocate_resources_mem: base:f4000000 size:2100000 align:24 gran:20 limit:febfffff
Assigned: PCI: 07:00.0 10 *  [0xf4000000 - 0xf4ffffff] mem
Assigned: PCI: 07:00.0 1c *  [0xf5000000 - 0xf5ffffff] mem
Assigned: PCI: 07:00.0 30 *  [0xf6000000 - 0xf601ffff] mem
PCI: 00:0f.0 allocate_resources_mem: next_base: f6020000 size: 2100000 align: 24 gran: 20 done
Root Device assign_resources, bus 0 link: 0
 split: 64K table at =bfff0000
0: mmio_basek=00300000, basek=00400000, limitk=00500000
PCI_DOMAIN: 0000 assign_resources, bus 0 link: 0
amdk8_set_resource, enabling legacy VGA IO forwarding for PCI: 00:18.0 link 0x0
PCI: 00:18.0 1c0 <- [0x0000001000 - 0x0000003fff] size 0x00003000 gran 0x0c io <node 0 link 0>
PCI: 00:18.0 1b8 <- [0x00e0000000 - 0x00efffffff] size 0x10000000 gran 0x14 prefmem <node 0 link 0>
PCI: 00:18.0 1b0 <- [0x00f4000000 - 0x00f62fffff] size 0x02300000 gran 0x14 mem <node 0 link 0>
PCI: 00:18.0 1a8 <- [0x00000a0000 - 0x00000bffff] size 0x00020000 gran 0x00 mem <node 0 link 0>
PCI: 00:18.0 assign_resources, bus 0 link: 0
PCI: 00:01.0 14 <- [0x00f6244000 - 0x00f6244fff] size 0x00001000 gran 0x0c mem
PCI: 00:01.0 assign_resources, bus 0 link: 0
PNP: 002e.0 23 <- [0x0000000011 - 0x0000000010] size 0x00000000 gran 0x00 irq
PNP: 002e.0 60 <- [0x00000003f0 - 0x00000003f7] size 0x00000008 gran 0x03 io
PNP: 002e.0 70 <- [0x0000000006 - 0x0000000006] size 0x00000001 gran 0x00 irq
PNP: 002e.0 74 <- [0x0000000002 - 0x0000000002] size 0x00000001 gran 0x00 drq
PNP: 002e.1 60 <- [0x00000003f8 - 0x00000003ff] size 0x00000008 gran 0x03 io
PNP: 002e.1 70 <- [0x0000000004 - 0x0000000004] size 0x00000001 gran 0x00 irq
PNP: 002e.3 60 <- [0x0000000378 - 0x000000037f] size 0x00000008 gran 0x03 io
PNP: 002e.3 70 <- [0x0000000007 - 0x0000000007] size 0x00000001 gran 0x00 irq
ERROR: PNP: 002e.3 74 drq size: 0x0000000001 not assigned
PNP: 002e.4 60 <- [0x0000000290 - 0x0000000297] size 0x00000008 gran 0x03 io
PNP: 002e.4 62 <- [0x0000000230 - 0x0000000237] size 0x00000008 gran 0x03 io
PNP: 002e.4 70 <- [0x0000000009 - 0x0000000009] size 0x00000001 gran 0x00 irq
PNP: 002e.5 60 <- [0x0000000060 - 0x0000000060] size 0x00000001 gran 0x00 io
PNP: 002e.5 62 <- [0x0000000064 - 0x0000000064] size 0x00000001 gran 0x00 io
PNP: 002e.5 70 <- [0x0000000001 - 0x0000000001] size 0x00000001 gran 0x00 irq
PNP: 002e.6 70 <- [0x000000000c - 0x000000000c] size 0x00000001 gran 0x00 irq
PNP: 002e.7 25 <- [0x0000000000 - 0xffffffffffffffff] size 0x00000000 gran 0x00 irq
PNP: 002e.7 26 <- [0x0000000043 - 0x0000000042] size 0x00000000 gran 0x00 irq
PNP: 002e.7 27 <- [0x0000000020 - 0x000000001f] size 0x00000000 gran 0x00 irq
PNP: 002e.7 29 <- [0x0000000081 - 0x0000000080] size 0x00000000 gran 0x00 irq
PNP: 002e.7 62 <- [0x0000000800 - 0x0000000807] size 0x00000008 gran 0x03 io
PNP: 002e.7 64 <- [0x0000000820 - 0x0000000827] size 0x00000008 gran 0x03 io
PNP: 002e.7 72 <- [0x0000000000 - 0xffffffffffffffff] size 0x00000000 gran 0x00 irq
PNP: 002e.7 b8 <- [0x0000000000 - 0xffffffffffffffff] size 0x00000000 gran 0x00 irq
PNP: 002e.7 bc <- [0x0000000001 - 0x0000000000] size 0x00000000 gran 0x00 irq
PNP: 002e.7 c1 <- [0x0000000043 - 0x0000000042] size 0x00000000 gran 0x00 irq
PNP: 002e.7 c2 <- [0x0000000020 - 0x000000001f] size 0x00000000 gran 0x00 irq
PNP: 002e.7 c9 <- [0x0000000000 - 0xffffffffffffffff] size 0x00000000 gran 0x00 irq
PNP: 002e.7 f6 <- [0x0000000028 - 0x0000000027] size 0x00000000 gran 0x00 irq
PCI: 00:01.0 assign_resources, bus 0 link: 0
PCI: 00:01.1 10 <- [0x0000002c00 - 0x0000002c3f] size 0x00000040 gran 0x06 io
PCI: 00:01.1 20 <- [0x0000002c40 - 0x0000002c7f] size 0x00000040 gran 0x06 io
PCI: 00:01.1 24 <- [0x0000002c80 - 0x0000002cbf] size 0x00000040 gran 0x06 io
PCI: 00:01.1 60 <- [0x0000002000 - 0x00000020ff] size 0x00000100 gran 0x08 io
PCI: 00:01.1 64 <- [0x0000002400 - 0x00000024ff] size 0x00000100 gran 0x08 io
PCI: 00:01.1 68 <- [0x0000002800 - 0x00000028ff] size 0x00000100 gran 0x08 io
PCI: 00:01.1 assign_resources, bus 1 link: 0
PCI: 00:01.1 assign_resources, bus 1 link: 0
PCI: 00:01.1 assign_resources, bus 2 link: 1
PCI: 00:01.1 assign_resources, bus 2 link: 1
PCI: 00:01.3 10 <- [0x00f6200000 - 0x00f623ffff] size 0x00040000 gran 0x12 mem
PCI: 00:02.0 10 <- [0x00f6245000 - 0x00f6245fff] size 0x00001000 gran 0x0c mem
PCI: 00:02.1 10 <- [0x00f624a000 - 0x00f624a0ff] size 0x00000100 gran 0x08 mem
PCI: 00:04.0 20 <- [0x0000002cc0 - 0x0000002ccf] size 0x00000010 gran 0x04 io
PCI: 00:05.0 10 <- [0x0000003000 - 0x0000003007] size 0x00000008 gran 0x03 io
PCI: 00:05.0 14 <- [0x0000003038 - 0x000000303b] size 0x00000004 gran 0x02 io
PCI: 00:05.0 18 <- [0x0000003008 - 0x000000300f] size 0x00000008 gran 0x03 io
PCI: 00:05.0 1c <- [0x000000303c - 0x000000303f] size 0x00000004 gran 0x02 io
PCI: 00:05.0 20 <- [0x0000002cd0 - 0x0000002cdf] size 0x00000010 gran 0x04 io
PCI: 00:05.0 24 <- [0x00f6246000 - 0x00f6246fff] size 0x00001000 gran 0x0c mem
PCI: 00:05.1 10 <- [0x0000003010 - 0x0000003017] size 0x00000008 gran 0x03 io
PCI: 00:05.1 14 <- [0x0000003040 - 0x0000003043] size 0x00000004 gran 0x02 io
PCI: 00:05.1 18 <- [0x0000003018 - 0x000000301f] size 0x00000008 gran 0x03 io
PCI: 00:05.1 1c <- [0x0000003044 - 0x0000003047] size 0x00000004 gran 0x02 io
PCI: 00:05.1 20 <- [0x0000002ce0 - 0x0000002cef] size 0x00000010 gran 0x04 io
PCI: 00:05.1 24 <- [0x00f6247000 - 0x00f6247fff] size 0x00001000 gran 0x0c mem
PCI: 00:05.2 10 <- [0x0000003020 - 0x0000003027] size 0x00000008 gran 0x03 io
PCI: 00:05.2 14 <- [0x0000003048 - 0x000000304b] size 0x00000004 gran 0x02 io
PCI: 00:05.2 18 <- [0x0000003028 - 0x000000302f] size 0x00000008 gran 0x03 io
PCI: 00:05.2 1c <- [0x000000304c - 0x000000304f] size 0x00000004 gran 0x02 io
PCI: 00:05.2 20 <- [0x0000002cf0 - 0x0000002cff] size 0x00000010 gran 0x04 io
PCI: 00:05.2 24 <- [0x00f6248000 - 0x00f6248fff] size 0x00001000 gran 0x0c mem
PCI: 00:06.0 1c <- [0x000000ffff - 0x000000fffe] size 0x00000000 gran 0x0c bus 01 io
PCI: 00:06.0 24 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 01 prefmem
PCI: 00:06.0 20 <- [0x00f6100000 - 0x00f61fffff] size 0x00100000 gran 0x14 bus 01 mem
PCI: 00:06.0 assign_resources, bus 1 link: 0
PCI: 01:08.0 10 <- [0x00f6104000 - 0x00f6105fff] size 0x00002000 gran 0x0d mem
PCI: 01:0a.0 10 <- [0x00f6106000 - 0x00f61067ff] size 0x00000800 gran 0x0b mem
PCI: 01:0a.0 14 <- [0x00f6100000 - 0x00f6103fff] size 0x00004000 gran 0x0e mem
PCI: 00:06.0 assign_resources, bus 1 link: 0
PCI: 00:06.1 10 <- [0x00f6240000 - 0x00f6243fff] size 0x00004000 gran 0x0e mem
PCI: 00:08.0 10 <- [0x00f6249000 - 0x00f6249fff] size 0x00001000 gran 0x0c mem
PCI: 00:08.0 14 <- [0x0000003030 - 0x0000003037] size 0x00000008 gran 0x03 io
PCI: 00:08.0 18 <- [0x00f624a100 - 0x00f624a1ff] size 0x00000100 gran 0x08 mem
PCI: 00:08.0 1c <- [0x00f624a200 - 0x00f624a20f] size 0x00000010 gran 0x04 mem
PCI: 00:0a.0 1c <- [0x000000ffff - 0x000000fffe] size 0x00000000 gran 0x0c bus 02 io
PCI: 00:0a.0 24 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 02 prefmem
PCI: 00:0a.0 20 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 02 mem
PCI: 00:0b.0 1c <- [0x000000ffff - 0x000000fffe] size 0x00000000 gran 0x0c bus 03 io
PCI: 00:0b.0 24 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 03 prefmem
PCI: 00:0b.0 20 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 03 mem
PCI: 00:0c.0 1c <- [0x000000ffff - 0x000000fffe] size 0x00000000 gran 0x0c bus 04 io
PCI: 00:0c.0 24 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 04 prefmem
PCI: 00:0c.0 20 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 04 mem
PCI: 00:0d.0 1c <- [0x000000ffff - 0x000000fffe] size 0x00000000 gran 0x0c bus 05 io
PCI: 00:0d.0 24 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 05 prefmem
PCI: 00:0d.0 20 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 05 mem
PCI: 00:0e.0 1c <- [0x000000ffff - 0x000000fffe] size 0x00000000 gran 0x0c bus 06 io
PCI: 00:0e.0 24 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 06 prefmem
PCI: 00:0e.0 20 <- [0x00febfffff - 0x00febffffe] size 0x00000000 gran 0x14 bus 06 mem
PCI: 00:0f.0 1c <- [0x0000001000 - 0x0000001fff] size 0x00001000 gran 0x0c bus 07 io
PCI: 00:0f.0 24 <- [0x00e0000000 - 0x00efffffff] size 0x10000000 gran 0x14 bus 07 prefmem
PCI: 00:0f.0 20 <- [0x00f4000000 - 0x00f60fffff] size 0x02100000 gran 0x14 bus 07 mem
PCI: 00:0f.0 assign_resources, bus 7 link: 0
PCI: 07:00.0 10 <- [0x00f4000000 - 0x00f4ffffff] size 0x01000000 gran 0x18 mem
PCI: 07:00.0 14 <- [0x00e0000000 - 0x00efffffff] size 0x10000000 gran 0x1c prefmem64
PCI: 07:00.0 1c <- [0x00f5000000 - 0x00f5ffffff] size 0x01000000 gran 0x18 mem64
PCI: 07:00.0 24 <- [0x0000001000 - 0x000000107f] size 0x00000080 gran 0x07 io
PCI: 07:00.0 30 <- [0x00f6000000 - 0x00f601ffff] size 0x00020000 gran 0x11 romem
PCI: 00:0f.0 assign_resources, bus 7 link: 0
PCI: 00:18.0 assign_resources, bus 0 link: 0
PCI: 00:18.3 94 <- [0x00f0000000 - 0x00f3ffffff] size 0x04000000 gran 0x1a mem <gart>
PCI_DOMAIN: 0000 assign_resources, bus 0 link: 0
Root Device assign_resources, bus 0 link: 0
Done setting resources.
Show resources in subtree (Root Device)...After assigning values.
 Root Device links 1 child on link 0 APIC_CLUSTER: 0
  APIC_CLUSTER: 0 links 1 child on link 0 APIC: 00
   APIC: 00 links 0 child on link 0 NULL
   APIC: 01 links 0 child on link 0 NULL
  PCI_DOMAIN: 0000 links 1 child on link 0 PCI: 00:18.0
  PCI_DOMAIN: 0000 resource base 1000 size 3000 align 12 gran 0 limit ffff flags 40040100 index 10000000
  PCI_DOMAIN: 0000 resource base e0000000 size 16300000 align 28 gran 0 limit febfffff flags 40040200 index 10000100
  PCI_DOMAIN: 0000 resource base 0 size a0000 align 0 gran 0 limit 0 flags e0004200 index 10
  PCI_DOMAIN: 0000 resource base c0000 size bff40000 align 0 gran 0 limit 0 flags e0004200 index 20
  PCI_DOMAIN: 0000 resource base 100000000 size 40000000 align 0 gran 0 limit 0 flags e0004200 index 30
   PCI: 00:18.0 links 3 child on link 0 PCI: 00:00.0
   PCI: 00:18.0 resource base 1000 size 3000 align 12 gran 12 limit ffff flags 60080100 index 1c0
   PCI: 00:18.0 resource base e0000000 size 10000000 align 28 gran 20 limit febfffff flags 60081200 index 1b8
   PCI: 00:18.0 resource base f4000000 size 2300000 align 24 gran 20 limit febfffff flags 60080200 index 1b0
   PCI: 00:18.0 resource base a0000 size 20000 align 0 gran 0 limit ffffffff flags e0000200 index 1a8
    PCI: 00:00.0 links 0 child on link 0 NULL
    PCI: 00:01.0 links 1 child on link 0 PNP: 002e.0
    PCI: 00:01.0 resource base f6244000 size 1000 align 12 gran 12 limit febfffff flags 60000200 index 14
    PCI: 00:01.0 resource base 0 size 1000 align 0 gran 0 limit 0 flags c0040100 index 10000000
    PCI: 00:01.0 resource base ff800000 size 800000 align 0 gran 0 limit 0 flags c0040200 index 10000100
    PCI: 00:01.0 resource base fec00000 size 1000 align 0 gran 0 limit 0 flags c0000200 index 3
     PNP: 002e.0 links 0 child on link 0 NULL
     PNP: 002e.0 resource base 11 size 0 align 0 gran 0 limit 0 flags e0000400 index 23
     PNP: 002e.0 resource base 3f0 size 8 align 3 gran 3 limit 7ff flags e0000100 index 60
     PNP: 002e.0 resource base 6 size 1 align 0 gran 0 limit 0 flags e0000400 index 70
     PNP: 002e.0 resource base 2 size 1 align 0 gran 0 limit 0 flags e0000800 index 74
     PNP: 002e.1 links 0 child on link 0 NULL
     PNP: 002e.1 resource base 3f8 size 8 align 3 gran 3 limit 7ff flags e0000100 index 60
     PNP: 002e.1 resource base 4 size 1 align 0 gran 0 limit 0 flags e0000400 index 70
     PNP: 002e.2 links 0 child on link 0 NULL
     PNP: 002e.2 resource base 2f8 size 8 align 3 gran 3 limit 7ff flags c0000100 index 60
     PNP: 002e.2 resource base 3 size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.3 links 0 child on link 0 NULL
     PNP: 002e.3 resource base 378 size 8 align 3 gran 3 limit 7ff flags e0000100 index 60
     PNP: 002e.3 resource base 7 size 1 align 0 gran 0 limit 0 flags e0000400 index 70
     PNP: 002e.3 resource base 0 size 1 align 0 gran 0 limit 0 flags 800 index 74
     PNP: 002e.4 links 0 child on link 0 NULL
     PNP: 002e.4 resource base 290 size 8 align 3 gran 3 limit 7ff flags e0000100 index 60
     PNP: 002e.4 resource base 230 size 8 align 3 gran 3 limit 7ff flags e0000100 index 62
     PNP: 002e.4 resource base 9 size 1 align 0 gran 0 limit 0 flags e0000400 index 70
     PNP: 002e.5 links 0 child on link 0 NULL
     PNP: 002e.5 resource base 60 size 1 align 0 gran 0 limit ffffffff flags e0000100 index 60
     PNP: 002e.5 resource base 64 size 1 align 0 gran 0 limit ffffffff flags e0000100 index 62
     PNP: 002e.5 resource base 1 size 1 align 0 gran 0 limit 0 flags e0000400 index 70
     PNP: 002e.6 links 0 child on link 0 NULL
     PNP: 002e.6 resource base c size 1 align 0 gran 0 limit 0 flags e0000400 index 70
     PNP: 002e.7 links 0 child on link 0 NULL
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags e0000400 index 25
     PNP: 002e.7 resource base 43 size 0 align 0 gran 0 limit 0 flags e0000400 index 26
     PNP: 002e.7 resource base 20 size 0 align 0 gran 0 limit 0 flags e0000400 index 27
     PNP: 002e.7 resource base 81 size 0 align 0 gran 0 limit 0 flags e0000400 index 29
     PNP: 002e.7 resource base 800 size 8 align 3 gran 3 limit 7ff flags e0000100 index 62
     PNP: 002e.7 resource base 820 size 8 align 3 gran 3 limit 7ff flags e0000100 index 64
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags e0000400 index 72
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags e0000400 index b8
     PNP: 002e.7 resource base 1 size 0 align 0 gran 0 limit 0 flags e0000400 index bc
     PNP: 002e.7 resource base 43 size 0 align 0 gran 0 limit 0 flags e0000400 index c1
     PNP: 002e.7 resource base 20 size 0 align 0 gran 0 limit 0 flags e0000400 index c2
     PNP: 002e.7 resource base 0 size 0 align 0 gran 0 limit 0 flags e0000400 index c9
     PNP: 002e.7 resource base 28 size 0 align 0 gran 0 limit 0 flags e0000400 index f6
     PNP: 002e.8 links 0 child on link 0 NULL
     PNP: 002e.8 resource base 300 size 2 align 1 gran 1 limit 7ff flags c0000100 index 60
     PNP: 002e.8 resource base a size 1 align 0 gran 0 limit 0 flags c0000400 index 70
     PNP: 002e.9 links 0 child on link 0 NULL
     PNP: 002e.9 resource base 220 size 1 align 0 gran 0 limit ffffffff flags c0000100 index 60
     PNP: 002e.a links 0 child on link 0 NULL
    PCI: 00:01.1 links 2 child on link 0 I2C: 01:50
    PCI: 00:01.1 resource base 2c00 size 40 align 6 gran 6 limit ffff flags 60000100 index 10
    PCI: 00:01.1 resource base 2c40 size 40 align 6 gran 6 limit ffff flags 60000100 index 20
    PCI: 00:01.1 resource base 2c80 size 40 align 6 gran 6 limit ffff flags 60000100 index 24
    PCI: 00:01.1 resource base 2000 size 100 align 8 gran 8 limit ffff flags 60000100 index 60
    PCI: 00:01.1 resource base 2400 size 100 align 8 gran 8 limit ffff flags 60000100 index 64
    PCI: 00:01.1 resource base 2800 size 100 align 8 gran 8 limit ffff flags 60000100 index 68
     I2C: 01:50 links 0 child on link 0 NULL
     I2C: 01:51 links 0 child on link 0 NULL
     I2C: 01:52 links 0 child on link 0 NULL
     I2C: 01:53 links 0 child on link 0 NULL
     I2C: 01:54 links 0 child on link 0 NULL
     I2C: 01:55 links 0 child on link 0 NULL
     I2C: 01:56 links 0 child on link 0 NULL
     I2C: 01:57 links 0 child on link 0 NULL
     I2C: 02:51 links 0 child on link 0 NULL
    PCI: 00:01.2 links 0 child on link 0 NULL
    PCI: 00:01.3 links 0 child on link 0 NULL
    PCI: 00:01.3 resource base f6200000 size 40000 align 18 gran 18 limit febfffff flags 60000200 index 10
    PCI: 00:02.0 links 0 child on link 0 NULL
    PCI: 00:02.0 resource base f6245000 size 1000 align 12 gran 12 limit febfffff flags 60000200 index 10
    PCI: 00:02.1 links 0 child on link 0 NULL
    PCI: 00:02.1 resource base f624a000 size 100 align 8 gran 8 limit febfffff flags 60000200 index 10
    PCI: 00:04.0 links 0 child on link 0 NULL
    PCI: 00:04.0 resource base 2cc0 size 10 align 4 gran 4 limit ffff flags 60000100 index 20
    PCI: 00:05.0 links 0 child on link 0 NULL
    PCI: 00:05.0 resource base 3000 size 8 align 3 gran 3 limit ffff flags 60000100 index 10
    PCI: 00:05.0 resource base 3038 size 4 align 2 gran 2 limit ffff flags 60000100 index 14
    PCI: 00:05.0 resource base 3008 size 8 align 3 gran 3 limit ffff flags 60000100 index 18
    PCI: 00:05.0 resource base 303c size 4 align 2 gran 2 limit ffff flags 60000100 index 1c
    PCI: 00:05.0 resource base 2cd0 size 10 align 4 gran 4 limit ffff flags 60000100 index 20
    PCI: 00:05.0 resource base f6246000 size 1000 align 12 gran 12 limit febfffff flags 60000200 index 24
    PCI: 00:05.1 links 0 child on link 0 NULL
    PCI: 00:05.1 resource base 3010 size 8 align 3 gran 3 limit ffff flags 60000100 index 10
    PCI: 00:05.1 resource base 3040 size 4 align 2 gran 2 limit ffff flags 60000100 index 14
    PCI: 00:05.1 resource base 3018 size 8 align 3 gran 3 limit ffff flags 60000100 index 18
    PCI: 00:05.1 resource base 3044 size 4 align 2 gran 2 limit ffff flags 60000100 index 1c
    PCI: 00:05.1 resource base 2ce0 size 10 align 4 gran 4 limit ffff flags 60000100 index 20
    PCI: 00:05.1 resource base f6247000 size 1000 align 12 gran 12 limit febfffff flags 60000200 index 24
    PCI: 00:05.2 links 0 child on link 0 NULL
    PCI: 00:05.2 resource base 3020 size 8 align 3 gran 3 limit ffff flags 60000100 index 10
    PCI: 00:05.2 resource base 3048 size 4 align 2 gran 2 limit ffff flags 60000100 index 14
    PCI: 00:05.2 resource base 3028 size 8 align 3 gran 3 limit ffff flags 60000100 index 18
    PCI: 00:05.2 resource base 304c size 4 align 2 gran 2 limit ffff flags 60000100 index 1c
    PCI: 00:05.2 resource base 2cf0 size 10 align 4 gran 4 limit ffff flags 60000100 index 20
    PCI: 00:05.2 resource base f6248000 size 1000 align 12 gran 12 limit febfffff flags 60000200 index 24
    PCI: 00:06.0 links 1 child on link 0 PCI: 01:08.0
    PCI: 00:06.0 resource base ffff size 0 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:06.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:06.0 resource base f6100000 size 100000 align 20 gran 20 limit febfffff flags 60080202 index 20
     PCI: 01:08.0 links 0 child on link 0 NULL
     PCI: 01:08.0 resource base f6104000 size 2000 align 13 gran 13 limit febfffff flags 60000200 index 10
     PCI: 01:0a.0 links 0 child on link 0 NULL
     PCI: 01:0a.0 resource base f6106000 size 800 align 11 gran 11 limit febfffff flags 60000200 index 10
     PCI: 01:0a.0 resource base f6100000 size 4000 align 14 gran 14 limit febfffff flags 60000200 index 14
    PCI: 00:06.1 links 0 child on link 0 NULL
    PCI: 00:06.1 resource base f6240000 size 4000 align 14 gran 14 limit febfffff flags 60000200 index 10
    PCI: 00:08.0 links 0 child on link 0 NULL
    PCI: 00:08.0 resource base f6249000 size 1000 align 12 gran 12 limit febfffff flags 60000200 index 10
    PCI: 00:08.0 resource base 3030 size 8 align 3 gran 3 limit ffff flags 60000100 index 14
    PCI: 00:08.0 resource base f624a100 size 100 align 8 gran 8 limit febfffff flags 60000200 index 18
    PCI: 00:08.0 resource base f624a200 size 10 align 4 gran 4 limit febfffff flags 60000200 index 1c
    PCI: 00:09.0 links 0 child on link 0 NULL
    PCI: 00:0a.0 links 1 child on link 0 NULL
    PCI: 00:0a.0 resource base ffff size 0 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:0a.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:0a.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60080202 index 20
    PCI: 00:0b.0 links 1 child on link 0 NULL
    PCI: 00:0b.0 resource base ffff size 0 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:0b.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:0b.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60080202 index 20
    PCI: 00:0c.0 links 1 child on link 0 NULL
    PCI: 00:0c.0 resource base ffff size 0 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:0c.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:0c.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60080202 index 20
    PCI: 00:0d.0 links 1 child on link 0 NULL
    PCI: 00:0d.0 resource base ffff size 0 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:0d.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:0d.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60080202 index 20
    PCI: 00:0e.0 links 1 child on link 0 NULL
    PCI: 00:0e.0 resource base ffff size 0 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:0e.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:0e.0 resource base febfffff size 0 align 20 gran 20 limit febfffff flags 60080202 index 20
    PCI: 00:0f.0 links 1 child on link 0 PCI: 07:00.0
    PCI: 00:0f.0 resource base 1000 size 1000 align 12 gran 12 limit ffff flags 60080102 index 1c
    PCI: 00:0f.0 resource base e0000000 size 10000000 align 28 gran 20 limit febfffff flags 60081202 index 24
    PCI: 00:0f.0 resource base f4000000 size 2100000 align 24 gran 20 limit febfffff flags 60080202 index 20
     PCI: 07:00.0 links 0 child on link 0 NULL
     PCI: 07:00.0 resource base f4000000 size 1000000 align 24 gran 24 limit febfffff flags 60000200 index 10
     PCI: 07:00.0 resource base e0000000 size 10000000 align 28 gran 28 limit febfffff flags 60001201 index 14
     PCI: 07:00.0 resource base f5000000 size 1000000 align 24 gran 24 limit febfffff flags 60000201 index 1c
     PCI: 07:00.0 resource base 1000 size 80 align 7 gran 7 limit ffff flags 60000100 index 24
     PCI: 07:00.0 resource base f6000000 size 20000 align 17 gran 17 limit febfffff flags 60002200 index 30
   PCI: 00:18.1 links 0 child on link 0 NULL
   PCI: 00:18.2 links 0 child on link 0 NULL
   PCI: 00:18.3 links 0 child on link 0 NULL
   PCI: 00:18.3 resource base f0000000 size 4000000 align 26 gran 26 limit febfffff flags 60000200 index 94
Done allocating resources.
Enabling resources...
PCI: 00:18.0 cmd <- 00
PCI: 00:00.0 subsystem <- 1022/2b80
PCI: 00:00.0 cmd <- 06
PCI: 00:01.0 subsystem <- 1022/2b80
PCI: 00:01.0 cmd <- 0f
mcp55 lpc decode:PNP: 002e.0, base=0x000003f0, end=0x000003f7
mcp55 lpc decode:PNP: 002e.1, base=0x000003f8, end=0x000003ff
mcp55 lpc decode:PNP: 002e.3, base=0x00000378, end=0x0000037f
mcp55 lpc decode:PNP: 002e.4, base=0x00000290, end=0x00000297
mcp55 lpc decode:PNP: 002e.4, base=0x00000230, end=0x00000237
mcp55 lpc decode:PNP: 002e.5, base=0x00000060, end=0x00000060
mcp55 lpc decode:PNP: 002e.5, base=0x00000064, end=0x00000064
mcp55 lpc decode:PNP: 002e.7, base=0x00000800, end=0x00000807
mcp55 lpc decode:PNP: 002e.7, base=0x00000820, end=0x00000827
PCI: 00:01.1 subsystem <- 1022/2b80
PCI: 00:01.1 cmd <- 01
PCI: 00:01.2 cmd <- 400
PCI: 00:01.3 cmd <- 02
PCI: 00:02.0 subsystem <- 1022/2b80
PCI: 00:02.0 cmd <- 02
PCI: 00:02.1 subsystem <- 1022/2b80
PCI: 00:02.1 cmd <- 02
PCI: 00:04.0 subsystem <- 1022/2b80
PCI: 00:04.0 cmd <- 01
PCI: 00:05.0 subsystem <- 1022/2b80
PCI: 00:05.0 cmd <- 03
PCI: 00:05.1 subsystem <- 1022/2b80
PCI: 00:05.1 cmd <- 03
PCI: 00:05.2 subsystem <- 1022/2b80
PCI: 00:05.2 cmd <- 03
PCI: 00:06.0 bridge ctrl <- 0a03
PCI: 00:06.0 cmd <- 106
PCI: 01:08.0 cmd <- 02
PCI: 01:0a.0 cmd <- 02
PCI: 00:06.1 subsystem <- 1022/2b80
PCI: 00:06.1 cmd <- 02
PCI: 00:08.0 subsystem <- 1022/2b80
PCI: 00:08.0 cmd <- 03
PCI: 00:0a.0 bridge ctrl <- 0003
PCI: 00:0a.0 cmd <- 00
PCI: 00:0b.0 bridge ctrl <- 0003
PCI: 00:0b.0 cmd <- 00
PCI: 00:0c.0 bridge ctrl <- 0003
PCI: 00:0c.0 cmd <- 00
PCI: 00:0d.0 bridge ctrl <- 0003
PCI: 00:0d.0 cmd <- 00
PCI: 00:0e.0 bridge ctrl <- 0003
PCI: 00:0e.0 cmd <- 00
PCI: 00:0f.0 bridge ctrl <- 000b
PCI: 00:0f.0 cmd <- 07
PCI: 07:00.0 cmd <- 03
PCI: 00:18.1 subsystem <- 1022/2b80
PCI: 00:18.1 cmd <- 00
PCI: 00:18.2 subsystem <- 1022/2b80
PCI: 00:18.2 cmd <- 00
PCI: 00:18.3 cmd <- 00
done.
Initializing devices...
Root Device init
APIC_CLUSTER: 0 init
start_eip=0x0000b000, offset=0x00100000, code_size=0x0000005b
Initializing CPU #0
CPU: vendor AMD device 60fb1
CPU: family 0f, model 6b, stepping 01
Enabling cache

Setting fixed MTRRs(0-88) type: UC
Setting fixed MTRRs(0-16) Type: WB, RdMEM, WrMEM
Setting fixed MTRRs(24-88) Type: WB, RdMEM, WrMEM
DONE fixed MTRRs
Setting variable MTRR 0, base:    0MB, range: 4096MB, type WB
ADDRESS_MASK_HIGH=0xff
Setting variable MTRR 1, base: 4096MB, range: 1024MB, type WB
ADDRESS_MASK_HIGH=0xff
Setting variable MTRR 2, base: 3072MB, range: 1024MB, type UC
ADDRESS_MASK_HIGH=0xff
DONE variable MTRRs
Clear out the extra MTRR's
call enable_var_mtrr()
Leave x86_setup_var_mtrrs

MTRR check
Fixed MTRRs   : Enabled
Variable MTRRs: Enabled

CPU model AMD Athlon(tm) 64 X2 Dual Core Processor 4800+
Setting up local apic... apic_id: 0x00 done.
ECC Disabled
CPU #0 initialized
Asserting INIT.
Waiting for send to finish...
+Deasserting INIT.
Waiting for send to finish...
+#startup loops: 2.
Sending STARTUP #1 to 1.
After apic_write.
Initializing CPU #1
Startup point 1.
Waiting for send to finish...
+CPU: vendor AMD device 60fb1
Sending STARTUP #2 to 1.
After apic_write.
CPU: family 0f, model 6b, stepping 01
Startup point 1.
Waiting for send to finish...
+Enabling cache
After Startup.
Waiting for 1 CPUS to stop

Setting fixed MTRRs(0-88) type: UC
Setting fixed MTRRs(0-16) Type: WB, RdMEM, WrMEM
Setting fixed MTRRs(24-88) Type: WB, RdMEM, WrMEM
DONE fixed MTRRs
Setting variable MTRR 0, base:    0MB, range: 4096MB, type WB
ADDRESS_MASK_HIGH=0xff
Setting variable MTRR 1, base: 4096MB, range: 1024MB, type WB
ADDRESS_MASK_HIGH=0xff
Setting variable MTRR 2, base: 3072MB, range: 1024MB, type UC
ADDRESS_MASK_HIGH=0xff
DONE variable MTRRs
Clear out the extra MTRR's
call enable_var_mtrr()
Leave x86_setup_var_mtrrs

MTRR check
Fixed MTRRs   : Enabled
Variable MTRRs: Enabled

CPU model AMD Athlon(tm) 64 X2 Dual Core Processor 4800+
Setting up local apic... apic_id: 0x01 done.
CPU #1 initialized
All AP CPUs stopped
PCI: 00:18.0 init
PCI: 00:01.0 init
IOAPIC: Initializing IOAPIC at 0xf6244000
IOAPIC: Bootstrap Processor Local APIC = 00
IOAPIC: 23 interrupts
IOAPIC: Enabling interrupts on FSB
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
set power on after power fail
RTC Init
enabling HPET @0xfed00000
PNP: 002e.0 init
PNP: 002e.1 init
PNP: 002e.3 init
PNP: 002e.4 init
PNP: 002e.5 init
Keyboard init...
Keyboard controller output buffer result timeout
Timeout waiting for keyboard after reset.
PNP: 002e.6 init
PNP: 002e.7 init
PCI: 00:01.1 init
PCI: 00:02.1 init
PCI: 00:04.0 init
IDE0
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci10de,036e.rom
PCI: 00:05.0 init
SATA S 	SATA P 
PCI: 00:05.1 init
SATA S 	SATA P 
PCI: 00:05.2 init
SATA S 	SATA P 
PCI: 00:06.0 init
PCI DOMAIN mem base = 0x00e0000000
[0x50] <-- 0xe0000000
PCI: 00:06.1 init
base = f6240000
codec_mask = 01
codec viddid: 10ec0883
No verb!
PCI: 00:08.0 init
MCP55 MAC PHY ID 0x01410c00 PHY ADDR 1
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci10de,0373.rom
PCI: 00:0a.0 init
PCI: 00:0b.0 init
PCI: 00:0c.0 init
PCI: 00:0d.0 init
PCI: 00:0e.0 init
PCI: 00:0f.0 init
PCI: 00:18.1 init
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci1022,1101.rom
PCI: 00:18.2 init
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci1022,1102.rom
PCI: 00:18.3 init
NB: Function 3 Misc Control.. done.
PCI: 00:01.2 init
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci10de,036a.rom
PCI: 00:01.3 init
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci10de,036b.rom
PCI: 01:08.0 init
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci14e4,4318.rom
PCI: 01:0a.0 init
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
CBFS: follow chain: fff27140 + 38 + 17383 + align -> fff3e500
Check fallback/coreboot_ram
CBFS: follow chain: fff3e500 + 38 + fb51 + align -> fff4e0c0
Check 
CBFS: follow chain: fff4e0c0 + 28 + 70ef8 + align -> fffbf000
CBFS:  Could not find file pci104c,8024.rom
PCI: 07:00.0 init
Devices initialized
Show all devs...After init.
Root Device: enabled 1, 0 resources
APIC_CLUSTER: 0: enabled 1, 0 resources
APIC: 00: enabled 1, 0 resources
PCI_DOMAIN: 0000: enabled 1, 5 resources
PCI: 00:18.0: enabled 1, 4 resources
PCI: 00:00.0: enabled 1, 0 resources
PCI: 00:01.0: enabled 1, 4 resources
PNP: 002e.0: enabled 1, 4 resources
PNP: 002e.1: enabled 1, 2 resources
PNP: 002e.2: enabled 0, 2 resources
PNP: 002e.3: enabled 1, 3 resources
PNP: 002e.4: enabled 1, 3 resources
PNP: 002e.5: enabled 1, 3 resources
PNP: 002e.6: enabled 1, 1 resources
PNP: 002e.7: enabled 1, 13 resources
PNP: 002e.8: enabled 0, 2 resources
PNP: 002e.9: enabled 0, 1 resources
PNP: 002e.a: enabled 0, 0 resources
PCI: 00:01.1: enabled 1, 6 resources
I2C: 01:50: enabled 1, 0 resources
I2C: 01:51: enabled 1, 0 resources
I2C: 01:52: enabled 1, 0 resources
I2C: 01:53: enabled 1, 0 resources
I2C: 01:54: enabled 1, 0 resources
I2C: 01:55: enabled 1, 0 resources
I2C: 01:56: enabled 1, 0 resources
I2C: 01:57: enabled 1, 0 resources
I2C: 02:51: enabled 1, 0 resources
PCI: 00:02.0: enabled 1, 1 resources
PCI: 00:02.1: enabled 1, 1 resources
PCI: 00:04.0: enabled 1, 1 resources
PCI: 00:05.0: enabled 1, 6 resources
PCI: 00:05.1: enabled 1, 6 resources
PCI: 00:05.2: enabled 1, 6 resources
PCI: 00:06.0: enabled 1, 3 resources
PCI: 00:06.1: enabled 1, 1 resources
PCI: 00:08.0: enabled 1, 4 resources
PCI: 00:09.0: enabled 0, 0 resources
PCI: 00:0a.0: enabled 1, 3 resources
PCI: 00:0b.0: enabled 1, 3 resources
PCI: 00:0c.0: enabled 1, 3 resources
PCI: 00:0d.0: enabled 1, 3 resources
PCI: 00:0e.0: enabled 1, 3 resources
PCI: 00:0f.0: enabled 1, 3 resources
PCI: 00:18.1: enabled 1, 0 resources
PCI: 00:18.2: enabled 1, 0 resources
PCI: 00:18.3: enabled 1, 1 resources
APIC: 01: enabled 1, 0 resources
PCI: 00:01.2: enabled 1, 0 resources
PCI: 00:01.3: enabled 1, 1 resources
PCI: 01:08.0: enabled 1, 1 resources
PCI: 01:0a.0: enabled 1, 2 resources
PCI: 07:00.0: enabled 1, 5 resources
Initializing CBMEM area to 0xbfff0000 (65536 bytes)
Adding CBMEM entry as no. 1
Moving GDT to bfff0200...ok
High Tables Base is bfff0000.
Writing IRQ routing tables to 0xf0000...done.
Adding CBMEM entry as no. 2
Writing IRQ routing tables to 0xbfff0400...done.
PIRQ table: 48 bytes.
Wrote the mp table end at: 000f0410 - 000f06cc
Adding CBMEM entry as no. 3
Wrote the mp table end at: bfff1410 - bfff16cc
MP table: 716 bytes.
Adding CBMEM entry as no. 4
ACPI: Writing ACPI tables at bfff2400...
ACPI:     * FACS
ACPI:     * DSDT @ bfff2540 Length ad6
ACPI:     * FADT
ACPI: pm_base: 8192...
ACPI: added table 1/32 Length now 40
ACPI:    * HPET
ACPI: added table 2/32 Length now 44
ACPI:    * MADT
ACPI: added table 3/32 Length now 48
ACPI:    * MCFG
ACPI: added table 4/32 Length now 52
ACPI:    * SRAT
SRAT: lapic cpu_index=00, node_id=00, apic_id=00
SRAT: lapic cpu_index=01, node_id=00, apic_id=01
set_srat_mem: dev PCI_DOMAIN: 0000, res->index=0010 startk=00000000, sizek=00000280
set_srat_mem: dev PCI_DOMAIN: 0000, res->index=0020 startk=00000300, sizek=002ffd00
set_srat_mem: dev PCI_DOMAIN: 0000, res->index=0030 startk=00400000, sizek=00100000
ACPI: added table 5/32 Length now 56
ACPI:    * SLIT
ACPI: added table 6/32 Length now 60
ACPI:    * SSDT
processor_brand=AMD Athlon(tm) 64 X2 Dual Core Processor 4800+
Pstates Algorithm ...
Pstate_freq[0] = 2500MHz	Pstate_vid[0] = 9	Pstate_volt[0] = 1325mv	Pstate_power[0] = 65000mw
Pstate_freq[1] = 2400MHz	Pstate_vid[1] = 10	Pstate_volt[1] = 1300mv	Pstate_power[1] = 2801843mw
Pstate_freq[2] = 2200MHz	Pstate_vid[2] = 12	Pstate_volt[2] = 1250mv	Pstate_power[2] = 2374589mw
Pstate_freq[3] = 2000MHz	Pstate_vid[3] = 14	Pstate_volt[3] = 1200mv	Pstate_power[3] = 1989474mw
Pstate_freq[4] = 1000MHz	Pstate_vid[4] = 18	Pstate_volt[4] = 1100mv	Pstate_power[4] = 835855mw
ACPI: added table 7/32 Length now 64
ACPI: done.
ACPI tables: 4677 bytes.
Multiboot Information structure has been written.
Adding CBMEM entry as no. 5
Writing high table forward entry at 0x00000500
Wrote coreboot table at: 00000500 - 00000518  checksum 5fde
New low_table_end: 0x00000518
Now going to write high coreboot table at 0xbfffe000
rom_table_end = 0xbfffe000
Adjust low_table_end from 0x00000518 to 0x00001000 
Adjust rom_table_end from 0xbfffe000 to 0xc0000000 
Adding high table area
Wrote coreboot table at: bfffe000 - bfffe8d0  checksum e579
coreboot table: 2256 bytes.
 0. FREE SPACE c0000000 00000000
 1. GDT        bfff0200 00000200
 2. IRQ TABLE  bfff0400 00001000
 3. SMP TABLE  bfff1400 00001000
 4. ACPI       bfff2400 0000bc00
 5. COREBOOT   bfffe000 00002000
Check CBFS header at fffbefe0
magic is 4f524243
Found CBFS header at fffbefe0
Check normal/payload
CBFS: follow chain: fff00000 + 28 + 17383 + align -> fff173c0
Check normal/coreboot_ram
CBFS: follow chain: fff173c0 + 38 + fd17 + align -> fff27140
Check fallback/payload
Got a payload
Loading segment from rom address 0xfff27178
  data (compression=1)
malloc Enter, size 36, free_mem_ptr 00143998
malloc 00143998
  New segment dstaddr 0x8200 memsize 0xe014 srcaddr 0xfff271cc filesize 0x3b4d
  (cleaned up) New segment addr 0x8200 size 0xe014 offset 0xfff271cc filesize 0x3b4d
Loading segment from rom address 0xfff27194
  data (compression=1)
malloc Enter, size 36, free_mem_ptr 001439bc
malloc 001439bc
  New segment dstaddr 0x16214 memsize 0x3e128 srcaddr 0xfff2ad19 filesize 0x137e2
  (cleaned up) New segment addr 0x16214 size 0x3e128 offset 0xfff2ad19 filesize 0x137e2
Loading segment from rom address 0xfff271b0
  Entry Point 0x00008200
Loading Segment: addr: 0x0000000000008200 memsz: 0x000000000000e014 filesz: 0x0000000000003b4d
lb: [0x0000000000100000, 0x000000000014a000)
Post relocation: addr: 0x0000000000008200 memsz: 0x000000000000e014 filesz: 0x0000000000003b4d
using LZMA
[ 0x0000000000008200, 000000000000e9f4, 0x0000000000016214) <- 00000000fff271cc
Clearing Segment: addr: 0x000000000000e9f4 memsz: 0x0000000000007820
dest 00008200, end 00016214, bouncebuffer bff5c000
Loading Segment: addr: 0x0000000000016214 memsz: 0x000000000003e128 filesz: 0x00000000000137e2
lb: [0x0000000000100000, 0x000000000014a000)
Post relocation: addr: 0x0000000000016214 memsz: 0x000000000003e128 filesz: 0x00000000000137e2
using LZMA
[ 0x0000000000016214, 000000000005433c, 0x000000000005433c) <- 00000000fff2ad19
dest 00016214, end 0005433c, bouncebuffer bff5c000
Loaded segments
Jumping to boot code at 8200
entry    = 0x00008200
lb_start = 0x00100000
lb_size  = 0x0004a000
adjust   = 0xbfea6000
buffer   = 0xbff5c000
     elf_boot_notes = 0x0012f960
adjusted_boot_notes = 0xbffd5960

--rwEMma7ioTxnRzrJ--


