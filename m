Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f4xG2-0006EY-Te
	for mharc-grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40274)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f4xG0-0006DP-Fn
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <nvinson234@gmail.com>) id 1f4xFz-0003Mj-F3
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:28 -0400
Received: from mail-pl0-x241.google.com ([2607:f8b0:400e:c01::241]:37657)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <nvinson234@gmail.com>)
	id 1f4xFz-0003MX-8e
	for grub-devel@gnu.org; Sat, 07 Apr 2018 19:28:27 -0400
Received: by mail-pl0-x241.google.com with SMTP id v5-v6so2844669plo.4
	for <grub-devel@gnu.org>; Sat, 07 Apr 2018 16:28:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:subject:date:message-id:in-reply-to:references:in-reply-to
	:references; bh=GFoc/TyhG2AGjYrEY9A51Vq67XJvH6/2eUEXD8rsuJM=;
	b=n5pyojkXXrvWsSm8zNXTz7rW5+oJ00ZdUjuUON1crUlswlcjzLECabHvTirgzgAwhJ
	FLkDYAcpWJuaPh91/TD6RbzPEhdu+YZOvHKq623bEOIMzzd1WOK6UEjKSJECfgKa6vCR
	ZqCnBghGmNHD8ZmksABXA7knXpY81tHu7LnLEU7GXIG9C8R41lMb58kSFHBNVEgKxIGS
	AWdUE1tIXTqD82RVEho14lDlOp6oxpK1GRMw42H/AUmDsE42enyX1xlj4bJj5BNbBAS0
	nMzoo7t2G5SEvFdiXYnnQHzEIOaCe4sObZDYjEsxM5fs76EVLcM5LJ4nSi08my7EcUKk
	L/NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references:in-reply-to:references;
	bh=GFoc/TyhG2AGjYrEY9A51Vq67XJvH6/2eUEXD8rsuJM=;
	b=KS1SzAEEOo5Uke/Or+qamMIh1WXJyNggJAUSAsQ8cFxnyVV/eDNbqGc9JY+2DWaJJv
	gbVtwVS+63HtjbbRMVxhtvH1etZzUf4dD6M5tutbs8iGhUAAz7VJTozxbQMTRtRFCvnW
	n2vxNdjOzpB0HYtSW9eVU4ZsF1LvT1YtNOB36HtdHLjNQxeUm4NqFmXSM2fzcS4p+g3t
	1GzSRkB1FXByP4JsVv6W/ObjWfrh7Q3sW7i2yOLBTwvD/GtzlinRp9DJP8dptWNzyPk2
	+aWteHkDUdPoky91aSzffVLWJKTz0Os1ZVvVuQNuXunih7GQEs78tLW/zWAg4olzLAml
	Yi7A==
X-Gm-Message-State: AElRT7GOe+s9jWmX7jhwxiAfifbvv3naMGy6NbaL5wmVUQ2qdZCRS3Wr
	yF2v03mxTUfL+pe8T9UbHEQK0A==
X-Google-Smtp-Source: AIpwx4/jSYFSzZcFj8aLuiHS7O8gfaortEMYAuvlGcfmV+++XDtfO3PUHH+YEZkbZWLwggfZqrzuYA==
X-Received: by 2002:a17:902:76c3:: with SMTP id
	j3-v6mr27402641plt.257.1523143705994; 
	Sat, 07 Apr 2018 16:28:25 -0700 (PDT)
Received: from localhost.localdomain ([2601:602:9c01:e86a:2ec2:3a19:cd81:76ab])
	by smtp.googlemail.com with ESMTPSA id
	85sm26092944pfz.155.2018.04.07.16.28.24 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 07 Apr 2018 16:28:24 -0700 (PDT)
From: Nicholas Vinson <nvinson234@gmail.com>
To: grub-devel@gnu.org
Subject: [GRUB PARTUUID PATCH V9 1/5] Centralize guid prints
Date: Sat,  7 Apr 2018 16:28:10 -0700
Message-Id: <284de397a106cb4d7a08c623ed35f807e6a7d019.1523131110.git.nvinson234@gmail.com>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <cover.1523131110.git.nvinson234@gmail.com>
References: <cover.1523131110.git.nvinson234@gmail.com>
In-Reply-To: <cover.1523131110.git.nvinson234@gmail.com>
References: <cover.1523131110.git.nvinson234@gmail.com>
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
X-List-Received-Date: Sat, 07 Apr 2018 23:28:29 -0000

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
2.16.3


