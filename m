Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1exddI-0006So-US
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33094)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddG-0006Rp-KQ
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1exddF-0007sW-Nv
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:14 -0400
Received: from mail-pl0-x242.google.com ([2607:f8b0:400e:c01::242]:46146)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1exddF-0007rh-Hu
	for grub-devel@gnu.org; Sun, 18 Mar 2018 15:06:13 -0400
Received: by mail-pl0-x242.google.com with SMTP id f5-v6so8900639plj.13
	for <grub-devel@gnu.org>; Sun, 18 Mar 2018 12:06:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=EM7Ez10a9x1gvSoxpZNeQxnMdYLFFN55CyskIX0Fsk8=;
	b=dvmcpUf7rLdhktUpYrlh4jUmycsMY6lhsPAtJMXYYkPBz/hmbTRFnbAtHhFNDswLYg
	kB9p0l5Gf/H3Oz19QlCBnw3icz+U3NzSyCIcI+vZEf6WIBJucap8jgwKp4GNe+pJZafg
	yeigpwTL2z3hUZUJhZu4SWgDLF4e6kZh+MfEJWZg5aKBgJpWc4P2WK1FBiKjRAZNw5TT
	TKvIHo5fE+goTmAkSuQLiWIhGpTK7GgCfK/8kcrxhBSOvrj7ivnZ62VX7MtLoS7jgBHM
	30ZXIcu+BTmPYKs3GurEurXDXzCH+jsigdOvEwGGFvL3qpm0ZEdL5tMH4wzQMjd7uZff
	8Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=EM7Ez10a9x1gvSoxpZNeQxnMdYLFFN55CyskIX0Fsk8=;
	b=Y5vo/VJsb75ZutvwOCQZ71ylnbKcTqQasl8D+Tqh4wzLy63UwEMc8zPy/0wwzoM/t8
	Cq7gkS0eBwBFJ6Wz7KoXF894d8aVZxs7ynBnh7sNcnlD/Bk9qowfNlsAhtE3yP+X1rl0
	1wkzWX0yB25hwRy9p7oOqY2/TKCh7ZArQWDJk38/RqHnNrVra9g+60bYhETZqjPN6jaa
	vW2dKjvpSfZgPSu3tgaaIpUpkjEfTS9R8JO4+3rr1d1F/zd8xKcPL0LoKN4IZkapzHXw
	I6AVUMw81l23MRagGO0HSEBWbaLr6GKx0pd2Yq8ewbF7ROpWgwp56JdUQMjrJbJJZI9i
	e5eA==
X-Gm-Message-State: AElRT7H9tA7i4X/UxLrdf17e0QruJcWocUje/FGwCCEXLcfD44rbKP2F
	eotLybRqRuqjfu2tMqpK6EXVIA==
X-Google-Smtp-Source: AG47ELsLbsOQBPOSu+MdtTIUc+04ZJ863Epr3qnZbMS50mK9uWYKRIr9hslbC9pMpLyEYxOV2OWiKg==
X-Received: by 2002:a17:902:8697:: with SMTP id
	g23-v6mr10006456plo.393.1521399972064; 
	Sun, 18 Mar 2018 12:06:12 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	188sm18706437pfe.93.2018.03.18.12.06.10 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 18 Mar 2018 12:06:11 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V6 1/4] Centralize guid prints
Date: Sun, 18 Mar 2018 12:06:00 -0700
Message-Id: <16cae1be2fd9078738bbb7bf0ace0e82a0895453.1521398887.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.16.2
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
In-Reply-To: <cover.1521398887.git.nvinson234@gmail.com>
References: <cover.1521398887.git.nvinson234@gmail.com>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400e:c01::242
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
X-List-Received-Date: Sun, 18 Mar 2018 19:06:15 -0000

Define print_gpt_guid(), so there is a central function for printing
GUID strings.  This change is a precursor for later patches which rely
on this logic.

Signed-off-by: Nicholas Vinson <nvinson234@gmail.com>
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
2.16.2


