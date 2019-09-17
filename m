Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAFkz-0000jj-G0
	for mharc-grub-devel@gnu.org; Tue, 17 Sep 2019 11:51:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38001)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <javierm@redhat.com>) id 1iAFkw-0000gS-9l
 for grub-devel@gnu.org; Tue, 17 Sep 2019 11:51:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <javierm@redhat.com>) id 1iAFkv-0007e2-Bx
 for grub-devel@gnu.org; Tue, 17 Sep 2019 11:51:06 -0400
Received: from mx1.redhat.com ([209.132.183.28]:48216)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <javierm@redhat.com>) id 1iAFkv-0007dp-6u
 for grub-devel@gnu.org; Tue, 17 Sep 2019 11:51:05 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested)
 by mx1.redhat.com (Postfix) with ESMTPS id 69F2881F31
 for <grub-devel@gnu.org>; Tue, 17 Sep 2019 15:51:04 +0000 (UTC)
Received: by mail-wm1-f69.google.com with SMTP id r187so880590wme.0
 for <grub-devel@gnu.org>; Tue, 17 Sep 2019 08:51:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=TFKqUXXRvj4hxCkxxzd4jycN5mJUrH7uoNR2MkUpG9c=;
 b=KgoksVKNPInCUXfUd2ry/+uYNEcO+oDH46VRm41hHy2AXc5vTdfUEJlio7b7nFTu+P
 TbtJPy5dP5kr26ZcCgsdhmrG77JHKcJO5wARuT7pImoy65KzB0paENbGndkc+YBbvLLX
 3aQR9R1+K314eYBYoD/uEpeE8TsLFDAZHav9mNmA2crNe3A9O6b4jbwOJAH5hc+89i+8
 qnhPKsNHl+HZmvLEBAmrgMCqUvtCetatqoKJ1MuL8F3SUisdkjDObFnxYCysT5iD/kqy
 mpOYodi4el6fnJAW4LZWEB8anfde80Xd5VUF/8ZBuEItRUKg0M18QWs1ZTOUrd1/7M+c
 4big==
X-Gm-Message-State: APjAAAU5yWCHwRULah4FlTp0RuENetYcZQbr+z0SA/CdbA7+IVUMq5B6
 wHeMlI3CV4fcgEKxd+3makx7mLDsuUbrZie+x/QnYhK/5mgRBMhHRiVS/fevM6V844DYp7e8ENe
 SF93Q2Gh8xWs=
X-Received: by 2002:a1c:7ed7:: with SMTP id z206mr4484836wmc.124.1568735462723; 
 Tue, 17 Sep 2019 08:51:02 -0700 (PDT)
X-Google-Smtp-Source: APXvYqx9/g4ASxDCMgQlO7PntzpCojuTQpP060IJ9YdOfzreyGDdxbCEsGnHFAeQq4MGCCWxD1VYDw==
X-Received: by 2002:a1c:7ed7:: with SMTP id z206mr4484812wmc.124.1568735462365; 
 Tue, 17 Sep 2019 08:51:02 -0700 (PDT)
Received: from minerva.redhat.com ([90.168.169.92])
 by smtp.gmail.com with ESMTPSA id v4sm4049477wrg.56.2019.09.17.08.51.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 17 Sep 2019 08:51:01 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Javier Martinez Canillas <javierm@redhat.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH] Mark po/exclude.pot as binary so git won't try to diff
 nonprintables.
Date: Tue, 17 Sep 2019 17:50:58 +0200
Message-Id: <20190917155058.3326-1-javierm@redhat.com>
X-Mailer: git-send-email 2.21.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Tue, 17 Sep 2019 15:51:08 -0000

From: Peter Jones <pjones@redhat.com>

Signed-off-by: Peter Jones <pjones@redhat.com>
Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 .gitattributes | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 .gitattributes

diff --git a/.gitattributes b/.gitattributes
new file mode 100644
index 00000000000..33ffaa40460
--- /dev/null
+++ b/.gitattributes
@@ -0,0 +1 @@
+po/exclude.pot binary
--=20
2.21.0


