Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsYac-0007qw-6d
	for mharc-grub-devel@gnu.org; Mon, 16 Dec 2013 08:52:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38230)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsYaW-0007kh-00
	for grub-devel@gnu.org; Mon, 16 Dec 2013 08:52:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsYaQ-0003Pu-SF
	for grub-devel@gnu.org; Mon, 16 Dec 2013 08:51:59 -0500
Received: from mail-qc0-f178.google.com ([209.85.216.178]:40878)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VsYaQ-0003PL-OD
	for grub-devel@gnu.org; Mon, 16 Dec 2013 08:51:54 -0500
Received: by mail-qc0-f178.google.com with SMTP id i17so3653080qcy.37
	for <grub-devel@gnu.org>; Mon, 16 Dec 2013 05:51:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-disposition:user-agent;
	bh=BMOUlU/j4B6kommVvqfN4HTWYeH2pycdBgcQSjL/Sg0=;
	b=RiVbiIQU0eHsQLAJ9NEjwW7brKeQGyZPDc5wfE8DcqOygMG4cXOsDgvKv/0gyXlYX1
	aHbFFoLxLnlzYlugO+OV7FTUb8H28GUFpjpRgDBwwfKnPrBrdV5u9lUfVLL66ts3pqua
	t9bjUbf3K798kDTNBaW+eNmZF7R1Sy74AyooABsnMxooUWcvfuueHxNBdsAvup2u5EgH
	Qcr7MzTeVaNl3EqHpwqBhjxR06BRnEkk7fEUQtBZGwRN/pBtEtneEaz16MrdX65d3RxT
	/TdudnMhg8LxKQ3CqxN7pYowG0C9GwP9S3SEiAmk9+f6qmlTbN3VqHWvriQJPmJTDw25
	jBpA==
X-Gm-Message-State: ALoCoQlD3+aW0opqhhh252YL9rQIgFLdo8HWY0VvdzN9O/YrGFN9PypWKQbPlCDhIbbit9EKOPg0
X-Received: by 10.229.65.130 with SMTP id j2mr32496243qci.6.1387201913662;
	Mon, 16 Dec 2013 05:51:53 -0800 (PST)
Received: from rocoto.smurfnet.nu ([2001:4b98:dc0:41:216:3eff:fea7:75f3])
	by mx.google.com with ESMTPSA id o5sm40046918qeg.2.2013.12.16.05.51.52
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 16 Dec 2013 05:51:52 -0800 (PST)
Date: Mon, 16 Dec 2013 14:52:10 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: [PATCH] add fdt prerequisites for arm64 UEFI Linux loader
Message-ID: <20131216135210.GU22356@rocoto.smurfnet.nu>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="FsscpQKzF/jJk6ya"
Content-Disposition: inline
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.178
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
X-List-Received-Date: Mon, 16 Dec 2013 13:52:05 -0000


--FsscpQKzF/jJk6ya
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline



--FsscpQKzF/jJk6ya
Content-Type: text/x-diff; charset=us-ascii
Content-Disposition: attachment; filename="0001-fdt-additions-required-for-arm64-Linux-loader.patch"

From ac2166a62495381736fa05668035230607d1bb3d Mon Sep 17 00:00:00 2001
From: Leif Lindholm <leif.lindholm@linaro.org>
Date: Wed, 4 Dec 2013 13:09:21 +0000
Subject: [PATCH 1/2] fdt: additions required for arm64 Linux loader

- Add grub_fdt_create_empty_tree() function.
- Add 64-bit setprop.
---
 grub-core/lib/fdt.c |   28 ++++++++++++++++++++++++++++
 include/grub/fdt.h  |   20 ++++++++++++++++++++
 2 files changed, 48 insertions(+)

diff --git a/grub-core/lib/fdt.c b/grub-core/lib/fdt.c
index 9f34dc7..fb13672 100644
--- a/grub-core/lib/fdt.c
+++ b/grub-core/lib/fdt.c
@@ -423,3 +423,31 @@ int grub_fdt_set_prop (void *fdt, unsigned int nodeoffset, const char *name,
   grub_memcpy (prop + 3, val, len);
   return 0;
 }
+
+int
+grub_fdt_create_empty_tree (void *fdt, unsigned int size)
+{
+  struct grub_fdt_empty_tree *et;
+
+  if (size < GRUB_FDT_EMPTY_TREE_SZ)
+    return -1;
+
+  grub_memset (fdt, 0, size);
+  et = fdt;
+
+  et->empty_node.node_end = grub_cpu_to_be32 (FDT_END);
+  et->empty_node.prop_end = grub_cpu_to_be32 (FDT_END_NODE);
+  et->empty_node.prop_start = grub_cpu_to_be32 (FDT_BEGIN_NODE);
+  ((struct grub_fdt_empty_tree *) fdt)->header.off_mem_rsvmap =
+    grub_cpu_to_be32 (ALIGN_UP (sizeof (grub_fdt_header_t), 8));
+
+  grub_fdt_set_off_dt_strings (fdt, sizeof (*et));
+  grub_fdt_set_off_dt_struct (fdt, sizeof (grub_fdt_header_t) + 16);
+  grub_fdt_set_version (fdt, FDT_SUPPORTED_VERSION);
+  grub_fdt_set_last_comp_version (fdt, FDT_SUPPORTED_VERSION);
+  grub_fdt_set_size_dt_struct (fdt, sizeof (et->empty_node));
+  grub_fdt_set_totalsize (fdt, size);
+  grub_fdt_set_magic (fdt, FDT_MAGIC);
+
+  return 0;
+}
diff --git a/include/grub/fdt.h b/include/grub/fdt.h
index 2ad0536..bbc88ec 100644
--- a/include/grub/fdt.h
+++ b/include/grub/fdt.h
@@ -36,6 +36,19 @@ typedef struct {
 	grub_uint32_t size_dt_struct;
 } grub_fdt_header_t;
 
+struct grub_fdt_empty_tree {
+  grub_fdt_header_t header;
+  grub_uint64_t empty_rsvmap[2];
+  struct {
+    grub_uint32_t prop_start;
+    grub_uint8_t name[1];
+    grub_uint32_t prop_end;
+    grub_uint32_t node_end;
+  } empty_node;
+};
+
+#define GRUB_FDT_EMPTY_TREE_SZ  sizeof (struct grub_fdt_empty_tree)
+
 #define grub_fdt_get_header(fdt, field)	\
 	grub_be_to_cpu32(((const grub_fdt_header_t *)(fdt))->field)
 #define grub_fdt_set_header(fdt, field, value)	\
@@ -82,6 +95,7 @@ typedef struct {
 #define grub_fdt_set_size_dt_struct(fdt, value)	\
 	grub_fdt_set_header(fdt, size_dt_struct, value)
 
+int grub_fdt_create_empty_tree (void *fdt, unsigned int size);
 int grub_fdt_check_header (void *fdt, unsigned int size);
 int grub_fdt_find_subnode (const void *fdt, unsigned int parentoffset,
 			   const char *name);
@@ -96,4 +110,10 @@ int grub_fdt_set_prop (void *fdt, unsigned int nodeoffset, const char *name,
   grub_fdt_set_prop ((fdt), (nodeoffset), (name), &_val, 4);	\
 })
 
+#define grub_fdt_set_prop64(fdt, nodeoffset, name, val)        \
+({ \
+  grub_uint64_t _val = grub_cpu_to_be64(val); \
+  grub_fdt_set_prop ((fdt), (nodeoffset), (name), &_val, 8);   \
+})
+
 #endif	/* ! GRUB_FDT_HEADER */
-- 
1.7.10.4


--FsscpQKzF/jJk6ya--

