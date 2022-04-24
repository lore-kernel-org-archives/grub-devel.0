Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1niWnj-0003cL-CQ
	for mharc-grub-devel@gnu.org; Sun, 24 Apr 2022 03:36:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41022)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uwu@icenowy.me>) id 1niWng-0003c8-LZ
 for grub-devel@gnu.org; Sun, 24 Apr 2022 03:36:56 -0400
Received: from sender4-op-o18.zoho.com ([136.143.188.18]:17843)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <uwu@icenowy.me>) id 1niWne-0004XV-5T
 for grub-devel@gnu.org; Sun, 24 Apr 2022 03:36:55 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1650785808; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=n8c6IObHtN9YW1VUu9oUzahqyLXPmRNBGET8GqrkVsEaH6u5uYN3+hiZ2eLzzbZnwm0lAR2OnZaXmQY8cpTEjl7UBud8xDFcZV1v4DUzLyIaEDnPNBvxrxdcW4vUc8xQo13oFNxh4SyCsy6K5l/UGcbvjPgiPAvmAWQWxN3H56E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1650785808;
 h=Content-Transfer-Encoding:Cc:Date:From:MIME-Version:Message-ID:Subject:To; 
 bh=xgC2daiAQLtuOeGKNKLk3l+zPXGvAwZ6IIKlLvZ17t4=; 
 b=cmyoQSRRcqjbaVXKpCE3GYVG/wGKjKF8z96JFMganznB+ZCjiFLjHz6FOYq0Oojge61bnbS/JFfolQVkq5x70PkkWKc1Wzqt37ZzQi+kq3grTKiTZWKLw0uConxcpdp1+Cic/W+2s+39h9LwerF9epm9DyOldUnsS7nYNP+UmF4=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=icenowy.me;
 spf=pass  smtp.mailfrom=uwu@icenowy.me;
 dmarc=pass header.from=<uwu@icenowy.me>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1650785808; 
 s=zmail; d=icenowy.me; i=uwu@icenowy.me;
 h=From:From:To:To:Cc:Cc:Subject:Subject:Date:Date:Message-Id:Message-Id:MIME-Version:Content-Transfer-Encoding:Reply-To;
 bh=xgC2daiAQLtuOeGKNKLk3l+zPXGvAwZ6IIKlLvZ17t4=;
 b=OhM+u6Nklzew/P8e5VqSaU8c4lzTPq7DfZVmZl8QrfxNN4JQfwoXPjNBWaLAMBvK
 BTSmWbA3uyOEYsocgw5Gqs7bNtmWjPTvY3raUA7McBKEPLWSsXQOBHxCvmgYCOMsQ6S
 oi0xXzSjj7k6DkVAOb5erU5/MxjgV7RGo5xSjYdE=
Received: from petra.. (64.225.114.122 [64.225.114.122]) by mx.zohomail.com
 with SMTPS id 1650785807311210.23154361465197;
 Sun, 24 Apr 2022 00:36:47 -0700 (PDT)
From: Icenowy Zheng <uwu@icenowy.me>
To: grub-devel@gnu.org
Cc: Icenowy Zheng <uwu@icenowy.me>
Subject: [PATCH] grub-install: Allow to install to non-EFI ESP when --force
Date: Sun, 24 Apr 2022 15:36:33 +0800
Message-Id: <20220424073633.119244-1-uwu@icenowy.me>
X-Mailer: git-send-email 2.35.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
Received-SPF: pass client-ip=136.143.188.18; envelope-from=uwu@icenowy.me;
 helo=sender4-op-o18.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Sun, 24 Apr 2022 07:36:56 -0000

Although the EFI specification enforces support for FAT ESP, it's free
for EFI implementations to implement support for ESPs with other formats
(e.g. ext4, ntfs, etc), and at least U-Boot EFI will support ext4 ESP if
U-Boot is built with ext4 support. In some situations a GRUB
installation on such a non-FAT ESP could be useful (e.g. a NTFS-based
USB disk that can dual boot a Windows installation media and a Linux
LiveCD).

As this is advanced and implementation-dependent behavior, let
grub-install allow this kind of installation, but only when --force is
specified.

Signed-off-by: Icenowy Zheng <uwu@icenowy.me>
---
 util/grub-install.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/util/grub-install.c b/util/grub-install.c
index d601c3e8d..1f5d58b2b 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -1092,7 +1092,15 @@ main (int argc, char *argv[])
 	efidir_is_mac = 1;
 
       if (!efidir_is_mac && grub_strcmp (fs->name, "fat") != 0)
-	grub_util_error (_("%s doesn't look like an EFI partition"), efidir);
+	{
+	  if (force)
+	    grub_util_warn (_
+			    ("%s doesn't look like an EFI partition, system may not boot"),
+			    efidir);
+	  else
+	    grub_util_error (_("%s doesn't look like an EFI partition"),
+			     efidir);
+	}
 
       /* The EFI specification requires that an EFI System Partition must
 	 contain an "EFI" subdirectory, and that OS loaders are stored in
-- 
2.35.1


