Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jKbQc-0008NN-QG
	for mharc-grub-devel@gnu.org; Sat, 04 Apr 2020 01:33:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57791)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <MChang@suse.com>) id 1jKbQZ-0008Ja-Ea
 for grub-devel@gnu.org; Sat, 04 Apr 2020 01:33:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jKbQW-0003yA-68
 for grub-devel@gnu.org; Sat, 04 Apr 2020 01:33:06 -0400
Received: from m9a0013g.houston.softwaregrp.com ([15.124.64.91]:60125)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <MChang@suse.com>) id 1jKbQV-0003sg-Vj
 for grub-devel@gnu.org; Sat, 04 Apr 2020 01:33:04 -0400
Received: FROM m9a0013g.houston.softwaregrp.com (15.121.0.191) BY
 m9a0013g.houston.softwaregrp.com WITH ESMTP; 
 Sat,  4 Apr 2020 05:31:55 +0000
Received: from M9W0067.microfocus.com (2002:f79:be::f79:be) by
 M9W0068.microfocus.com (2002:f79:bf::f79:bf) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10; Sat, 4 Apr 2020 05:31:59 +0000
Received: from NAM12-DM6-obe.outbound.protection.outlook.com (15.124.72.13) by
 M9W0067.microfocus.com (15.121.0.190) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256_P256) id
 15.1.1591.10 via Frontend Transport; Sat, 4 Apr 2020 05:31:59 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=AVmObaGkiaBMK8Y2axx/tALjVbo7+4lVTXrRi+2gAFiaMpIns4BJRcs5wqRYLxv+62cXNXcjlqvMtU5gQgXXJpqFTDKMihEgNjMtwouJKNBj33U0tIa3dGcV3dpaWK6S1oyB6uwFpalJLJIkU0JJ1onZEhR4mh1ivWykCjO09JhXNJE/PDU/mVhxpu5yXlpVVlVr+1MdYmu59Lbnzu/ssejmCO1rw3g+FlVWfXTMAqX/Wv//xdN5rYqLwMS9uMVxwT6dEd89hwbdjlYDIukwfu9aIwOBNEGIWiCOT5jfn50uJU2+JFLeGLyAzZwgGgLZA2cpfisrzI4Q10LY7L6Biw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8TJ7jQ28eETgxCtoNxD9g8bVNPaFf9rxNl65O14wOec=;
 b=JgwypKNkcMP+VGh+tT+b4bAZq1EwGCn73uFofz+6/+GQ8jG2boYtNxTDGGqMu5QmwqtJpQYbHUgYZAxbt6DDAa3KTAAGSf+nVfwymIe3HZPwld+vv4KfWEc58sgs3o34ETh3LmP+fNjTJ4S7wL3UWqLbmJrRKzjOpSVSeD/ay7W66kw+OXW4loDGuNb9PbkeB+pdziOK/DJvkjz5RzU7cuPEW4bf+2pp6OUg5f2c1IYFuQTj5ZZugAv8+IdPTy9QFKGmxRlErMS5IQPUmv9PvQmY8Wilsn45yrREr8NwzEO8ywovx6pk5eNfi8wmmOAqIAMDI2j/H0IvXhse3hTZGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=suse.com; dmarc=pass action=none header.from=suse.com;
 dkim=pass header.d=suse.com; arc=none
Authentication-Results: spf=none (sender IP is )
 smtp.mailfrom=MChang@suse.com; 
Received: from BY5PR18MB3140.namprd18.prod.outlook.com (2603:10b6:a03:1a1::17)
 by BY5PR18MB3283.namprd18.prod.outlook.com (2603:10b6:a03:196::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2878.16; Sat, 4 Apr
 2020 05:31:56 +0000
Received: from BY5PR18MB3140.namprd18.prod.outlook.com
 ([fe80::a404:f256:fbe8:c2d]) by BY5PR18MB3140.namprd18.prod.outlook.com
 ([fe80::a404:f256:fbe8:c2d%4]) with mapi id 15.20.2856.019; Sat, 4 Apr 2020
 05:31:55 +0000
From: Michael Chang <mchang@suse.com>
To: <grub-devel@gnu.org>
CC: Olaf Hering <olaf@aepfle.de>, <phcoder@gmail.com>, Daniel Kiper
 <dkiper@net-space.pl>
Subject: [PATCH] cmdline: pass kernel command line as verbatim
Date: Sat, 4 Apr 2020 13:31:40 +0800
Message-ID: <20200404053140.10296-1-mchang@suse.com>
X-Mailer: git-send-email 2.16.4
Content-Type: text/plain
X-ClientProxiedBy: HK0PR03CA0099.apcprd03.prod.outlook.com
 (2603:1096:203:b0::15) To BY5PR18MB3140.namprd18.prod.outlook.com
 (2603:10b6:a03:1a1::17)
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
Received: from localhost.localdomain (2001:b400:e233:f96e:972:afd6:48e4:a448)
 by HK0PR03CA0099.apcprd03.prod.outlook.com (2603:1096:203:b0::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.20.2878.15 via Frontend
 Transport; Sat, 4 Apr 2020 05:31:53 +0000
X-Mailer: git-send-email 2.16.4
X-Originating-IP: [2001:b400:e233:f96e:972:afd6:48e4:a448]
X-MS-PublicTrafficType: Email
X-MS-Office365-Filtering-Correlation-Id: 47f5a634-c933-4b27-0785-08d7d8597c83
X-MS-TrafficTypeDiagnostic: BY5PR18MB3283:
X-Microsoft-Antispam-PRVS: <BY5PR18MB3283B53AFDDFAB3B5934E530ABC40@BY5PR18MB3283.namprd18.prod.outlook.com>
X-MS-Oob-TLC-OOBClassifiers: OLM:8882;
X-Forefront-PRVS: 03630A6A4A
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BY5PR18MB3140.namprd18.prod.outlook.com; PTR:; CAT:NONE;
 SFTY:;
 SFS:(10019020)(4636009)(136003)(366004)(396003)(346002)(376002)(39860400002)(30864003)(66476007)(6916009)(6666004)(8936002)(4326008)(1076003)(66556008)(36756003)(81156014)(6512007)(5660300002)(66946007)(81166006)(8676002)(6486002)(69590400007)(2906002)(2616005)(52116002)(6506007)(316002)(186003)(16526019)(54906003)(966005)(478600001)(86362001)(2004002);
 DIR:OUT; SFP:1102; 
Received-SPF: None (protection.outlook.com: suse.com does not designate
 permitted sender hosts)
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam: BCL:0;
X-Microsoft-Antispam-Message-Info: /eclxEy3nYnrugBboMza/7aF0qP6fM2n3KquhGrmNNEP0sUc55gc78mVBlNG5g4vhaN5Y00zgdDETFNvDm7DT9yYj3b9kntWF1UZdHgI+j+LseGU2a+NelNxnpSx25ikPLTyRKWtue3jNO0pU9aRf3hkqtt/AYqkoFGxzGYv1XjpMbUwA2RPXTXE6MdggIUdqmI+jxMCK6OMypsq50PzgSoyLCA/sLxelsjK8SCE53bJU9OEuIXE0FDuJf5O/b902ikTh25oF1yXF7c0S1NvfyPuf6WlQQTIgFtYS1J1r/kHtEQN/b01I0YJDRLGHaX1BQh/cHd4m1yAMcrmk0JXxCz3LY1p06c9hM5LhQHExHqzKzZDabcG9q6qQinbmnPPwowKWsbxMo+Q+OmbADhCdan6pG9Wrwc7buf04Wh4Uo6xjGNTdubhg7WwKUU4ZsSuctXRbzziauWl1CrVml62LFJep0R6Tnjl52yHLGF566v5UU7WYwamjiFov/b0OesBKRbjKNfSurL22Rh3errgxapBuY+um0t0Gs2YgCSQZKv6gvQsb4KY6VZHlCrp6U7b9vTTWASbaMnOebdnPK8+jY7WWR2ecEe8pMjPTLdhoas=
X-MS-Exchange-AntiSpam-MessageData: fRPMsG7YK0g0ABVxhkYG5BoTEsOTX5d71RUGsiOdYBrdTk0uqhywzKZEewsxU8dheO06wWYoCKDhDAXY1Z23bIe4oj8gl9FtPmf38wWLVsXkFsaEAcc4Ivsrs00n/zc7Tn6TtpNxAkY/gsOgqy2O4GxOGkru2sS7uZcsH8pIhXMG66vMOXiNyOuEUZlcywuSm8ui2iAnY+7VVs82qK9EIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 47f5a634-c933-4b27-0785-08d7d8597c83
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Apr 2020 05:31:55.5671 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 856b813c-16e5-49a5-85ec-6f081e13b527
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3asQTkoMDRyGhXGiqTT4gNQAo5XwjOXNxZPClNWl2YrAecFBcBN4I36Aq3RJsxDk
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BY5PR18MB3283
X-OriginatorOrg: suse.com
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 15.124.64.91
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
X-List-Received-Date: Sat, 04 Apr 2020 05:33:09 -0000

The command line has been processed by grub shell, then the result is expected
to be passed to kernel command line as verbatim according to the grub manual
[1][2].

This patch fixes excessive escape character (ie backslash) added to the output
of command line and the problem is making it impossible to use literal ', " and
\ as the value of parameter

In addition, specifying the value of parameter with double quotes to protect
space, like var="v1 v1", is corrected in this patch to result in identical
output. Previously it was outputting as "var=v1 v2", although the kernel seemed
to process it just fine, but semantically it could be interpreted as string
literal rather than the intended key and value pair. Given that kernel is not
the only consumer of the command line options, we'd better eliminate the
ambiguity as well.

The change is summarized in the table.

         | grub.cfg          | /proc/cmdline
-----------------------------------------------
         | var=\"v1 v2\"     | var=\"v1 v2\"
         | var=\'v1 v2\'     | var=\'v1 v2\'
         | var=v1\'v2        | var=v1\'v2
         | var=v1\"v2        | var=v1\"v2
 before  | var=v1\\v2        | var=v1\\v2
         | var="v1 v2"       | "var=v1 v2"
         | var="\\'v1 v2"    | "var=\\\'v1 v2"
         | var="\\\"v1 v2"   | "var=\\\"v1 v2"
-----------------------------------------------
         | var=\"v1 v2\"     | var="v1 v2"
         | var=\'v1 v2\'     | var='v1 v2'
         | var=v1\'v2        | var=v1'v2
         | var=v1\"v2        | var=v1"v2
 after   | var=v1\\v2        | var=v1\v2
         | var="v1 v2"       | var="v1 v2"
         | var="\\'v1 v2"    | var="\\'v1 v2"
         | var="\\\"v1 v2"   | var="\\\"v1 v2"

As long as the change could be disruptive to existing grub.cfg with above
syntax in use, we intentionally introduce it as an config option so that user
can choose to opt in. The GRUB_ENABLE_CMDLINE_VERBATIM=yes can be set in
/etc/default/grub for that matter.

[1] https://www.gnu.org/software/grub/manual/grub/html_node/linux.html#linux
[2]
https://www.gnu.org/software/grub/manual/grub/html_node/xen_005fhypervisor.html

Signed-off-by: Michael Chang <mchang@suse.com>
---
 grub-core/Makefile.core.def         |   5 ++
 grub-core/lib/cmdline.c             |  10 +++
 grub-core/lib/cmdline_verbatim.c    | 166 ++++++++++++++++++++++++++++++++++++
 grub-core/normal/main.c             |   2 +-
 include/grub/lib/cmdline_override.h |  34 ++++++++
 util/grub-mkconfig.in               |   3 +-
 util/grub.d/00_header.in            |  11 +++
 7 files changed, 229 insertions(+), 2 deletions(-)
 create mode 100644 grub-core/lib/cmdline_verbatim.c
 create mode 100644 include/grub/lib/cmdline_override.h

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 48b82e763..a30c3f6c6 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2513,6 +2513,11 @@ module = {
   common = lib/progress.c;
 };
 
+module = {
+  name = cmdline_verbatim;
+  common = lib/cmdline_verbatim.c;
+};
+
 module = {
   name = file;
   common = commands/file.c;
diff --git a/grub-core/lib/cmdline.c b/grub-core/lib/cmdline.c
index ed0b149dc..46728d784 100644
--- a/grub-core/lib/cmdline.c
+++ b/grub-core/lib/cmdline.c
@@ -18,8 +18,12 @@
  */
 
 #include <grub/lib/cmdline.h>
+#include <grub/lib/cmdline_override.h>
 #include <grub/misc.h>
 
+grub_create_loader_cmdline_t grub_create_loader_cmdline_override;
+grub_loader_cmdline_size_t grub_loader_cmdline_size_override;
+
 static unsigned int check_arg (char *c, int *has_space)
 {
   int space = 0;
@@ -50,6 +54,9 @@ unsigned int grub_loader_cmdline_size (int argc, char *argv[])
   int i;
   unsigned int size = 0;
 
+  if (grub_loader_cmdline_size_override)
+    return grub_loader_cmdline_size_override (argc, argv);
+
   for (i = 0; i < argc; i++)
     {
       size += check_arg (argv[i], 0);
@@ -70,6 +77,9 @@ grub_create_loader_cmdline (int argc, char *argv[], char *buf,
   unsigned int arg_size;
   char *c, *orig_buf = buf;
 
+  if (grub_create_loader_cmdline_override)
+    return grub_create_loader_cmdline_override (argc, argv, buf, size, type);
+
   for (i = 0; i < argc; i++)
     {
       c = argv[i];
diff --git a/grub-core/lib/cmdline_verbatim.c b/grub-core/lib/cmdline_verbatim.c
new file mode 100644
index 000000000..cb8de09aa
--- /dev/null
+++ b/grub-core/lib/cmdline_verbatim.c
@@ -0,0 +1,166 @@
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2006,2007,2010  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#include <grub/dl.h>
+#include <grub/command.h>
+#include <grub/misc.h>
+#include <grub/i18n.h>
+#include <grub/lib/cmdline_override.h>
+
+GRUB_MOD_LICENSE ("GPLv3+");
+
+static unsigned int check_arg (char *c, int *has_space)
+{
+  int space = 0;
+  unsigned int size = 0;
+
+  if (grub_strchr (c, ' '))
+    space = 1;
+
+  while (*c)
+    {
+      if (space && (*c == '\\' || *c == '"'))
+	size++;
+
+      size++;
+      c++;
+    }
+
+  if (space)
+    size += 2;
+
+  if (has_space)
+    *has_space = space;
+
+  return size;
+}
+
+static unsigned int
+grub_loader_cmdline_size_verbatim (int argc, char *argv[])
+{
+  int i;
+  unsigned int size = 0;
+
+  for (i = 0; i < argc; i++)
+    {
+      size += check_arg (argv[i], 0);
+      size++; /* Separator space or NULL.  */
+    }
+
+  if (size == 0)
+    size = 1;
+
+  return size;
+}
+
+static grub_err_t
+grub_create_loader_cmdline_verbatim (int argc, char *argv[], char *buf,
+			    grub_size_t size, enum grub_verify_string_type type)
+{
+  int i;
+  char *orig_buf = buf;
+
+  for (i = 0; i < argc; i++)
+    {
+      char *key, *val, *c;
+      int key_space, space;
+      unsigned int arg_size;
+
+      key = grub_strdup (argv[i]);
+      val = grub_strchr (key, '=');
+
+      if (val)
+	*val++ = '\0';
+
+      arg_size = check_arg(key, &key_space);
+
+      if (val)
+	{
+	  arg_size += check_arg(val, &space);
+	  arg_size++; /* Equal sign space.  */
+	}
+
+      arg_size++; /* Separator space or NULL.  */
+
+      if (size < arg_size)
+	break;
+
+      size -= arg_size;
+
+      if (key_space)
+	*buf++ = '"';
+
+      c = key;
+
+      while (*c)
+	{
+	  if (key_space && (*c == '\\' || *c == '"'))
+	    *buf++ = '\\';
+
+	  *buf++ = *c;
+	  c++;
+	}
+
+      if (key_space)
+	*buf++ = '"';
+
+      if (val)
+	{
+	  *buf++ = '=';
+	  c = val;
+
+	  if (space)
+	    *buf++ = '"';
+
+	  while (*c)
+	    {
+	      if (space && (*c == '\\' || *c == '"'))
+		  *buf++ = '\\';
+
+	      *buf++ = *c;
+	      c++;
+	    }
+
+	  if (space)
+	    *buf++ = '"';
+	}
+
+      *buf++ = ' ';
+      grub_free (key);
+    }
+
+  /* Replace last space with null.  */
+  if (i)
+    buf--;
+
+  *buf = 0;
+
+  return grub_verify_string (orig_buf, type);
+}
+
+GRUB_MOD_INIT(cmdline_verbatim)
+{
+  grub_create_loader_cmdline_override = grub_create_loader_cmdline_verbatim;
+  grub_loader_cmdline_size_override = grub_loader_cmdline_size_verbatim;
+}
+
+GRUB_MOD_FINI(cmdline_verbatim)
+{
+  grub_create_loader_cmdline_override = NULL;
+  grub_loader_cmdline_size_override = NULL;
+}
diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
index c4ebe9e22..b7fefcf78 100644
--- a/grub-core/normal/main.c
+++ b/grub-core/normal/main.c
@@ -506,7 +506,7 @@ static const char *features[] = {
   "feature_chainloader_bpb", "feature_ntldr", "feature_platform_search_hint",
   "feature_default_font_path", "feature_all_video_module",
   "feature_menuentry_id", "feature_menuentry_options", "feature_200_final",
-  "feature_nativedisk_cmd", "feature_timeout_style"
+  "feature_nativedisk_cmd", "feature_timeout_style", "feature_cmdline_override"
 };
 
 GRUB_MOD_INIT(normal)
diff --git a/include/grub/lib/cmdline_override.h b/include/grub/lib/cmdline_override.h
new file mode 100644
index 000000000..71ff45221
--- /dev/null
+++ b/include/grub/lib/cmdline_override.h
@@ -0,0 +1,34 @@
+/* cmdline_override.h - linux command line handling */
+/*
+ *  GRUB  --  GRand Unified Bootloader
+ *  Copyright (C) 2010  Free Software Foundation, Inc.
+ *
+ *  GRUB is free software: you can redistribute it and/or modify
+ *  it under the terms of the GNU General Public License as published by
+ *  the Free Software Foundation, either version 3 of the License, or
+ *  (at your option) any later version.
+ *
+ *  GRUB is distributed in the hope that it will be useful,
+ *  but WITHOUT ANY WARRANTY; without even the implied warranty of
+ *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+ *  GNU General Public License for more details.
+ *
+ *  You should have received a copy of the GNU General Public License
+ *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
+ */
+
+#ifndef GRUB_CMDLINE_OVERRIDE_HEADER
+#define GRUB_CMDLINE_OVERRIDE_HEADER	1
+
+#include <grub/types.h>
+#include <grub/verify.h>
+
+typedef unsigned int (*grub_loader_cmdline_size_t) (int argc, char *argv[]);
+extern grub_loader_cmdline_size_t EXPORT_VAR(grub_loader_cmdline_size_override);
+
+typedef grub_err_t (*grub_create_loader_cmdline_t) (int argc, char *argv[], char *buf,
+				       grub_size_t size, enum grub_verify_string_type type);
+
+extern grub_create_loader_cmdline_t EXPORT_VAR(grub_create_loader_cmdline_override);
+
+#endif /* ! GRUB_CMDLINE_OVERRIDE_HEADER */
diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index d3e879b8e..7aa8327d8 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -248,7 +248,8 @@ export GRUB_DEFAULT \
   GRUB_ENABLE_CRYPTODISK \
   GRUB_BADRAM \
   GRUB_OS_PROBER_SKIP_LIST \
-  GRUB_DISABLE_SUBMENU
+  GRUB_DISABLE_SUBMENU \
+  GRUB_ENABLE_CMDLINE_VERBATIM
 
 if test "x${grub_cfg}" != "x"; then
   rm -f "${grub_cfg}.new"
diff --git a/util/grub.d/00_header.in b/util/grub.d/00_header.in
index 93a90233e..abd56ccd2 100644
--- a/util/grub.d/00_header.in
+++ b/util/grub.d/00_header.in
@@ -354,3 +354,14 @@ fi
 if [ "x${GRUB_BADRAM}" != "x" ] ; then
   echo "badram ${GRUB_BADRAM}"
 fi
+
+if [ "x$GRUB_ENABLE_CMDLINE_VERBATIM" = "xyes" ]; then
+    cat << EOF
+if [ x\$feature_cmdline_override = xy ] ; then
+  insmod cmdline_verbatim
+else
+  echo "Your grub is too old to support verbatim command line."
+  echo "Please use version >= 2.06."
+fi
+EOF
+fi
-- 
2.16.4


