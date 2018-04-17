Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8JIH-0007OT-Iv
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f8JIF-0007NG-8p
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f8JIE-00070Q-8p
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:39 -0400
Received: from mail-pl0-x241.google.com ([2607:f8b0:400e:c01::241]:37478)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f8JIE-0006zx-1f
	for grub-devel@gnu.org; Tue, 17 Apr 2018 01:36:38 -0400
Received: by mail-pl0-x241.google.com with SMTP id f7-v6so4314015plr.4
	for <grub-devel@gnu.org>; Mon, 16 Apr 2018 22:36:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=yZ2T35fuijS0KOZWaxrkLqFXrrepbl8XIEM4KJklzHI=;
	b=q06lZEO737xHb5ClFPFZWuFhsq2pVGhYvRYbZzV+hN8Jrr6Ub3kiOXUQytX8w3MvgG
	VY9NHiswMZdfICiaY/pKcNzVVs0cRvSn7dEreqToJE7XrUHo7w5dfvYIqjBctXY8cdyo
	A5wHWqHNOiyHIGDBOgLiPFOsK33T6E10fkdDjY2WZPcB5SBU0HfvEAjwVnCc+16aQSgt
	rDWr/hb2kgK7vRBP18iaj/jE7aq58tlLguhF7WqNCAV/UoeeOqjHlQzNQGm3S9xQT3oE
	unikVBm6BHqg8p0ymcGadEkZ+1L0fk9Wl6TfnA3HuEwEAZATSQaVu5jV3T9jriiwf6HM
	EVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=yZ2T35fuijS0KOZWaxrkLqFXrrepbl8XIEM4KJklzHI=;
	b=s3RWcmXPfLZeFXpHiDD0iw3k8s958Cu4i5dnFRZuOByYeKDwrbEwvYiRewYm27EQDq
	K0B4i8txQPpOGkHR9RlYg3LL2ciZ8RiqkoXCkyGUfZVH4gBumxZUybQGIimmdWvQa4AF
	lnEfZbp+tsJXceAWBxah0VFCNpWLEx0dubNSfx7WRw3/iNgpnYfl84yKZ69yotvuIXvi
	0zAUrpWP1cYGCWiHTjL52wclqSzVA2ivkCRqGwuz4Oev0QRjQbdXkiFnGtif5oY7+BEl
	DDVUZFPUIvWJibsCPkajeKBlgtlEq0nKjEbxP3ti2GiZ9qnvoFWBx+4TjjT8dr7Kk0cf
	Wuww==
X-Gm-Message-State: ALQs6tDOLjEEEBJz0g3WDQUHz1SjbY6FJyLg2GYEoMsZjorV4yi5/9GY
	FQ5MHSt38yoTHU30Vh4K9GX1hA==
X-Google-Smtp-Source: AIpwx4+O7fTFBK2wBGgsoReHZBbe89WrQWsERmK9ZPok3BbzxrHZ2kpJM0W0SwtLk3OAYD0cK1aDNg==
X-Received: by 2002:a17:902:444:: with SMTP id
	62-v6mr748151ple.127.1523943396758; 
	Mon, 16 Apr 2018 22:36:36 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	f12sm23022435pgr.37.2018.04.16.22.36.35 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 16 Apr 2018 22:36:35 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V10 1/4] Centralize guid prints
Date: Mon, 16 Apr 2018 22:36:23 -0700
Message-Id: <9f3431f08cb1cb2261f5f5711199824c87bc5cad.1523852846.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <cover.1523852846.git.nvinson234@gmail.com>
References: <cover.1523852846.git.nvinson234@gmail.com>
In-Reply-To: <cover.1523852846.git.nvinson234@gmail.com>
References: <cover.1523852846.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::241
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
X-List-Received-Date: Tue, 17 Apr 2018 05:36:40 -0000

Define print_gpt_guid(), so there is a central function for printing
GUID strings.  This change is a precursor for later patches which rely
on this logic.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

---
 util/grub-probe.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/util/grub-probe.c b/util/grub-probe.c
index 8ac527d2f..21cb80fbe 100644
--- a/util/grub-probe.c
+++ b/util/grub-probe.c
@@ -129,6 +129,20 @@ get_targets_string (void)
   return str;
 }
 
+static int
+print_gpt_guid (grub_gpt_part_guid_t guid)
+{
+  guid.data1 = grub_le_to_cpu32 (guid.data1);
+  guid.data2 = grub_le_to_cpu16 (guid.data2);
+  guid.data3 = grub_le_to_cpu16 (guid.data3);
+
+  return grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
+		      guid.data1, guid.data2, guid.data3, guid.data4[0],
+		      guid.data4[1], guid.data4[2], guid.data4[3],
+		      guid.data4[4], guid.data4[5], guid.data4[6],
+		      guid.data4[7]);
+}
+
 static void
 do_print (const char *x, void *data)
 {
@@ -641,21 +655,7 @@ probe (const char *path, char **device_names, char delim)
 
               if (grub_disk_read (dev->disk, p->offset, p->index,
                                   sizeof (gptdata), &gptdata) == 0)
-                {
-                  grub_gpt_part_type_t gpttype;
-                  gpttype.data1 = grub_le_to_cpu32 (gptdata.type.data1);
-                  gpttype.data2 = grub_le_to_cpu16 (gptdata.type.data2);
-                  gpttype.data3 = grub_le_to_cpu16 (gptdata.type.data3);
-                  grub_memcpy (gpttype.data4, gptdata.type.data4, 8);
-
-                  grub_printf ("%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
-                               gpttype.data1, gpttype.data2,
-                               gpttype.data3, gpttype.data4[0], 
-                               gpttype.data4[1], gpttype.data4[2],
-                               gpttype.data4[3], gpttype.data4[4],
-                               gpttype.data4[5], gpttype.data4[6],
-                               gpttype.data4[7]);
-                }
+		print_gpt_guid(gptdata.type);
               dev->disk->partition = p;
             }
           putchar (delim);
-- 
2.17.0


