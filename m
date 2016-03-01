Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaoNU-0008Nk-2X
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 12:46:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54436)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaoLj-000681-Vk
	for grub-devel@gnu.org; Tue, 01 Mar 2016 12:46:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaoIw-0007lk-6z
	for grub-devel@gnu.org; Tue, 01 Mar 2016 12:44:43 -0500
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:33545)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaoIv-0007lZ-UM
	for grub-devel@gnu.org; Tue, 01 Mar 2016 12:41:50 -0500
Received: by mail-wm0-x22f.google.com with SMTP id l68so46298664wml.0
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 09:41:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=WIlhd5S5XglLUE4hq/JwnxSZjodWW67nvThWuLRhoTY=;
	b=XoG9Ptw9bHItctOQMYDwHSvaESiYnjDscPB46x0mvcbivzNsyMvSUEZiXPlblfHi6W
	niHQsyRcQbuk8iOPMPvqTk0IxRii+yw6uOrwN9tMobgtj6lHEAMx8Xp37ql+RzXcdzL6
	5WsYw4egHamDgkP/bWJyQn2ZRQSYOLBUA/PIc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=WIlhd5S5XglLUE4hq/JwnxSZjodWW67nvThWuLRhoTY=;
	b=m2JyANad3RUJ2mmL1RbgqX+PtrCRGNwOI+aEtKb6YeVsVzIukAEwBXKjP7BhQm254K
	yFTVXL6VnNm0NBl/gvSrcTIWNQ7W5q7FI5PvrfBMwm9YqMqoAyLV5SwdZXef8v0G8Wb3
	NyT+lCtK4GzqL9GxT/JP295RlTitdFhqjPRC/PrI66/9mfrYo3Ysam9hlu/UKNUaIQU/
	HZ5G10hn4dd9YttBsPPfmNP2JTlppOGCEU253Vb3NHRhKeZE3q6c1M07h8uFgC+vDgR3
	XAWRTpcTKXxhnnm3d1HSKvc0GE9fCsjqbHqK/aPGH0JyzR6fiJdqR4D8r8afNmqm+TGN
	R8UA==
X-Gm-Message-State: AD7BkJIl7IIEV3lTnc1ot/cW3AnfeNRcdNo4q6jLbstBotLDrs3kNmB07Jo4vmYXK/4yC7Rr
X-Received: by 10.194.83.42 with SMTP id n10mr22116516wjy.20.1456854109227;
	Tue, 01 Mar 2016 09:41:49 -0800 (PST)
Received: from mohikan.mushroom.smurfnet.nu
	(cpc92308-cmbg19-2-0-cust814.5-4.cable.virginm.net. [82.24.251.47])
	by smtp.gmail.com with ESMTPSA id
	fv6sm31974541wjc.12.2016.03.01.09.41.48
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Tue, 01 Mar 2016 09:41:48 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: [RFC 1/3] efi: add configuration table search function
Date: Tue,  1 Mar 2016 17:41:41 +0000
Message-Id: <1456854103-12095-2-git-send-email-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.1.4
In-Reply-To: <1456854103-12095-1-git-send-email-leif.lindholm@linaro.org>
References: <1456854103-12095-1-git-send-email-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
Cc: Alexander Graf <agraf@suse.de>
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
X-List-Received-Date: Tue, 01 Mar 2016 17:46:30 -0000

Several places in the code iterates through the configuration tables
presented by the system table.
Add new function grub_efi_find_config_table to use for this instead.
---
 grub-core/kern/efi/efi.c | 18 ++++++++++++++++++
 include/grub/efi/efi.h   |  3 +++
 2 files changed, 21 insertions(+)

diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
index caf9bcc..41686ee 100644
--- a/grub-core/kern/efi/efi.c
+++ b/grub-core/kern/efi/efi.c
@@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const grub_efi_device_path_t *dp1,
 
   return 0;
 }
+
+/* Return pointer to vendor table identified by guid. */
+void *
+grub_efi_find_config_table (const grub_efi_guid_t *guid)
+{
+  grub_efi_uintn_t i;
+
+  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
+    {
+      grub_efi_configuration_table_t *table =
+	&grub_efi_system_table->configuration_table[i];
+
+      if (! grub_memcmp (&table->vendor_guid, guid,
+			 sizeof (grub_efi_packed_guid_t)))
+	return (void *) table->vendor_table;
+    }
+  return NULL;
+}
diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
index 0e6fd86..65c7f95 100644
--- a/include/grub/efi/efi.h
+++ b/include/grub/efi/efi.h
@@ -77,6 +77,9 @@ int
 EXPORT_FUNC (grub_efi_compare_device_paths) (const grub_efi_device_path_t *dp1,
 					     const grub_efi_device_path_t *dp2);
 
+void *
+EXPORT_FUNC (grub_efi_find_config_table) (const grub_efi_guid_t *guid);
+
 extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd, 
 						char **device,
 						char **path);
-- 
2.1.4


