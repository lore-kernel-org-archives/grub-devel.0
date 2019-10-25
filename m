Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iO0ZV-0008Pw-Eu
	for mharc-grub-devel@gnu.org; Fri, 25 Oct 2019 10:28:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45673)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mathieu.tl@gmail.com>) id 1iO0ZR-0008Ef-Tx
 for grub-devel@gnu.org; Fri, 25 Oct 2019 10:28:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mathieu.tl@gmail.com>) id 1iO0ZQ-0004s4-Dz
 for grub-devel@gnu.org; Fri, 25 Oct 2019 10:28:05 -0400
Received: from mail-qt1-x843.google.com ([2607:f8b0:4864:20::843]:34840)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <mathieu.tl@gmail.com>)
 id 1iO0ZQ-0004rg-A7
 for grub-devel@gnu.org; Fri, 25 Oct 2019 10:28:04 -0400
Received: by mail-qt1-x843.google.com with SMTP id m15so3539876qtq.2
 for <grub-devel@gnu.org>; Fri, 25 Oct 2019 07:28:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=Y9pO1ipxzKc0HY0WPi4BXJAay11fybt71ledl1xPUa0=;
 b=tFhq3Eg5DIhLj6UOR54CvVoJv4MLY/7nTQwkCqV0aJ9fNhiogINJhjDm3Chc/VVO7r
 u88mjclEOg6iK8zei02P+e3S+2gfbyk+qUPV8txi3rwXY4VOAe65x1q7lHnnNs9HjwfW
 L6fM5Y9PeaCH9eJVUmQ+qqjw4wS/jeZsna315F6DSzNh3OHcIE0RW/XbVIwU96SQdXvH
 D11DDtpyZr+3ql5u88X63IAZOUhAzRaIxtpO4P5kHoVd6GcjgwF3+KE4qO5n1iR5BAxt
 or/Gpx8HFjHGzR584n8K76/vnY/hO4w6krfkmwIr3nihhnCw5mdorwhpT5sYYLwWJvHY
 XvYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=Y9pO1ipxzKc0HY0WPi4BXJAay11fybt71ledl1xPUa0=;
 b=s7HLadywQBYCLoFrU8614MryIm2/w3VBaCipDtExGK+XYAw0C28jPVO9vTBf1hD9L5
 EkAhTEeVp2oA7FUxYtigMR/REyll4xkHiBXgm9517giiGUruarRk1cNjwD7OtN4O+M7+
 3/1lAWlqxQX8NrzQxDwTGZwoLDvQVYNPr02oCXY9z4spIBQXsQ15dZQVD+PDDZ5KsImW
 lJQ4bV81wQ+GQpgy3eO1l1HSI0noCXLJdrDYiao96ErkuDd6k8IHj9km0aMHJAWyxx4l
 1tfYX6GoiUOFA7OjfkP504elLWbqhvVBJQ2jquohoOcmzAw2bNjufMJEncXp1rSRyF2w
 rUGw==
X-Gm-Message-State: APjAAAVFq9i4UDqtma6YJW/rtOVmkH6X4VXhSWeKorJhS0LFAdXvkpct
 ynNii88ZkYpKKrVn6nD/SCmKMNlrDCA=
X-Google-Smtp-Source: APXvYqwbUISJjKSoR299NyvhymRg1qNIDTeByiVEJvJCMnpZSTPcOIF1VpLM8H8RVDzLlcFCSM37GA==
X-Received: by 2002:a0c:92e3:: with SMTP id c32mr3534526qvc.165.1572013683120; 
 Fri, 25 Oct 2019 07:28:03 -0700 (PDT)
Received: from vaporeon.home.cyphermox.net
 (modemcable166.96-83-70.mc.videotron.ca. [70.83.96.166])
 by smtp.googlemail.com with ESMTPSA id g8sm1585129qta.67.2019.10.25.07.28.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Oct 2019 07:28:02 -0700 (PDT)
From: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
X-Google-Original-From: Mathieu Trudel-Lapierre
 <mathieu.trudel-lapierre@canonical.com>
To: grub-devel@gnu.org
Cc: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Subject: [PATCH] tpm: Pass unknown error as non-fatal,
 but debug print the error we got
Date: Fri, 25 Oct 2019 10:27:54 -0400
Message-Id: <20191025142754.1514-1-mathieu.trudel-lapierre@canonical.com>
X-Mailer: git-send-email 2.20.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::843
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
X-List-Received-Date: Fri, 25 Oct 2019 14:28:08 -0000

Signed-off-by: Mathieu Trudel-Lapierre <mathieu.trudel-lapierre@canonical.com>
Patch-Name: ubuntu-tpm-unknown-error-non-fatal.patch
---
 grub-core/commands/efi/tpm.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
index 32909c192..fdbaaee19 100644
--- a/grub-core/commands/efi/tpm.c
+++ b/grub-core/commands/efi/tpm.c
@@ -155,7 +155,8 @@ grub_tpm1_execute (grub_efi_handle_t tpm_handle,
     case GRUB_EFI_NOT_FOUND:
       return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("TPM unavailable"));
     default:
-      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("Unknown TPM error"));
+      grub_dprintf("tpm", "Unknown TPM error: %" PRIdGRUB_SSIZE, status);
+      return 0;
     }
 }
 
@@ -195,7 +196,8 @@ grub_tpm2_execute (grub_efi_handle_t tpm_handle,
     case GRUB_EFI_NOT_FOUND:
       return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("TPM unavailable"));
     default:
-      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("Unknown TPM error"));
+      grub_dprintf("tpm", "Unknown TPM error: %" PRIdGRUB_SSIZE, status);
+      return 0;
     }
 }
 
@@ -262,7 +264,8 @@ grub_tpm1_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
     case GRUB_EFI_NOT_FOUND:
       return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("TPM unavailable"));
     default:
-      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("Unknown TPM error"));
+      grub_dprintf("tpm", "Unknown TPM error: %" PRIdGRUB_SSIZE, status);
+      return 0;
     }
 }
 
@@ -312,7 +315,8 @@ grub_tpm2_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
     case GRUB_EFI_NOT_FOUND:
       return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("TPM unavailable"));
     default:
-      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, N_("Unknown TPM error"));
+      grub_dprintf("tpm", "Unknown TPM error: %" PRIdGRUB_SSIZE, status);
+      return 0;
     }
 }
 
-- 
2.20.1


