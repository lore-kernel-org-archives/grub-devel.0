Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WmHbd-00073n-W8
	for mharc-grub-devel@gnu.org; Mon, 19 May 2014 03:03:30 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45916)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WmHbV-00072b-KB
	for grub-devel@gnu.org; Mon, 19 May 2014 03:03:29 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WmHbL-00085X-R5
	for grub-devel@gnu.org; Mon, 19 May 2014 03:03:21 -0400
Received: from mail-oa0-f42.google.com ([209.85.219.42]:41255)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <development@efficientek.com>) id 1WmHbL-00081Z-Ms
	for grub-devel@gnu.org; Mon, 19 May 2014 03:03:11 -0400
Received: by mail-oa0-f42.google.com with SMTP id j17so5803380oag.29
	for <grub-devel@gnu.org>; Mon, 19 May 2014 00:03:11 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-type:content-transfer-encoding;
	bh=u8VGb9c88rJ28lPIZc8BphVOWq6fBD/R61j8hhIo+t0=;
	b=jzWTCpjqPl5IDv4LXVkEotRrQucM5ZkrOJc5080F2CGW246aZOI6bw3vNmFcjEBBhw
	X703YFtNot3MZNrm5wRQ757qpk5pP7UdHsbWnC2jwc5YxuOhRGBVl4IaMFFyj5bJSVwg
	OMfjpKmvvXgYNRw+zdhu94HXAT1eSLFfn7vrvQsvjEwkv8s4wMtdeftYgK73Uq2MLdfL
	CvSMKsdrojotDYznN6wFN9VlUlQo/yAw2DTaeveHQiLdEqKQrG3r76k2Ys1dAwQhop0Y
	fUiGFDOoDu90+lAli4r2/c5cb+QwCVDJYSqyNfa7cDLb9+JeNiuBgq3IkOPzccYatNPh
	Sk4w==
X-Gm-Message-State: ALoCoQlI6rBiXZGVzjBFq+zC3OWYyja7SeiH9FoDnMgTV55/GPemHp25GfSAjac2fW2YaqFQLmG/
X-Received: by 10.182.241.9 with SMTP id we9mr825063obc.81.1400482990885;
	Mon, 19 May 2014 00:03:10 -0700 (PDT)
Received: from crass-Ideapad-Z570 (cpe-70-117-77-21.austin.res.rr.com.
	[70.117.77.21])
	by mx.google.com with ESMTPSA id fj9sm34630013oeb.6.2014.05.19.00.03.09
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Mon, 19 May 2014 00:03:10 -0700 (PDT)
Date: Mon, 19 May 2014 02:03:07 -0500
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Subject: [PATCH 2/2] Add emdedded-config hidden option to grub-install.
Message-ID: <20140519020307.2763ac7d@crass-Ideapad-Z570>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.20; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.219.42
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 19 May 2014 07:03:29 -0000

One thing to note with this patch is that the supplied embedded config 
file is appended to the normally generated one.  I did this to allow 
the default root and prefix to be generated and subsequently overridden 
if desired.

---
 util/grub-install.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/util/grub-install.c b/util/grub-install.c
index d66030f..85dd3a1 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -74,6 +74,7 @@ static char *memdisk = NULL;
 static int have_load_cfg = 0;
 static FILE * load_cfg_f = NULL;
 static char *load_cfg;
+static char *embed_cfg = NULL;
 static int install_bootsector = 1;
 static char *label_font;
 static char *label_color;
@@ -100,6 +101,7 @@ enum
     OPTION_BOOTLOADER_ID, 
     OPTION_EFI_DIRECTORY,
     OPTION_MEMDISK,
+    OPTION_EMBED_CFG,
     OPTION_FONT,
     OPTION_DEBUG,
     OPTION_DEBUG_IMAGE,
@@ -188,6 +190,11 @@ argp_parser (int key, char *arg, struct argp_state *state)
       memdisk = xstrdup (arg);
       return 0;
 
+    case OPTION_EMBED_CFG:
+      free (embed_cfg);
+      embed_cfg = xstrdup (arg);
+      return 0;
+
     case OPTION_DISK_MODULE:
       free (disk_module);
       disk_module = xstrdup (arg);
@@ -264,6 +271,7 @@ static struct argp_option options[] = {
    /* TRANSLATORS: "TARGET" as in "target platform".  */
    0, N_("install GRUB for TARGET platform [default=%s]; available targets: %s"), 2},
   {"memdisk", OPTION_MEMDISK, N_("FILE"), OPTION_HIDDEN, 0, 2},
+  {"embedded-config", OPTION_EMBED_CFG, N_("FILE"), OPTION_HIDDEN, 0, 2},
   {"grub-setup", OPTION_SETUP, "FILE", OPTION_HIDDEN, 0, 2},
   {"grub-mkrelpath", OPTION_MKRELPATH, "FILE", OPTION_HIDDEN, 0, 2},
   {"grub-mkdevicemap", OPTION_MKDEVICEMAP, "FILE", OPTION_HIDDEN, 0, 2},
@@ -1586,7 +1594,17 @@ main (int argc, char *argv[])
     grub_util_error ("%s", _("You've found a bug"));
 
   if (load_cfg_f)
-    fclose (load_cfg_f);
+    {
+      if (embed_cfg)
+        {
+          size_t size = grub_util_get_image_size(embed_cfg);
+          char *embed_cfg_data = grub_util_read_image(embed_cfg);
+          grub_util_write_image(embed_cfg_data, size, load_cfg_f, load_cfg);
+          free(embed_cfg_data);
+        }
+      
+      fclose (load_cfg_f);
+    }
 
   char *imgfile = grub_util_path_concat (2, platdir,
 				       core_name);
-- 
1.8.3.2


