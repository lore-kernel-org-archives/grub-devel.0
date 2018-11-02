Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gIYwP-0006Rv-65
	for mharc-grub-devel@gnu.org; Fri, 02 Nov 2018 08:52:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1gIYwL-0005QI-Bo
	for grub-devel@gnu.org; Fri, 02 Nov 2018 08:52:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1gIYiA-000580-1X
	for grub-devel@gnu.org; Fri, 02 Nov 2018 08:38:07 -0400
Received: from mx2.suse.de ([195.135.220.15]:50246 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1gIYi9-00052b-MK
	for grub-devel@gnu.org; Fri, 02 Nov 2018 08:38:01 -0400
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 9698DAF13;
	Fri,  2 Nov 2018 12:37:43 +0000 (UTC)
From: Juergen Gross <jgross@suse.com>
To: grub-devel@gnu.org
Cc: xen-devel@lists.xen.org, phcoder@gmail.com, daniel.kiper@oracle.com,
	hans@knorrie.org, Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 12/19] xen: add PCI MMIO areas to memory map
Date: Fri,  2 Nov 2018 13:37:31 +0100
Message-Id: <20181102123738.16395-13-jgross@suse.com>
X-Mailer: git-send-email 2.16.4
In-Reply-To: <20181102123738.16395-1-jgross@suse.com>
References: <20181102123738.16395-1-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Fri, 02 Nov 2018 12:52:42 -0000

Add possible PCI space MMIO areas as "Reserved" to the memory map in
order to avoid using those areas for special Xen pages later.

Signed-off-by: Juergen Gross <jgross@suse.com>
---
V4: new patch (Roger Pau Monn=C3=A9)
---
 grub-core/kern/i386/xen/pvh.c | 70 +++++++++++++++++++++++++++++++++++++=
++++++
 1 file changed, 70 insertions(+)

diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.=
c
index 58e6fefd5..442351d1d 100644
--- a/grub-core/kern/i386/xen/pvh.c
+++ b/grub-core/kern/i386/xen/pvh.c
@@ -20,6 +20,7 @@
 #include <grub/misc.h>
 #include <grub/memory.h>
 #include <grub/mm.h>
+#include <grub/pci.h>
 #include <grub/i386/cpuid.h>
 #include <grub/i386/io.h>
 #include <grub/xen.h>
@@ -170,6 +171,73 @@ grub_xen_sort_mmap (void)
     }
 }
=20
+static grub_uint64_t
+grub_xen_pci_read (grub_pci_address_t addr, grub_uint32_t is_64bit)
+{
+  grub_uint64_t val;
+
+  val =3D grub_pci_read (addr);
+  if (is_64bit)
+    {
+      addr +=3D sizeof (grub_uint32_t);
+      val |=3D ((grub_uint64_t) grub_pci_read (addr)) << 32;
+    }
+
+  return val;
+}
+
+static void
+grub_xen_pci_write (grub_pci_address_t addr, grub_uint64_t val,
+		    grub_uint32_t is_64bit)
+{
+  grub_pci_write (addr, (grub_uint32_t) val);
+  if (is_64bit)
+    {
+      addr +=3D sizeof (grub_uint32_t);
+      grub_pci_write (addr, val >> 32);
+    }
+}
+
+static int
+grub_xen_pci_mmap (grub_pci_device_t dev,
+		   grub_pci_id_t pciid __attribute__ ((unused)),
+		   void *data __attribute__ ((unused)))
+{
+  int reg;
+  grub_pci_address_t addr;
+  grub_uint32_t val;
+  grub_uint64_t mmio_addr, mmio_size;
+
+  if (nr_map_entries =3D=3D ARRAY_SIZE (map))
+    return 1;
+
+  for (reg =3D GRUB_PCI_REG_ADDRESSES; reg < GRUB_PCI_REG_CIS_POINTER;
+       reg +=3D sizeof (grub_uint32_t))
+    {
+      addr =3D grub_pci_make_address (dev, reg);
+      val =3D grub_pci_read (addr);
+      if (val =3D=3D 0 ||
+	  (val & GRUB_PCI_ADDR_SPACE_MASK) !=3D GRUB_PCI_ADDR_SPACE_MEMORY)
+	continue;
+
+      val &=3D GRUB_PCI_ADDR_MEM_TYPE_MASK;
+      mmio_addr =3D grub_xen_pci_read (addr, val);
+      grub_xen_pci_write (addr, ~0ULL, val);
+      mmio_size =3D ~(grub_xen_pci_read (addr, val) & ~0x0fULL) + 1;
+      grub_xen_pci_write (addr, mmio_addr, val);
+
+      map[nr_map_entries].type =3D GRUB_MEMORY_RESERVED;
+      map[nr_map_entries].addr =3D mmio_addr;
+      map[nr_map_entries].len =3D mmio_size;
+      nr_map_entries++;
+
+      if (val)
+	reg +=3D sizeof (grub_uint32_t);
+    }
+
+  return 0;
+}
+
 static void
 grub_xen_get_mmap (void)
 {
@@ -182,6 +250,8 @@ grub_xen_get_mmap (void)
     grub_xen_panic ("Could not get memory map from Xen.\n");
   nr_map_entries =3D memmap.nr_entries;
=20
+  grub_pci_iterate (grub_xen_pci_mmap, NULL);
+
   grub_xen_sort_mmap ();
 }
=20
--=20
2.16.4


