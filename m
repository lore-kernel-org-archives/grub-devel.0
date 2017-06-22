Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dO1Io-0006Tk-A5
	for mharc-grub-devel@gnu.org; Thu, 22 Jun 2017 08:33:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42698)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pali.rohar@gmail.com>) id 1dO1Il-0006Te-Vy
	for grub-devel@gnu.org; Thu, 22 Jun 2017 08:33:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pali.rohar@gmail.com>) id 1dO1Ih-0002nS-Qo
	for grub-devel@gnu.org; Thu, 22 Jun 2017 08:33:36 -0400
Received: from mail-wr0-x241.google.com ([2a00:1450:400c:c0c::241]:36560)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <pali.rohar@gmail.com>)
	id 1dO1Ih-0002kN-Jx
	for grub-devel@gnu.org; Thu, 22 Jun 2017 08:33:31 -0400
Received: by mail-wr0-x241.google.com with SMTP id 77so4322561wrb.3
	for <grub-devel@gnu.org>; Thu, 22 Jun 2017 05:33:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id;
	bh=zXiMds0rW3w74egdDmUW27Dg8uS/8K/pF5e60ExgVAw=;
	b=VT0JGe16K2mPo4IbJ6bxh93fDnfsMuyzO7vdC5WSXSNrNYkU99qRCCGe5vyiivG/3H
	bJQ8i+RSJsDX56oSTqC/XJU3EAC9gmaevyLhknIdJywMjfA5S+Cwzkuny3m+XgKdoUVu
	WAqbSrF5peFaW/gcj4fjw1T0NswdDh8rmF/zVtvFmMYOqwI1GktKKNbLbvwx7Xal74Tj
	VO/WEFvrfJ9jg21Ou+3PB8g2fokh2Ulcogtj4nvOfdE5XeaEcOaG09RL7V8BfoWsMc8z
	TXF38O/iBFXEouGTLubxazgHsCzqORlOXq/308I61LAyTeImtqMad0JNdosJqPC4mx27
	9xSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id;
	bh=zXiMds0rW3w74egdDmUW27Dg8uS/8K/pF5e60ExgVAw=;
	b=OJ3eYMIktI1EizteHRcdolVlWoTpgbtTugZdDuX2vAmY0CKsMjraAzBr64pdTti/7e
	JoWv63pIN0ynxPKtFMoiXCv4tdsvH9pGjfkLcma3tudxlR1pKLhlYWeQFjTlT/WyRreb
	7AI6W3JTDEQ3Uqxu2gkNpcNFOIkccVwMEEYKn0PQ14SrvyUKi5ELm7T0uNqbCNXeXX3b
	+9A6lOcF3tpOt/+Jvol8hBlCvcKsUrgmu8BF5s/JSWwNe03RAtcjaW9i+g6UnE6HXo6Q
	Yg15G4RvJV4ByCOQPJEfTG5DJKccwaypWu5yGsfvZP6HxJ/+YsEi8kgTHBjj5O0M4waP
	T1Xg==
X-Gm-Message-State: AKS2vOxM2uAbQgJucijMHXM0Stde/WdJFJwEMuQe5/ZHFNJeHGVEaF8n
	1edQvRSCp53hMPGF
X-Received: by 10.28.54.65 with SMTP id d62mr1279993wma.85.1498134808661;
	Thu, 22 Jun 2017 05:33:28 -0700 (PDT)
Received: from localhost.localdomain (ip-88-212-34-237.antik.sk.
	[88.212.34.237]) by smtp.gmail.com with ESMTPSA id
	m63sm1036329wma.18.2017.06.22.05.33.27
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 22 Jun 2017 05:33:27 -0700 (PDT)
From: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali.rohar@gmail.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Pali=20Roh=C3=A1r?= <pali.rohar@gmail.com>
Subject: [PATCH] * grub-core/fs/udf.c: Fix reading label, lvd.ident is dstring
Date: Thu, 22 Jun 2017 14:33:17 +0200
Message-Id: <1498134797-11903-1-git-send-email-pali.rohar@gmail.com>
X-Mailer: git-send-email 1.7.9.5
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::241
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
X-List-Received-Date: Thu, 22 Jun 2017 12:33:37 -0000

UDF dstring has stored length in the last byte of buffer. Therefore last
byte is not part of recorded characters. And empty string in dstring is
encoded as empty buffer, including first byte (compression id).
---
I'm not sure how Grub2 should handle empty label. Current patch set
empty buffer for empty label. But it is possible to ignore and do not
set label in this case at all.
---
 grub-core/fs/udf.c |   21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
index 839bff8..e7a4d4e 100644
--- a/grub-core/fs/udf.c
+++ b/grub-core/fs/udf.c
@@ -860,6 +860,25 @@ read_string (const grub_uint8_t *raw, grub_size_t sz, char *outbuf)
   return outbuf;
 }
 
+static char *
+read_dstring (const grub_uint8_t *raw, grub_size_t sz, char *outbuf)
+{
+  grub_size_t len;
+
+  if (raw[0] == 0)
+    {
+      if (!outbuf)
+        outbuf = grub_malloc (1);
+      outbuf[0] = 0;
+      return outbuf;
+    }
+
+  len = raw[sz - 1];
+  if (len > sz - 1)
+    len = sz - 1;
+  return read_string (raw, len, outbuf);
+}
+
 static int
 grub_udf_iterate_dir (grub_fshelp_node_t dir,
 		      grub_fshelp_iterate_dir_hook_t hook, void *hook_data)
@@ -1197,7 +1216,7 @@ grub_udf_label (grub_device_t device, char **label)
 
   if (data)
     {
-      *label = read_string (data->lvd.ident, sizeof (data->lvd.ident), 0);
+      *label = read_dstring (data->lvd.ident, sizeof (data->lvd.ident), 0);
       grub_free (data);
     }
   else
-- 
1.7.9.5


