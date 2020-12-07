Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kmFm8-0003xP-Fw
	for mharc-grub-devel@gnu.org; Mon, 07 Dec 2020 07:37:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54874)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1kmFm6-0003vj-Vl
 for grub-devel@gnu.org; Mon, 07 Dec 2020 07:37:55 -0500
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331]:54897)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@surgut.co.uk>)
 id 1kmFlv-000765-79
 for grub-devel@gnu.org; Mon, 07 Dec 2020 07:37:50 -0500
Received: by mail-wm1-x331.google.com with SMTP id d3so11309835wmb.4
 for <grub-devel@gnu.org>; Mon, 07 Dec 2020 04:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=surgut.co.uk; s=google;
 h=sender:from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=7jEu36rkktcUKXjoNfHyhfOGcU5o4wLjkolKwjqSlsQ=;
 b=L236OuwQT5Gy1evVS4GxPUk/j1zxzAAK+T0GVnnH1ETWAtGLL/Ujs1GEoOnuobsdVW
 zGEBgXYUeMEk1P6i0y8Qu/DVBrvjXu7WpDtZThuImsZqTvwxblupDXGzBEPavChWyaw0
 TNQ6EKHhEwncEFI4SCAP13tNBNUgjxNLj3WaU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:sender:from:to:cc:subject:date:message-id
 :in-reply-to:references:mime-version:content-transfer-encoding;
 bh=7jEu36rkktcUKXjoNfHyhfOGcU5o4wLjkolKwjqSlsQ=;
 b=YpQlzr4gO+/V6bfLeWmbcrsdkdkdDorSMWBZDdjdg9B6kuMZjCMpuurhG+SvteGrQd
 Yv7id5aTk1N35ZtoMf5CP0L6796ZjBbQ8pApU4gchrAffns7HNC7BD5Fe5klrxgAGF8H
 5h1KjGybtDTuHzFB6ZeHpXbxBSqwogU+5x0z2fQKv3A/7n4ycD+4zPOrIAINcDiSeV6c
 AF0l5v842oUyYSxm0yAdnm61b+IucZJk738zji2+e9uLTUeo1vj852ncpbQpHcu/mWY7
 VUTaVookchoNQJIL5P/BTe1EkccwxBXWb5bT/TGIb6soI8SZ0tKsZ8D33oq4ysDWlVIl
 utIg==
X-Gm-Message-State: AOAM533Ong8pumLUFcbYuC+e0oimnEIoSEvnyCG1Ra/O/ZeBTzw80y0U
 rNbZr9i0LB16TSxvWoDU6BYSY7iUN5Xpd3ek
X-Google-Smtp-Source: ABdhPJwLP5DvVl0Rpenh45ey5Z2lelflTN2HxkFtAf1RwkjbsRUzYQ5teuEOQKkj+X+8rBCrP6xrmQ==
X-Received: by 2002:a1c:5f8a:: with SMTP id
 t132mr18127908wmb.121.1607344651574; 
 Mon, 07 Dec 2020 04:37:31 -0800 (PST)
Received: from localhost ([2a01:4b00:85fd:d700:5a4:558f:33ac:70eb])
 by smtp.gmail.com with ESMTPSA id h98sm16066500wrh.69.2020.12.07.04.37.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2020 04:37:30 -0800 (PST)
Sender: Dimitri John Ledkov <dimitri.ledkov@surgut.co.uk>
From: Dimitri John Ledkov <xnox@ubuntu.com>
To: grub-devel@gnu.org
Cc: Dimitri John Ledkov <xnox@ubuntu.com>
Subject: [PATCHv2] grub-install: Add backup and restore
Date: Mon,  7 Dec 2020 12:37:28 +0000
Message-Id: <20201207123728.100393-1-xnox@ubuntu.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <20200825233820.315098-1-xnox@ubuntu.com>
References: <20200825233820.315098-1-xnox@ubuntu.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=dimitri.ledkov@surgut.co.uk; helo=mail-wm1-x331.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, HEADER_FROM_DIFFERENT_DOMAINS=0.25,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 07 Dec 2020 12:37:55 -0000

Refactor clean_grub_dir to create a backup of all the files, instead
of just irrevocably removing them as the first action. If available,
register on_exit handle to restore the backup if any errors occur, or
remove the backup if everything was successful. If on_exit is not
available, the backup remains on disk for manual recovery.

This allows safer upgrades of MBR & modules, such that
modules/images/fonts/translations are consistent with MBR in case of
errors. For example accidental grub-install /dev/non-existent-disk
currently clobbers and upgrades modules in /boot/grub, despite not
actually updating any MBR. This increases peak disk-usage slightly, by
requiring temporarily twice the disk space to complete grub-install.

Also add modinfo.sh to the cleanup/backup/restore codepath, to ensure
it is also cleaned / backed up / restored.

Signed-off-by: Dimitri John Ledkov <xnox@ubuntu.com>
---

 Changes since v1: as reported on linux-ext4 mailing list and debugged
 by Colin Watson, the grub_util_path_concat_ext call was incorrect in
 the restore backup case as there was no extention needed. Instead the
 call is corrected to just grub_util_path_concat.

 This patch is now shipped in Ubuntu & Debian in multiple series. It
 would be nice to have this merged upstream, as it greatly improves
 grub upgrades and prevents missmatches of MBR & modules.

 configure.ac               |   2 +-
 util/grub-install-common.c | 105 +++++++++++++++++++++++++++++++------
 2 files changed, 91 insertions(+), 16 deletions(-)

diff --git a/configure.ac b/configure.ac
index 7c10a4db7..71cd414c3 100644
--- a/configure.ac
+++ b/configure.ac
@@ -419,7 +419,7 @@ else
 fi
 
 # Check for functions and headers.
-AC_CHECK_FUNCS(posix_memalign memalign getextmntent)
+AC_CHECK_FUNCS(posix_memalign memalign getextmntent on_exit)
 AC_CHECK_HEADERS(sys/param.h sys/mount.h sys/mnttab.h limits.h)
 
 # glibc 2.25 still includes sys/sysmacros.h in sys/types.h but emits deprecation
diff --git a/util/grub-install-common.c b/util/grub-install-common.c
index 277eaf4e2..74584b92b 100644
--- a/util/grub-install-common.c
+++ b/util/grub-install-common.c
@@ -185,38 +185,113 @@ grub_install_mkdir_p (const char *dst)
   free (t);
 }
 
+static int
+strcmp_ext (const char *a, const char *b, const char *ext)
+{
+  char *bsuffix = grub_util_path_concat_ext (1, b, ext);
+  int r = strcmp (a, bsuffix);
+  free (bsuffix);
+  return r;
+}
+
+enum clean_grub_dir_mode
+{
+  CLEAN = 0,
+  CLEAN_BACKUP = 1,
+  CREATE_BACKUP = 2,
+  RESTORE_BACKUP = 3,
+};
+
 static void
-clean_grub_dir (const char *di)
+clean_grub_dir_real (const char *di, enum clean_grub_dir_mode mode)
 {
   grub_util_fd_dir_t d;
   grub_util_fd_dirent_t de;
+  char suffix[2] = "";
+
+  if ((mode == CLEAN_BACKUP) || (mode == RESTORE_BACKUP))
+    {
+      strcpy (suffix, "-");
+    }
 
   d = grub_util_fd_opendir (di);
   if (!d)
-    grub_util_error (_("cannot open directory `%s': %s"),
-		     di, grub_util_fd_strerror ());
+    {
+      if (mode == CLEAN_BACKUP)
+	return;
+      grub_util_error (_("cannot open directory `%s': %s"),
+		       di, grub_util_fd_strerror ());
+    }
 
   while ((de = grub_util_fd_readdir (d)))
     {
       const char *ext = strrchr (de->d_name, '.');
-      if ((ext && (strcmp (ext, ".mod") == 0
-		   || strcmp (ext, ".lst") == 0
-		   || strcmp (ext, ".img") == 0
-		   || strcmp (ext, ".mo") == 0)
-	   && strcmp (de->d_name, "menu.lst") != 0)
-	  || strcmp (de->d_name, "efiemu32.o") == 0
-	  || strcmp (de->d_name, "efiemu64.o") == 0)
+      if ((ext && (strcmp_ext (ext, ".mod", suffix) == 0
+		   || strcmp_ext (ext, ".lst", suffix) == 0
+		   || strcmp_ext (ext, ".img", suffix) == 0
+		   || strcmp_ext (ext, ".mo", suffix) == 0)
+	   && strcmp_ext (de->d_name, "menu.lst", suffix) != 0)
+	  || strcmp_ext (de->d_name, "modinfo.sh", suffix) == 0
+	  || strcmp_ext (de->d_name, "efiemu32.o", suffix) == 0
+	  || strcmp_ext (de->d_name, "efiemu64.o", suffix) == 0)
 	{
-	  char *x = grub_util_path_concat (2, di, de->d_name);
-	  if (grub_util_unlink (x) < 0)
-	    grub_util_error (_("cannot delete `%s': %s"), x,
-			     grub_util_fd_strerror ());
-	  free (x);
+	  char *srcf = grub_util_path_concat (2, di, de->d_name);
+
+	  if (mode == CREATE_BACKUP)
+	    {
+	      char *dstf = grub_util_path_concat_ext (2, di, de->d_name, "-");
+	      if (grub_util_rename (srcf, dstf) < 0)
+		grub_util_error (_("cannot backup `%s': %s"), srcf,
+				 grub_util_fd_strerror ());
+	      free (dstf);
+	    }
+	  else if (mode == RESTORE_BACKUP)
+	    {
+	      char *dstf = grub_util_path_concat (2, di, de->d_name);
+	      dstf[strlen (dstf) - 1] = 0;
+	      if (grub_util_rename (srcf, dstf) < 0)
+		grub_util_error (_("cannot restore `%s': %s"), dstf,
+				 grub_util_fd_strerror ());
+	      free (dstf);
+	    }
+	  else
+	    {
+	      if (grub_util_unlink (srcf) < 0)
+		grub_util_error (_("cannot delete `%s': %s"), srcf,
+				 grub_util_fd_strerror ());
+	    }
+	  free (srcf);
 	}
     }
   grub_util_fd_closedir (d);
 }
 
+static void
+restore_backup_on_exit (int status, void *arg)
+{
+  if (status == 0)
+    {
+      clean_grub_dir_real ((char *) arg, CLEAN_BACKUP);
+    }
+  else
+    {
+      clean_grub_dir_real ((char *) arg, CLEAN);
+      clean_grub_dir_real ((char *) arg, RESTORE_BACKUP);
+    }
+  free (arg);
+  arg = NULL;
+}
+
+static void
+clean_grub_dir (const char *di)
+{
+  clean_grub_dir_real (di, CLEAN_BACKUP);
+  clean_grub_dir_real (di, CREATE_BACKUP);
+#if defined(HAVE_ON_EXIT)
+  on_exit (restore_backup_on_exit, strdup (di));
+#endif
+}
+
 struct install_list
 {
   int is_default;
-- 
2.27.0


