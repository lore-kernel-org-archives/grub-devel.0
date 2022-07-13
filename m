Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oBRly-0006eZ-C3
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2022 22:06:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54168)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1oBRlx-0006cp-8O
 for grub-devel@gnu.org; Tue, 12 Jul 2022 22:06:41 -0400
Received: from mga07.intel.com ([134.134.136.100]:53847)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1oBRlu-0005F7-Ox
 for grub-devel@gnu.org; Tue, 12 Jul 2022 22:06:40 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1657677998; x=1689213998;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=2kXHewWxbtddD5gKqrME1tLMZr7X5+7WkRv0V4qevB0=;
 b=MFAMmq2SlwWOLRTkzdTKlgNxeNY22YCCTt/DN2bj5lPjVI9wJiG0LOmu
 eE2TmAYE9vSGPyUFpGh1AjVXyOfb8dbn8xD4YmFkAZRAaDVBhIvtZyZ33
 GRx8aBRgRo7hoytKh6jJ4SmOANVZ7u/mH6wN2VVRUD3h+WRVeZvZXRb2o
 SAwi1rtFaWnIzclQKgsfrK+4QdClYi2rxppQ15hToM795E8ypUMngzuRY
 g4k2N6dC8MYGkQHymSGjJzXumWKo8tuXeWy9h97OLxbvmagXx9DvuLaHC
 n81XYYtvNOFD3zEZyFpPG3r1fpzC9kM7jGRMGKNrew2oeQQabwXH9KAQd g==;
X-IronPort-AV: E=McAfee;i="6400,9594,10406"; a="349061045"
X-IronPort-AV: E=Sophos;i="5.92,266,1650956400"; d="scan'208";a="349061045"
Received: from fmsmga008.fm.intel.com ([10.253.24.58])
 by orsmga105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Jul 2022 19:06:37 -0700
X-IronPort-AV: E=Sophos;i="5.92,266,1650956400"; d="scan'208";a="653160505"
Received: from cpio-build-prc1.sh.intel.com ([10.239.85.209])
 by fmsmga008-auth.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Jul 2022 19:06:36 -0700
From: Lu Ken <ken.lu@intel.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	min.m.xu@intel.com,
	Lu Ken <ken.lu@intel.com>
Subject: [PATCH V4 2/3] efi/tpm.c: Uses grub_strcpy() to replace grub_memcpy()
Date: Wed, 13 Jul 2022 10:06:11 +0800
Message-Id: <bca36c40d04bce1cb39f9562b0c99497bad7bfa0.1657673336.git.ken.lu@intel.com>
X-Mailer: git-send-email 2.31.1
In-Reply-To: <cover.1657673336.git.ken.lu@intel.com>
References: <cover.1657673336.git.ken.lu@intel.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=134.134.136.100; envelope-from=ken.lu@intel.com;
 helo=mga07.intel.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 13 Jul 2022 02:06:41 -0000

The event description is a string, so using grub_strcpy() is cleaner way than
grub_memcpy().

Signed-off-by: Lu Ken <ken.lu@intel.com>
---
 grub-core/commands/efi/tpm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
index 7acf51049..1893e5c54 100644
--- a/grub-core/commands/efi/tpm.c
+++ b/grub-core/commands/efi/tpm.c
@@ -175,7 +175,7 @@ grub_tpm1_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
   event->PCRIndex = pcr;
   event->EventType = EV_IPL;
   event->EventSize = grub_strlen (description) + 1;
-  grub_memcpy (event->Event, description, event->EventSize);
+  grub_strcpy (event->Event, description);
 
   algorithm = TCG_ALG_SHA;
   status = efi_call_7 (tpm->log_extend_event, tpm, (grub_addr_t) buf, (grub_uint64_t) size,
@@ -212,7 +212,7 @@ grub_tpm2_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
   event->Header.EventType = EV_IPL;
   event->Size =
     sizeof (*event) - sizeof (event->Event) + grub_strlen (description) + 1;
-  grub_memcpy (event->Event, description, grub_strlen (description) + 1);
+  grub_strcpy (event->Event, description);
 
   status = efi_call_5 (tpm->hash_log_extend_event, tpm, 0, (grub_addr_t) buf,
 		       (grub_uint64_t) size, event);
-- 
2.31.1


