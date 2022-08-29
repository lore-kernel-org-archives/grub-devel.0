Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oSfsX-0007QL-Vq
	for mharc-grub-devel@gnu.org; Mon, 29 Aug 2022 10:36:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:37268)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iluceno@suse.de>) id 1oSfsU-0007LX-0e
 for grub-devel@gnu.org; Mon, 29 Aug 2022 10:36:38 -0400
Received: from smtp-out1.suse.de ([195.135.220.28]:41958)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iluceno@suse.de>) id 1oSfsR-0002CS-QQ
 for grub-devel@gnu.org; Mon, 29 Aug 2022 10:36:37 -0400
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 62ED1336A0;
 Mon, 29 Aug 2022 14:36:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1661783793; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OMQwG5/DRu6+yJqUpKw/XPGe6tjgNJJOHRHPSSfAR+I=;
 b=w3mH/awuneH315q4bu3Kwe3BGeg1S3LIeysEY1WIsDNWs1K9WV6QKwIpNw38nl/0W0HNZH
 uqqLCQ+gLF7aAr9FJlx/zK51F5N7amxx7Ox6redraJAbnuXpWYWqpkQzNs+mR7lf7AHDeI
 awWRwYin9NOrUO5KZTU1f4bHOZ9QwdE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1661783793;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OMQwG5/DRu6+yJqUpKw/XPGe6tjgNJJOHRHPSSfAR+I=;
 b=jsKHSQpOZubwpUA6Y4DaW/bri6V3ztnCC2AWnLg4sMfwzgyyyjqApXepbVWzbzJIeDP5WL
 0B1OmCyc8gmDz2CA==
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id 48398133A6;
 Mon, 29 Aug 2022 14:36:33 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id DTlfD/HODGPvbwAAMHmgww
 (envelope-from <iluceno@suse.de>); Mon, 29 Aug 2022 14:36:33 +0000
From: Ismael Luceno <iluceno@suse.de>
To: grub-devel@gnu.org
Cc: Ismael Luceno <iluceno@suse.de>
Subject: [PATCH v2 1/2] grub-install: Add missing points of no return for
 IEEE1275 on i386/powerpc
Date: Mon, 29 Aug 2022 16:36:24 +0200
Message-Id: <20220829143625.23769-2-iluceno@suse.de>
X-Mailer: git-send-email 2.37.1
In-Reply-To: <20220829143625.23769-1-iluceno@suse.de>
References: <20220829143625.23769-1-iluceno@suse.de>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=195.135.220.28; envelope-from=iluceno@suse.de;
 helo=smtp-out1.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Mon, 29 Aug 2022 14:36:38 -0000

Signed-off-by: Ismael Luceno <iluceno@suse.de>
---
 util/grub-install.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/util/grub-install.c b/util/grub-install.c
index 7b04bd3c534b..527b85e27aa7 100644
--- a/util/grub-install.c
+++ b/util/grub-install.c
@@ -1835,6 +1835,7 @@ main (int argc, char *argv[])
 	    {
 	      if (write_to_disk (ins_dev, imgfile))
 		grub_util_error ("%s", _("failed to copy Grub to the PReP partition"));
+	      grub_set_install_backup_ponr ();
 	    }
 	  else
 	    {
@@ -1859,6 +1860,7 @@ main (int argc, char *argv[])
 	  partno = grub_dev->disk->partition
 	    ? grub_dev->disk->partition->number + 1 : 0;
 	  dev = grub_util_get_os_disk (grub_devices[0]);
+	  grub_set_install_backup_ponr ();
 	  grub_install_register_ieee1275 (0, dev,
 					  partno, relpath);
 	}
-- 
2.37.1


