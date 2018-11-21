Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPTVN-0006ti-W0
	for mharc-grub-devel@gnu.org; Wed, 21 Nov 2018 09:29:26 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56242)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1gPTVF-0006kv-4K
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:29:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jgross@suse.com>) id 1gPTVA-0004NY-Gr
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:29:17 -0500
Received: from mx2.suse.de ([195.135.220.15]:51198 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <jgross@suse.com>) id 1gPTVA-0004Ir-AW
	for grub-devel@gnu.org; Wed, 21 Nov 2018 09:29:12 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 57FA4B007;
	Wed, 21 Nov 2018 14:29:01 +0000 (UTC)
From: Juergen Gross <jgross@suse.com>
To: grub-devel@gnu.org
Cc: xen-devel@lists.xen.org, phcoder@gmail.com, daniel.kiper@oracle.com,
	roger.pau@citrix.com, hans@knorrie.org, Juergen Gross <jgross@suse.com>
Subject: [PATCH v5 14/20] xen: init memory regions for PVH
Date: Wed, 21 Nov 2018 15:28:49 +0100
Message-Id: <20181121142855.13537-15-jgross@suse.com>
X-Mailer: git-send-email 2.16.4
In-Reply-To: <20181121142855.13537-1-jgross@suse.com>
References: <20181121142855.13537-1-jgross@suse.com>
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
X-List-Received-Date: Wed, 21 Nov 2018 14:29:18 -0000

Add all usable memory regions to grub memory management and add the
needed mmap iterate code, which will be used by grub core (e.g.
grub-core/lib/relocator.c or grub-core/mmap/mmap.c).

As we are running in 32-bit mode don't add memory above 4GB.

Signed-off-by: Juergen Gross <jgross@suse.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
V5: 0x100000000ULL -> 1ULL << 32 (Roger Pau Monn=C3=A9)
---
 grub-core/kern/i386/xen/pvh.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.=
c
index 6de84eb8e..1bd503c4a 100644
--- a/grub-core/kern/i386/xen/pvh.c
+++ b/grub-core/kern/i386/xen/pvh.c
@@ -240,6 +240,30 @@ grub_xen_set_mmap (void)
 		      (grub_uint32_t) (&memmap), 0, 0, 0, 0);
 }
=20
+static void
+grub_xen_mm_init_regions (void)
+{
+  grub_uint64_t modend, from, to;
+  unsigned int i;
+
+  modend =3D grub_modules_get_end ();
+
+  for (i =3D 0; i < nr_map_entries; i++)
+    {
+      if (map[i].type !=3D GRUB_MEMORY_AVAILABLE)
+        continue;
+      from =3D map[i].addr;
+      to =3D from + map[i].len;
+      if (from < modend)
+        from =3D modend;
+      if (from >=3D to || from >=3D (1ULL << 32))
+        continue;
+      if (to > (1ULL << 32))
+        to =3D 1ULL << 32;
+      grub_mm_init_region ((void *) (grub_addr_t) from, to - from);
+    }
+}
+
 static grub_uint64_t
 grub_xen_find_page (grub_uint64_t start)
 {
@@ -321,10 +345,21 @@ grub_xen_setup_pvh (void)
 					       (void *) par);
   grub_xen_set_mmap ();
=20
+  grub_xen_mm_init_regions ();
+
   grub_rsdp_addr =3D pvh_start_info->rsdp_paddr;
 }
=20
 grub_err_t
 grub_machine_mmap_iterate (grub_memory_hook_t hook, void *hook_data)
 {
+  unsigned int i;
+
+  for (i =3D 0; i < nr_map_entries; i++)
+    {
+      if (map[i].len && hook (map[i].addr, map[i].len, map[i].type, hook=
_data))
+        break;
+    }
+
+  return GRUB_ERR_NONE;
 }
--=20
2.16.4


