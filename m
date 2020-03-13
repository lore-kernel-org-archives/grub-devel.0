Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jCplk-0001bS-NC
	for mharc-grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40893)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1jCpli-0001bI-1b
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1jCplg-0007S0-VL
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:49 -0400
Received: from us-smtp-2.mimecast.com ([207.211.31.81]:39642
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1jCplg-0007QY-RL
 for grub-devel@gnu.org; Fri, 13 Mar 2020 15:14:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1584126888;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=QLYgfANWyWRlSuYktY1dAu0eQvEmDRZL6N6cCXewxdM=;
 b=NYzmh2dyVZLMLTGwU3QcMfiUzX5HrHJShPHT9qQZwYA0TaaXCXXPn6awc6exJWviuhPOQM
 sybj5vOP8qcigD3KZmjhsMBsIkDPl6Z6UDKyqzwAvqfAqhJinGpoGYLPptIkKvPIMria4x
 21N7YzRUUBUxB/V26RD3rjuLxItDz0U=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-415-ImmNaMWYNQO5lXb3aCeayg-1; Fri, 13 Mar 2020 15:14:47 -0400
X-MC-Unique: ImmNaMWYNQO5lXb3aCeayg-1
Received: by mail-wr1-f72.google.com with SMTP id t4so1816599wrv.9
 for <grub-devel@gnu.org>; Fri, 13 Mar 2020 12:14:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=l9M/VKva2L/qgCbL/GFc2nb0DUcfh/6XYNnCfHnhwIo=;
 b=XQ0Mh3wUNbKh5Lm13XiHryhiZYxJXSQZULWcjDYXTnEQ6fSTaM1JpquGKeoVYuwcce
 wG4RU6zxZ2FsZwA2dL+hYt/7psqyO0y6QxydSWY1ssD6NPODoDkq0zgR+YooilG0szIk
 g6HE68JKOPNRmYT5OPjzEcBSzSSJq3x07ZGRAVsacnPUVTBtxuxpLbu8mOOgu9tDDEx8
 1Prp0tIRYkfh/jUnsaX/VBToksiDCK/8mL7simDqVRrdXf35b/aKDkkpCbi4IXi+2tri
 DQqQ7r/m6QU7P/CF8lhhDls2UVH2F3zhrfFgOC5ELlj3Utw9mvb/zsjSXav6wDHMscrE
 u5BQ==
X-Gm-Message-State: ANhLgQ3S8VCz0WGGPtynapl8mnFYaj2Cbil4z6KzXmuzzHkfckXWIbsj
 g7R8ten9Nx5RDg8y9fuerqW9wMi3eUJpuqsc7qhDfhZxZg3BhtO/wrSNhdMta4bfUvvrtRssAuB
 07wtuUhMFZpA=
X-Received: by 2002:adf:8b54:: with SMTP id v20mr18449821wra.13.1584126885594; 
 Fri, 13 Mar 2020 12:14:45 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vtq/TzvzDAMYyIFDXw78s8W0CPNkublvJ98UROHhcwhYAfLLBnDIH4tCHxFKt4l8tA9L9bdPQ==
X-Received: by 2002:adf:8b54:: with SMTP id v20mr18449805wra.13.1584126885411; 
 Fri, 13 Mar 2020 12:14:45 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 f15sm5765682wrt.9.2020.03.13.12.14.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 13 Mar 2020 12:14:44 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Hans de Goede <hdegoede@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>
Subject: [PATCH 06/10] kern/term: Make grub_getkeystatus helper funtion
 available everywhere
Date: Fri, 13 Mar 2020 20:14:41 +0100
Message-Id: <20200313191441.827475-1-javierm@redhat.com>
X-Mailer: git-send-email 2.24.1
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 207.211.31.81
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
X-List-Received-Date: Fri, 13 Mar 2020 19:14:51 -0000

From: Hans de Goede <hdegoede@redhat.com>

Move the grub_getkeystatus helper function from
grub-core/commands/keystatus.c to grub-core/kern/term.c
and export it so that it can be used outside of the
keystatus command code too.

Signed-off-by: Hans de Goede <hdegoede@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

---

 grub-core/commands/keystatus.c | 18 ------------------
 grub-core/kern/term.c          | 18 ++++++++++++++++++
 include/grub/term.h            |  1 +
 3 files changed, 19 insertions(+), 18 deletions(-)

diff --git a/grub-core/commands/keystatus.c b/grub-core/commands/keystatus.=
c
index 460cf4e7e50..ff3f5878163 100644
--- a/grub-core/commands/keystatus.c
+++ b/grub-core/commands/keystatus.c
@@ -35,24 +35,6 @@ static const struct grub_arg_option options[] =3D
     {0, 0, 0, 0, 0, 0}
   };
=20
-static int
-grub_getkeystatus (void)
-{
-  int status =3D 0;
-  grub_term_input_t term;
-
-  if (grub_term_poll_usb)
-    grub_term_poll_usb (0);
-
-  FOR_ACTIVE_TERM_INPUTS(term)
-  {
-    if (term->getkeystatus)
-      status |=3D term->getkeystatus (term);
-  }
-
-  return status;
-}
-
 static grub_err_t
 grub_cmd_keystatus (grub_extcmd_context_t ctxt,
 =09=09    int argc __attribute__ ((unused)),
diff --git a/grub-core/kern/term.c b/grub-core/kern/term.c
index 07720ee6746..93bd3378d18 100644
--- a/grub-core/kern/term.c
+++ b/grub-core/kern/term.c
@@ -120,6 +120,24 @@ grub_getkey (void)
     }
 }
=20
+int
+grub_getkeystatus (void)
+{
+  int status =3D 0;
+  grub_term_input_t term;
+
+  if (grub_term_poll_usb)
+    grub_term_poll_usb (0);
+
+  FOR_ACTIVE_TERM_INPUTS(term)
+  {
+    if (term->getkeystatus)
+      status |=3D term->getkeystatus (term);
+  }
+
+  return status;
+}
+
 void
 grub_refresh (void)
 {
diff --git a/include/grub/term.h b/include/grub/term.h
index 486b30e7125..9da03dc751e 100644
--- a/include/grub/term.h
+++ b/include/grub/term.h
@@ -329,6 +329,7 @@ grub_term_unregister_output (grub_term_output_t term)
 void grub_putcode (grub_uint32_t code, struct grub_term_output *term);
 int EXPORT_FUNC(grub_getkey) (void);
 int EXPORT_FUNC(grub_getkey_noblock) (void);
+int EXPORT_FUNC(grub_getkeystatus) (void);
 void grub_cls (void);
 void EXPORT_FUNC(grub_refresh) (void);
 void grub_puts_terminal (const char *str, struct grub_term_output *term);
--=20
2.24.1


