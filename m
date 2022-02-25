Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nNb6d-0007G9-BF
	for mharc-grub-devel@gnu.org; Fri, 25 Feb 2022 08:58:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44950)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNb6U-0007Dq-Et
 for grub-devel@gnu.org; Fri, 25 Feb 2022 08:57:50 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124]:46796)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1nNb67-0005A5-6e
 for grub-devel@gnu.org; Fri, 25 Feb 2022 08:57:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1645797446;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=PGgSw0OLVda9zpbd/iP0190tao/LYvF4/IMo3VUzQvM=;
 b=PFks65ZET5zZRKXBYWClO8mvKBzlLWenOHCQm8sgyY7PHMvdnjRSKuWxKkGf+CguggQy56
 2h4l766GbV5Gjrf6skQNisWZkNbt7+9dOkXZVYVuQOz0Y/N4IIOramfSM+yWHJ9x48WLPw
 xdVMsJImmMY3rpO7AROa3Sw/SKNrOuM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 us-mta-417-cU-HTf69OfO-0WUsklm1DQ-1; Fri, 25 Feb 2022 08:57:25 -0500
X-MC-Unique: cU-HTf69OfO-0WUsklm1DQ-1
Received: by mail-wr1-f71.google.com with SMTP id
 m3-20020adfa3c3000000b001ea95eb48abso939528wrb.3
 for <grub-devel@gnu.org>; Fri, 25 Feb 2022 05:57:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=PGgSw0OLVda9zpbd/iP0190tao/LYvF4/IMo3VUzQvM=;
 b=wgW+va/nVb6pKsIVFdGGgZ7sVVanW52Adl2tPMIAFfvFi+STXe5OQs9/CwwovDcTUp
 HouWIr4YjichmePMotx/CcTVSuxv8noe2iKqHmYQCesGQtitoG2jxuW+uGGd4u5PM/lL
 l4fentKH0RGw9nj+gHUUl5C0YS7DlDCCPuRopnOQEKkPt4XDG0SxIICNqp2pssHgFEGN
 QkVxlLA4mpDPLiEvHqF8fp9w/MOANiYpsPP4WOAyXZhurNNGr2oyooCcx5lD9778+hPT
 NsxLM0r+KPrlh4otm+nbK6wYPp/3h9i+5fDZMj5Z80R6UwG8vu4TFSTxEBAlq/mrScrl
 mRSA==
X-Gm-Message-State: AOAM530JfDlT8Rt2og1iQd/pVryuBDwriCRTBbWVV7a+Sjh9MlP/XH82
 6FIrCpRBTSLbOUxesOZFjcbRvPOsgz94GLyVhCwn1I6RW08UDK6k2V+pt5llptkmy2q167Qjclk
 fI6jblNzlXLGaFieIv74uwpbhx/DPJOEQcvreo5UU3jHGA8W7hnJQtDVVOXeaZB4=
X-Received: by 2002:a5d:4946:0:b0:1ef:606f:aa68 with SMTP id
 r6-20020a5d4946000000b001ef606faa68mr2732539wrs.319.1645797443654; 
 Fri, 25 Feb 2022 05:57:23 -0800 (PST)
X-Google-Smtp-Source: ABdhPJz8UgP9Sx85iDyMmrNOUUT5OiOFcOhAc8RgMGjkF8vAF9rYb8iNzMA9FduZFQQxMBfkl9Jcag==
X-Received: by 2002:a5d:4946:0:b0:1ef:606f:aa68 with SMTP id
 r6-20020a5d4946000000b001ef606faa68mr2732516wrs.319.1645797443313; 
 Fri, 25 Feb 2022 05:57:23 -0800 (PST)
Received: from t590.redhat.com (lfbn-gre-1-180-51.w90-112.abo.wanadoo.fr.
 [90.112.144.51]) by smtp.gmail.com with ESMTPSA id
 p30-20020a1c545e000000b003811f9102c0sm3911049wmi.32.2022.02.25.05.57.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Feb 2022 05:57:22 -0800 (PST)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
Subject: [PATCH v4 3/3] search: new --efidisk-only option on EFI systems
Date: Fri, 25 Feb 2022 14:57:17 +0100
Message-Id: <20220225135717.66410-4-rmetrich@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20220225135717.66410-1-rmetrich@redhat.com>
References: <20220225135717.66410-1-rmetrich@redhat.com>
MIME-Version: 1.0
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=rmetrich@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -28
X-Spam_score: -2.9
X-Spam_bar: --
X-Spam_report: (-2.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.082,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 25 Feb 2022 13:57:51 -0000

When using 'search' on EFI systems, we sometimes want to exclude devices
that are not EFI disks (e.g. md, lvm).
This is typically used when wanting to chainload when having a software
raid (md) for EFI partition:
with no option, 'search --file /EFI/redhat/shimx64.efi' sets root envvar
to 'md/boot_efi' which cannot be used for chainloading since there is no
effective EFI device behind.

Signed-off-by: Renaud Métrich <rmetrich@redhat.com>
---
 docs/grub.texi                   |  5 ++++-
 grub-core/commands/search.c      | 19 +++++++++++++++++++
 grub-core/commands/search_wrap.c |  5 +++++
 include/grub/search.h            |  3 ++-
 4 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index a72d73ce3..acdb479e0 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -5003,7 +5003,7 @@ unbootable. @xref{Using digital signatures}, for more information.
 
 @deffn Command search @
  [@option{--file}|@option{--label}|@option{--fs-uuid}] @
- [@option{--set} [var]] [@option{--no-floppy}] name
+ [@option{--set} [var]] [@option{--no-floppy}|@option{--efidisk-only}] name
 Search devices by file (@option{-f}, @option{--file}), filesystem label
 (@option{-l}, @option{--label}), or filesystem UUID (@option{-u},
 @option{--fs-uuid}).
@@ -5015,6 +5015,9 @@ set as the value of environment variable @var{var}. The default variable is
 The (@option{-n}, @option{--no-floppy}) option prevents searching floppy
 devices, which can be slow.
 
+The (@option{--efidisk-only}) option prevents searching any other devices then
+EFI disks. This is typically used when chainloading to local EFI partition.
+
 The @samp{search.file}, @samp{search.fs_label}, and @samp{search.fs_uuid}
 commands are aliases for @samp{search --file}, @samp{search --label}, and
 @samp{search --fs-uuid} respectively.
diff --git a/grub-core/commands/search.c b/grub-core/commands/search.c
index 197eccdf8..57d26ced8 100644
--- a/grub-core/commands/search.c
+++ b/grub-core/commands/search.c
@@ -66,6 +66,25 @@ iterate_device (const char *name, void *data)
       name[0] == 'f' && name[1] == 'd' && name[2] >= '0' && name[2] <= '9')
     return 0;
 
+  /* Limit to EFI disks when requested.  */
+  if (ctx->flags & SEARCH_FLAGS_EFIDISK_ONLY)
+    {
+      grub_device_t dev;
+      dev = grub_device_open (name);
+      if (! dev)
+	{
+	  grub_errno = GRUB_ERR_NONE;
+	  return 0;
+	}
+      if (! dev->disk || dev->disk->dev->id != GRUB_DISK_DEVICE_EFIDISK_ID)
+	{
+	  grub_device_close (dev);
+	  grub_errno = GRUB_ERR_NONE;
+	  return 0;
+	}
+      grub_device_close (dev);
+    }
+
 #ifdef DO_SEARCH_FS_UUID
 #define compare_fn grub_strcasecmp
 #else
diff --git a/grub-core/commands/search_wrap.c b/grub-core/commands/search_wrap.c
index 1085218c5..464e6ebb1 100644
--- a/grub-core/commands/search_wrap.c
+++ b/grub-core/commands/search_wrap.c
@@ -40,6 +40,7 @@ static const struct grub_arg_option options[] =
      N_("Set a variable to the first device found."), N_("VARNAME"),
      ARG_TYPE_STRING},
     {"no-floppy",	'n', 0, N_("Do not probe any floppy drive."), 0, 0},
+    {"efidisk-only",	0, 0, N_("Only probe EFI disks."), 0, 0},
     {"hint",	        'h', GRUB_ARG_OPTION_REPEATABLE,
      N_("First try the device HINT. If HINT ends in comma, "
 	"also try subpartitions"), N_("HINT"), ARG_TYPE_STRING},
@@ -73,6 +74,7 @@ enum options
     SEARCH_FS_UUID,
     SEARCH_SET,
     SEARCH_NO_FLOPPY,
+    SEARCH_EFIDISK_ONLY,
     SEARCH_HINT,
     SEARCH_HINT_IEEE1275,
     SEARCH_HINT_BIOS,
@@ -184,6 +186,9 @@ grub_cmd_search (grub_extcmd_context_t ctxt, int argc, char **args)
   if (state[SEARCH_NO_FLOPPY].set)
     flags |= SEARCH_FLAGS_NO_FLOPPY;
 
+  if (state[SEARCH_EFIDISK_ONLY].set)
+    flags |= SEARCH_FLAGS_EFIDISK_ONLY;
+
   if (state[SEARCH_LABEL].set)
     grub_search_label (id, var, flags, hints, nhints);
   else if (state[SEARCH_FS_UUID].set)
diff --git a/include/grub/search.h b/include/grub/search.h
index bbfa6a787..4190aeb2c 100644
--- a/include/grub/search.h
+++ b/include/grub/search.h
@@ -21,7 +21,8 @@
 
 enum search_flags
   {
-    SEARCH_FLAGS_NO_FLOPPY	= 1
+    SEARCH_FLAGS_NO_FLOPPY	= 1,
+    SEARCH_FLAGS_EFIDISK_ONLY	= 2
   };
 
 void grub_search_fs_file (const char *key, const char *var,
-- 
2.34.1


