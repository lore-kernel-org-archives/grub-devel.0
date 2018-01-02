Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eWJRI-0002yb-FK
	for mharc-grub-devel@gnu.org; Tue, 02 Jan 2018 05:04:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35145)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1eWJRF-0002vG-Lb
	for grub-devel@gnu.org; Tue, 02 Jan 2018 05:04:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1eWJRE-0008K2-Ht
	for grub-devel@gnu.org; Tue, 02 Jan 2018 05:04:53 -0500
Received: from manul.sfritsch.de ([2a01:4f8:172:195f:112::2]:58836)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sf@sfritsch.de>) id 1eWJRE-0008JQ-BA
	for grub-devel@gnu.org; Tue, 02 Jan 2018 05:04:52 -0500
Date: Tue, 2 Jan 2018 11:04:49 +0100 (CET)
From: Stefan Fritsch <sf@sfritsch.de>
To: grub-devel@gnu.org
Subject: [PATCH] Better ahci error handling
Message-ID: <alpine.DEB.2.11.1801021056460.16418@manul.sfritsch.de>
User-Agent: Alpine 2.11 (DEB 23 2013-08-11)
MIME-Version: 1.0
Content-Type: MULTIPART/MIXED; BOUNDARY="279736320-592212861-1514887489=:16418"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a01:4f8:172:195f:112::2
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
X-List-Received-Date: Tue, 02 Jan 2018 10:04:54 -0000

  This message is in MIME format.  The first part should be readable text,
  while the remaining parts are likely unreadable without MIME-aware tools.

--279736320-592212861-1514887489=:16418
Content-Type: TEXT/PLAIN; charset=ISO-8859-7
Content-Transfer-Encoding: 8BIT

Hi,

on a Fujitsu E744 laptop we have a problem that sometimes there is a
very long delay (up to several minutes) when booting from hard disk.
It seems accessing the DVD drive (which has no disk inserted)
sometimes fails with some errors that are not correctly handled by
grub, which leads to each access being stalled until the 20s timeout
triggers. This seems to happen when grub is trying to read
filesystem/partition data.

Example debug output:

disk/ahci.c:1020: AHCI command scheduled
disk/ahci.c:1022: AHCI tfd = 50
disk/ahci.c:1024: AHCI inten = 7dc000ff
disk/ahci.c:1026: AHCI intstatus = 3
disk/ahci.c:1031: AHCI inten = 7dc000ff
disk/ahci.c:1033: AHCI tfd = 50
disk/ahci.c:1036: AHCI sig = eb140101
disk/ahci.c:1038: AHCI tfd = 2051
disk/ahci.c:1049: AHCI status <1 1 40000001 2051>
disk/ahci.c:926: AHCI tfd = 2051
disk/ahci.c:932: AHCI tfd = 2051
disk/ahci.c:936: AHCI tfd = 2051
disk/ahci.c:942: grub_ahci_read (size=0, cmdsize = 0)
disk/ahci.c:957: AHCI tfd = 2051, CL=0xda455000
disk/ahci.c:968: AHCI tfd = 2051
disk/ahci.c:980: AHCI tfd = 2051
disk/ahci.c:987: AHCI tfd = 2051
disk/ahci.c:998: cfis: 27 80 08 00 00 00 00 00
disk/ahci.c:1003: cfis: 00 00 00 00 00 00 00 00
disk/ahci.c:1015: PRDT = da453000, 0, ffffffff (128)

The problem is that the command_issue bit that is checked in the loop
is only reset if the "HBA receives a FIS which clears the BSY, DRQ, and
ERR bits for the command", but the ERR bit is never cleared.

The patch below seems to fix the issue by checking the error bits in
the interrupt status register. According to the AHCI 1.2 spec,
"Interrupt sources that are disabled (¡0¢) are still reflected in the
status registers.", so this should work even though grub uses polling.
The relevant bit in our case is the Task File Error Status (TFES),
which is equivalent to the ERR bit 0 in tfd. But the patch below also
checks the other error bits except for the "Interface non-fatal error
status" bit.

Cheers,
Stefan

diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c
--- a/grub-core/disk/ahci.c
+++ b/grub-core/disk/ahci.c
@@ -82,6 +82,19 @@ enum grub_ahci_hba_port_command
     GRUB_AHCI_HBA_PORT_CMD_FR = 0x4000,
   };
 
+enum grub_ahci_hba_port_int_status
+  {
+	  GRUB_AHCI_HBA_PORT_IS_IFS  = (1UL << 27),
+	  GRUB_AHCI_HBA_PORT_IS_HBDS = (1UL << 28),
+	  GRUB_AHCI_HBA_PORT_IS_HBFS = (1UL << 29),
+	  GRUB_AHCI_HBA_PORT_IS_TFES = (1UL << 30),
+  };
+#define IS_FATAL_ERROR (\
+	GRUB_AHCI_HBA_PORT_IS_IFS| \
+	GRUB_AHCI_HBA_PORT_IS_HBDS|\
+	GRUB_AHCI_HBA_PORT_IS_HBFS|\
+	GRUB_AHCI_HBA_PORT_IS_TFES)
+
 struct grub_ahci_hba
 {
   grub_uint32_t cap;
@@ -1026,7 +1039,8 @@ grub_ahci_readwrite_real (struct grub_ahci_device *dev,
 
   endtime = grub_get_time_ms () + (spinup ? 20000 : 20000);
   while ((dev->hba->ports[dev->port].command_issue & 1))
-    if (grub_get_time_ms () > endtime)
+    if (grub_get_time_ms () > endtime ||
+	(dev->hba->ports[dev->port].intstatus & IS_FATAL_ERROR))
       {
 	grub_dprintf ("ahci", "AHCI status <%x %x %x %x>\n",
 		      dev->hba->ports[dev->port].command_issue,
@@ -1034,7 +1048,10 @@ grub_ahci_readwrite_real (struct grub_ahci_device *dev,
 		      dev->hba->ports[dev->port].intstatus,
 		      dev->hba->ports[dev->port].task_file_data);
 	dev->hba->ports[dev->port].command_issue = 0;
-	err = grub_error (GRUB_ERR_IO, "AHCI transfer timed out");
+	if (dev->hba->ports[dev->port].intstatus & IS_FATAL_ERROR)
+	  err = grub_error (GRUB_ERR_IO, "AHCI transfer error");
+	else
+	  err = grub_error (GRUB_ERR_IO, "AHCI transfer timed out");
 	if (!reset)
 	  grub_ahci_reset_port (dev, 1);
 	break;
--279736320-592212861-1514887489=:16418--

