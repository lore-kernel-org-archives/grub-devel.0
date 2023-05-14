Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1py3Ew-000266-30
	for mharc-grub-devel@gnu.org; Sun, 14 May 2023 00:21:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1py3Es-00025r-Uj
 for grub-devel@gnu.org; Sun, 14 May 2023 00:21:43 -0400
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1py3Eq-0000F2-NX
 for grub-devel@gnu.org; Sun, 14 May 2023 00:21:42 -0400
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-75776686671so439273785a.1
 for <grub-devel@gnu.org>; Sat, 13 May 2023 21:21:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1684038099;
 x=1686630099; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=d8AHhNFnbCAmhb43GEX9JQSt9NXTp9smVFwojGHlqxc=;
 b=SIW3dX9N7HwHo8tpNCuQ5Ue2pQFQE4btFk6HjOuIcghY+S41P96+PgvRYk+4fdIPBM
 EGglBgRxRH3dc4IEe6O4QFiTCapfjVAKa5+Cfvk4/dLZ36FD3hujx8k9XbNSHilO6BGg
 dxcIw/RkjttpZPGlAhkPLFuqZUTnqMu+sDEjXpJLsZkNxS5n9LrihWvxo5u735VhW28t
 IyRdlTHCAsA04iZBPvcJOUtMInJUubdvcxyXOUl5dM8jmKv7htniOkyqlpw/8L3XtZH5
 LQ85GllcgBXA4oFPO76I8fAAU69dNF8g6qBNNzeYhYwepa/1XfBdv/82d8Up/soaGezn
 PQ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1684038099; x=1686630099;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=d8AHhNFnbCAmhb43GEX9JQSt9NXTp9smVFwojGHlqxc=;
 b=OIHA31WpbHDkSk9AEDj0fkvCvsv2PhgXPjLzHnrV96kI36M+KSzGWiAr+4mfOyk7po
 xmLf0xlxfl+Q/ql10N61sF7CQ05RzmjRVqcLk83XGonXha6yJ15XXQF4j3j1oBP7NoF9
 WeXHESVmQgj/DZByeUUJAyC4dF7ARjKpZMRwP6oizRkYUGljpT/TQ/LXj2ZstwvHCpfX
 k1fDbqz2GCmeL6HKUUr22LzdGnfdo8F9rR4S7nPz/8JhKhnoAboCrHSrya8wF4jG3Rae
 cwmdTGYbUHL69bIRudurRuVFcXCfuUjj7IZVBvWh6PKaUkrkXbYCVYG90/rN+8uIdP3J
 yz4A==
X-Gm-Message-State: AC+VfDxNEFdpjndOr87DN4n+Uycv9dJTxHCy1rCxnII1I7OSt0ICNdpK
 wVl5WmFj83htNiljMALvdR89K+rFz0Jq5MTiLFM=
X-Google-Smtp-Source: ACHHUZ70h0XHt9UCHXsbNZsDLCNXKwpot64o7NVsAbjdde1C6ap90FXM0ikwQwd1ayTSRcEEN6W0Wg==
X-Received: by 2002:ad4:5cce:0:b0:5ef:8c35:296c with SMTP id
 iu14-20020ad45cce000000b005ef8c35296cmr42943123qvb.44.1684038093986; 
 Sat, 13 May 2023 21:21:33 -0700 (PDT)
Received: from localhost.localdomain ([199.58.83.10])
 by smtp.gmail.com with ESMTPSA id
 k15-20020a0cf28f000000b0061af68f2eb0sm4087043qvl.14.2023.05.13.21.21.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 13 May 2023 21:21:33 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH] INSTALL: Use exfat-utils package instead of exfatprogs
Date: Sat, 13 May 2023 23:21:20 -0500
Message-Id: <20230514042120.229775-1-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sun, 14 May 2023 04:21:44 -0000

The exfat-utils package is an older package complementing exfat-fuse, and
was the only exfat tools for a long time. The exfat filesystem testing code
was written with these tools in mind. A newer project exfatprogs appears to
be of better quality and functionality and was written to complement the
somewhat new exfat kernel module. Ideally we should be using the newer
exfatprogs. However, the commandline interface for mkfs.exfat is different
between the two. So we can't use the exfatprogs tools until the test scripts
have been updated to account for this. Recommend installing exfat-utils
instead of exfatprogs for now.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 INSTALL | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/INSTALL b/INSTALL
index 87947df15386..b93fe9c61f1a 100644
--- a/INSTALL
+++ b/INSTALL
@@ -83,7 +83,7 @@ Prerequisites for make-check:
     exfat FUSE filesystem
 * The following are Debian named packages required mostly for the full
   suite of filesystem testing (but some are needed by other tests as well):
-  - btrfs-progs, dosfstools, e2fsprogs, exfatprogs, f2fs-tools, genromfs,
+  - btrfs-progs, dosfstools, e2fsprogs, exfat-utils, f2fs-tools, genromfs,
     hfsprogs, jfsutils, nilfs-tools, ntfs-3g, reiserfsprogs, squashfs-tools,
     reiserfsprogs, udftools, xfsprogs, zfs-fuse
   - exfat-fuse, if not using the exfat kernel module
-- 
2.34.1


