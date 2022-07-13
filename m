Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oBRlx-0006cm-0O
	for mharc-grub-devel@gnu.org; Tue, 12 Jul 2022 22:06:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54152)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1oBRlu-0006Yh-EH
 for grub-devel@gnu.org; Tue, 12 Jul 2022 22:06:38 -0400
Received: from mga07.intel.com ([134.134.136.100]:53847)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ken.lu@intel.com>) id 1oBRls-0005F7-Kx
 for grub-devel@gnu.org; Tue, 12 Jul 2022 22:06:38 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1657677996; x=1689213996;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=lv+ydjWhdAp1PhxhhF57T5ch0jVn1gMn2UL/m0K2LTU=;
 b=D6903Xw4J5Qtus8Q2xxtPLyHqSgXt8SmpWhqS/Bz2LRfqQcq++P4weJr
 Fj0/siVwiE3RLd4I0b6iYa0YuejmdjhVFSX/Dl65IjG0Y/Wfe0bYvKnC4
 ohq4SMvm+RqGJGbwCc0QKxU5/9BGlE3ibrXl3PWf1fcjYdPCRZfZrFZJs
 XrszeS9+TMqxcsy5jUeP64tp57K2uR5P81CsZZPM5ybsZM5OtZuvrJ0TR
 3dbxGZmIehHhSaaJqvu5ZoJTEJ1cTeQfyDQCqp2rrvwE3UnIaNvQGaDzY
 aMg/J8KSgQ7yhGQ/FJ4M/1p0D51lcPLv5phQuS/JEn9MGZuV4nIXWAS0A g==;
X-IronPort-AV: E=McAfee;i="6400,9594,10406"; a="349061033"
X-IronPort-AV: E=Sophos;i="5.92,266,1650956400"; d="scan'208";a="349061033"
Received: from fmsmga008.fm.intel.com ([10.253.24.58])
 by orsmga105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Jul 2022 19:06:34 -0700
X-IronPort-AV: E=Sophos;i="5.92,266,1650956400"; d="scan'208";a="653160478"
Received: from cpio-build-prc1.sh.intel.com ([10.239.85.209])
 by fmsmga008-auth.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 12 Jul 2022 19:06:33 -0700
From: Lu Ken <ken.lu@intel.com>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl,
	min.m.xu@intel.com,
	Lu Ken <ken.lu@intel.com>
Subject: [PATCH V4 1/3] efi/tpm.c: Refine the status of log event
Date: Wed, 13 Jul 2022 10:06:10 +0800
Message-Id: <c0dd34ecc97fd32ffe84e42e50895ab5d9730aac.1657673336.git.ken.lu@intel.com>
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
X-List-Received-Date: Wed, 13 Jul 2022 02:06:38 -0000

1. Use macro GRUB_ERR_NONE instead of hard code 0.
2. Keep lowercase of the first char for the status string of log event.

Signed-off-by: Lu Ken <ken.lu@intel.com>
---
 grub-core/commands/efi/tpm.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
index a97d85368..7acf51049 100644
--- a/grub-core/commands/efi/tpm.c
+++ b/grub-core/commands/efi/tpm.c
@@ -135,17 +135,17 @@ grub_efi_log_event_status (grub_efi_status_t status)
   switch (status)
     {
     case GRUB_EFI_SUCCESS:
-      return 0;
+      return GRUB_ERR_NONE;
     case GRUB_EFI_DEVICE_ERROR:
-      return grub_error (GRUB_ERR_IO, N_("Command failed"));
+      return grub_error (GRUB_ERR_IO, N_("command failed"));
     case GRUB_EFI_INVALID_PARAMETER:
-      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Invalid parameter"));
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("invalid parameter"));
     case GRUB_EFI_BUFFER_TOO_SMALL:
-      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("Output buffer too small"));
+      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("output buffer too small"));
     case GRUB_EFI_NOT_FOUND:
       return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("TPM unavailable"));
     default:
-      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("Unknown TPM error"));
+      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("unknown TPM error"));
     }
 }
 
-- 
2.31.1


