Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eWgPT-0008Lg-Ja
	for mharc-grub-devel@gnu.org; Wed, 03 Jan 2018 05:36:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35193)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1eWgPR-0008LI-4K
	for grub-devel@gnu.org; Wed, 03 Jan 2018 05:36:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sf@sfritsch.de>) id 1eWgPQ-0005bV-6v
	for grub-devel@gnu.org; Wed, 03 Jan 2018 05:36:33 -0500
Received: from manul.sfritsch.de ([2a01:4f8:172:195f:112::2]:59659)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sf@sfritsch.de>) id 1eWgPQ-0005ag-1C
	for grub-devel@gnu.org; Wed, 03 Jan 2018 05:36:32 -0500
Date: Wed, 3 Jan 2018 11:36:29 +0100 (CET)
From: Stefan Fritsch <sf@sfritsch.de>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Better ahci error handling
In-Reply-To: <CAAZ5spAm2KEEjZJRDrPGH+GGdcw14HE8H4WreU3zKvXxOeyDqQ@mail.gmail.com>
Message-ID: <alpine.DEB.2.11.1801031134040.15503@manul.sfritsch.de>
References: <alpine.DEB.2.11.1801021056460.16418@manul.sfritsch.de>
	<CAAZ5spAsgcX_PLKOPsx8gVBsVo6dc4V-Wn7Gt9uxb8=LyMTAiA@mail.gmail.com>
	<CAAZ5spAm2KEEjZJRDrPGH+GGdcw14HE8H4WreU3zKvXxOeyDqQ@mail.gmail.com>
User-Agent: Alpine 2.11 (DEB 23 2013-08-11)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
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
X-List-Received-Date: Wed, 03 Jan 2018 10:36:34 -0000

On Tue, 2 Jan 2018, Michel Hermier wrote:

> Hi,
> IS_FATAL_ERROR sounds like a utility macro, I would add a parameter to test
> the flags and make it return a Bool compatible value.
> My 2 cents comments.
> Cheers

Yes, the IS_FATAL_ERROR name is not good. I have renamed it to 
GRUB_AHCI_HBA_PORT_IS_FATAL_MASK.

diff --git a/grub-core/disk/ahci.c b/grub-core/disk/ahci.c
index 494a1b7..8321fd9 100644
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
+#define GRUB_AHCI_HBA_PORT_IS_FATAL_MASK (\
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
+	(dev->hba->ports[dev->port].intstatus & GRUB_AHCI_HBA_PORT_IS_FATAL_MASK))
       {
 	grub_dprintf ("ahci", "AHCI status <%x %x %x %x>\n",
 		      dev->hba->ports[dev->port].command_issue,
@@ -1034,7 +1048,10 @@ grub_ahci_readwrite_real (struct grub_ahci_device *dev,
 		      dev->hba->ports[dev->port].intstatus,
 		      dev->hba->ports[dev->port].task_file_data);
 	dev->hba->ports[dev->port].command_issue = 0;
-	err = grub_error (GRUB_ERR_IO, "AHCI transfer timed out");
+	if (dev->hba->ports[dev->port].intstatus & GRUB_AHCI_HBA_PORT_IS_FATAL_MASK)
+	  err = grub_error (GRUB_ERR_IO, "AHCI transfer error");
+	else
+	  err = grub_error (GRUB_ERR_IO, "AHCI transfer timed out");
 	if (!reset)
 	  grub_ahci_reset_port (dev, 1);
 	break;

