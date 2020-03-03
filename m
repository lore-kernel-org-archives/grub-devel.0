Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j99fI-0001fH-HG
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2020 10:41:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43882)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <julian.klode@canonical.com>) id 1j99Ex-0005K3-7K
 for grub-devel@gnu.org; Tue, 03 Mar 2020 10:13:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <julian.klode@canonical.com>) id 1j99Ew-0003OI-35
 for grub-devel@gnu.org; Tue, 03 Mar 2020 10:13:47 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:59350)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <julian.klode@canonical.com>)
 id 1j99Ev-0003O2-UQ
 for grub-devel@gnu.org; Tue, 03 Mar 2020 10:13:46 -0500
Received: from mail-wr1-f72.google.com ([209.85.221.72])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <julian.klode@canonical.com>) id 1j99Eu-0005p9-Hs
 for grub-devel@gnu.org; Tue, 03 Mar 2020 15:13:44 +0000
Received: by mail-wr1-f72.google.com with SMTP id t14so1342622wrs.12
 for <grub-devel@gnu.org>; Tue, 03 Mar 2020 07:13:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=GOF6pubem27Ep8JW1qHh1AdWEdrnFiFOKdF7abcf6P8=;
 b=D2bwNbERnOw+6HTd1SpFVThkvBcr/ggydLavbhN8Fi8AXYpIGv6ds20+xSRW1Anmc2
 BVA9Ybn/bSk2Zj9JFGcZz+eAz34pgy7NJAaT7dM8wKmqEeVsNo1hwjNX9J4sSN/WmsPa
 MMQgiVEncU41uenc97spTsz5cRrvXOa2U1Ipdi5Cff+pg1KfuylF2fKsskq+RjzKvjGj
 vedil5NYgDS+GAZsuDMsC5Pr49A23WXcNoPHw/d+J3AYvKzpiIcHTeb7JTml7nEGqu2U
 RS3V/NGBs/ovAbK3jPXUYZNs6LT/Q5v9QuVkeAVCO8fEcCeWTdfn4fGmToFEzciZlwoZ
 ucbg==
X-Gm-Message-State: ANhLgQ3NhFUschrHZKesyKBhm1/TVu3XkzF/fQ+6vKkUbD0uwwJEUQch
 pcHoCK91454jqXH11rfUTPpRKSMdAVRKF69lry0e5knn35JL81dPD7Ly6LzxoVIughTosfA8IC9
 S0F/ofRqy5nECSQIxVUG0zCEeVeoq
X-Received: by 2002:a7b:c1cf:: with SMTP id a15mr4989534wmj.152.1583248037875; 
 Tue, 03 Mar 2020 07:07:17 -0800 (PST)
X-Google-Smtp-Source: ADFU+vtGY2DxgrGtJ4GUQfgpEYjZcaEJlTM8p87FGoPzbqb7VUgmEOBSspfASWZKyhykdFBoy6lr2w==
X-Received: by 2002:a7b:c1cf:: with SMTP id a15mr4989515wmj.152.1583248037602; 
 Tue, 03 Mar 2020 07:07:17 -0800 (PST)
Received: from jak-t480s (b2b-5-147-251-51.unitymedia.biz. [5.147.251.51])
 by smtp.gmail.com with ESMTPSA id k65sm4728308wmf.1.2020.03.03.07.07.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 03 Mar 2020 07:07:15 -0800 (PST)
From: Julian Andres Klode <julian.klode@canonical.com>
To: grub-devel@gnu.org
Cc: Julian Andres Klode <julian.klode@canonical.com>
Subject: [PATCH v2] smbios: Add a --linux argument to apply linux
 modalias-like filtering
Date: Tue,  3 Mar 2020 16:06:34 +0100
Message-Id: <20200303150633.942527-1-julian.klode@canonical.com>
X-Mailer: git-send-email 2.25.0
In-Reply-To: <20200303145406.852454-1-julian.klode@canonical.com>
References: <20200303145406.852454-1-julian.klode@canonical.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
X-Mailman-Approved-At: Tue, 03 Mar 2020 10:40:58 -0500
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
X-List-Received-Date: Tue, 03 Mar 2020 15:13:48 -0000

Linux creates modalias strings by filtering out non-ASCII, space,
and colon characters. Provide an option that does the same filtering
so people can create a modalias string in grub, and then match their
modalias patterns against it.

Signed-off-by: Julian Andres Klode <julian.klode@canonical.com>
---
 grub-core/commands/smbios.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

v2: Coding style, sorry about first one - got too excited about getting
this working, I guess.

diff --git a/grub-core/commands/smbios.c b/grub-core/commands/smbios.c
index 7a6a391fc..1a9086ddd 100644
--- a/grub-core/commands/smbios.c
+++ b/grub-core/commands/smbios.c
@@ -64,6 +64,21 @@ grub_smbios_get_eps3 (void)
   return eps;
 }
 
+static char *
+linux_string (const char *value)
+{
+  char *out = grub_malloc( grub_strlen (value) + 1);
+  const char *src = value;
+  char *dst = out;
+
+  for (; *src; src++)
+    if (*src > ' ' && *src < 127 && *src != ':')
+      *dst++ = *src;
+
+  *dst = 0;
+  return out;
+}
+
 /*
  * These functions convert values from the various SMBIOS structure field types
  * into a string formatted to be returned to the user.  They expect that the
@@ -176,6 +191,7 @@ static const struct {
 /* List command options, with structure field getters ordered as above. */
 #define FIRST_GETTER_OPT (3)
 #define SETTER_OPT (FIRST_GETTER_OPT + ARRAY_SIZE(field_extractors))
+#define LINUX_OPT (FIRST_GETTER_OPT + ARRAY_SIZE(field_extractors) + 1)
 
 static const struct grub_arg_option options[] = {
   {"type",       't', 0, N_("Match structures with the given type."),
@@ -198,6 +214,8 @@ static const struct grub_arg_option options[] = {
                          N_("offset"), ARG_TYPE_INT},
   {"set",       '\0', 0, N_("Store the value in the given variable name."),
                          N_("variable"), ARG_TYPE_STRING},
+  {"linux",     '\0', 0, N_("Filter the result like linux does."),
+                         N_("variable"), ARG_TYPE_NONE},
   {0, 0, 0, 0, 0, 0}
 };
 
@@ -261,6 +279,7 @@ grub_cmd_smbios (grub_extcmd_context_t ctxt,
 
   const grub_uint8_t *structure;
   const char *value;
+  char *modified_value = NULL;
   grub_int32_t option;
   grub_int8_t field_type = -1;
   grub_uint8_t i;
@@ -334,12 +353,17 @@ grub_cmd_smbios (grub_extcmd_context_t ctxt,
     return grub_error (GRUB_ERR_IO,
                        N_("failed to retrieve the structure field"));
 
+  if (state[LINUX_OPT].set)
+    value = modified_value = linux_string (value);
+
   /* Store or print the formatted value. */
   if (state[SETTER_OPT].set)
     grub_env_set (state[SETTER_OPT].arg, value);
   else
     grub_printf ("%s\n", value);
 
+  grub_free(modified_value);
+
   return GRUB_ERR_NONE;
 }
 
-- 
2.25.0


