Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jHmjE-0004rM-Qa
	for mharc-grub-devel@gnu.org; Fri, 27 Mar 2020 07:00:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54995)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <f.suligoi@asem.it>) id 1jHmjB-0004oR-UJ
 for grub-devel@gnu.org; Fri, 27 Mar 2020 07:00:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <f.suligoi@asem.it>) id 1jHmj6-0005eD-0b
 for grub-devel@gnu.org; Fri, 27 Mar 2020 07:00:41 -0400
Received: from smtp.asem.it ([151.1.184.197]:56214)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <f.suligoi@asem.it>) id 1jHmj5-00049L-EF
 for grub-devel@gnu.org; Fri, 27 Mar 2020 07:00:35 -0400
Received: from webmail.asem.it by asem.it (smtp.asem.it)
 (SecurityGateway 6.5.1) with ESMTP id SG000170908.MSG 
 for <grub-devel@gnu.org>; Fri, 27 Mar 2020 11:55:11 +0100S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; s=s1024; d=asem.it;
 h=from:to:cc:subject:date:message-id:mime-version:content-type;
 bh=k6I4jl7dFmaMSnkNlZ402yrYqgwehyWfxF1iD6LxEsQ=;
 b=LwwQDCvfHBlI2U8J/CK4OEZP5fHz1HHvB1vUrBNXvcVV8N45zCo+fF+ujsX24p
 edPl+Qhh703r0wKZOps3Fm/wCDff+2QKkkPPLOrtwXRGsbViG4ht0+BaynycaV
 VkYKCwC4w13rKgDGbW/qQPHKWc6ttc7E7b1BDrTb8Lgjs1M=
Received: from ASAS044.asem.intra (172.16.16.44) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id 15.1.1261.35; Fri, 27
 Mar 2020 11:55:09 +0100
Received: from flavio-x.asem.intra (172.16.17.208) by ASAS044.asem.intra
 (172.16.16.44) with Microsoft SMTP Server id 15.1.1261.35 via Frontend
 Transport; Fri, 27 Mar 2020 11:55:09 +0100
From: Flavio Suligoi <f.suligoi@asem.it>
To: <grub-devel@gnu.org>
CC: Flavio Suligoi <f.suligoi@asem.it>
Subject: [PATCH] efi: add missed space in GRUB_EFI_GLOBAL_VARIABLE_GUID
Date: Fri, 27 Mar 2020 11:54:49 +0100
Message-ID: <1585306489-1220-1-git-send-email-f.suligoi@asem.it>
X-Mailer: git-send-email 2.7.4
MIME-Version: 1.0
Content-Type: text/plain
X-SGHeloLookup-Result: pass smtp.helo=webmail.asem.it (ip=172.16.16.44)
X-SGSPF-Result: none (smtp.asem.it)
X-SGOP-RefID: str=0001.0A090205.5E7DDB8E.0020, ss=1, re=0.000, recu=0.000,
 reip=0.000, cl=1, cld=1, fgs=0 (_st=1 _vt=0 _iwf=0)
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
 [fuzzy]
X-Received-From: 151.1.184.197
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 27 Mar 2020 11:00:43 -0000

Signed-off-by: Flavio Suligoi <f.suligoi@asem.it>
---
 include/grub/efi/api.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/grub/efi/api.h b/include/grub/efi/api.h
index d6f4de1..937058d 100644
--- a/include/grub/efi/api.h
+++ b/include/grub/efi/api.h
@@ -1295,7 +1295,7 @@ struct grub_efi_runtime_services
   (*convert_pointer) (grub_efi_uintn_t debug_disposition, void **address);
 
 #define GRUB_EFI_GLOBAL_VARIABLE_GUID \
-  { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03, 0x2B,0x8C }}
+  { 0x8BE4DF61, 0x93CA, 0x11d2, { 0xAA, 0x0D, 0x00, 0xE0, 0x98, 0x03, 0x2B, 0x8C }}
 
 
   grub_efi_status_t
-- 
2.7.4


