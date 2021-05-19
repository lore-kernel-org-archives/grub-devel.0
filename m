Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ljEii-0005hs-2t
	for mharc-grub-devel@gnu.org; Wed, 19 May 2021 01:26:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47924)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob@smtp-1.87k.net>)
 id 1ljEig-0005gg-7q
 for grub-devel@gnu.org; Wed, 19 May 2021 01:26:10 -0400
Received: from 162-245.23-133.public.monkeybrains.net ([162.245.23.133]:51777
 helo=smtp-1.87k.net)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jacob@smtp-1.87k.net>)
 id 1ljEie-0008PK-QG
 for grub-devel@gnu.org; Wed, 19 May 2021 01:26:09 -0400
Received: by smtp-1.87k.net (Postfix, from userid 501)
 id BD6351C7EACC; Tue, 18 May 2021 22:16:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=87k.net; s=mail;
 t=1621401370; bh=nmCO/qoELWnDgdLvA2O/fLO8SPbURxU6p3Pn3t986hA=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=CZWHO21JB6bSfMJNSqf3la9LeBmUgtDXsSqr/J71mQ14Lj2RFIFqaAe1fjeTPDt74
 IZYIwD9wjsg22ZgM4T03B4h7jNYt1k11HCaYtUEwcUUyyYhnf4AGa9lhEB2GvhRuT6
 j3DrBC4x28N7v1JIhy95ZGfyT9HwOMYLknb9Cu8w=
From: jacob berkman <jacob@87k.net>
To: grub-devel@gnu.org
Cc: jacob berkman <jacob@87k.net>
Subject: [PATCH 1/3] Do not fail configure if Python is missing. It's only
 required for developement of GRUB.
Date: Tue, 18 May 2021 22:14:13 -0700
Message-Id: <20210519051415.847-2-jacob@87k.net>
X-Mailer: git-send-email 2.30.1 (Apple Git-130)
In-Reply-To: <20210519051415.847-1-jacob@87k.net>
References: <20210519051415.847-1-jacob@87k.net>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: none client-ip=162.245.23.133; envelope-from=jacob@smtp-1.87k.net;
 helo=smtp-1.87k.net
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RDNS_DYNAMIC=0.982,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 TVD_RCVD_IP=0.001 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 19 May 2021 05:26:10 -0000

---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 74719416c..dba38d731 100644
--- a/configure.ac
+++ b/configure.ac
@@ -362,7 +362,7 @@ gl_EARLY
 AC_PROG_CXX
 AM_PROG_CC_C_O
 AM_PROG_AS
-AM_PATH_PYTHON([2.6])
+AM_PATH_PYTHON([2.6],, [:])
 
 # Must be GCC.
 test "x$GCC" = xyes || AC_MSG_ERROR([GCC is required])
-- 
2.30.1 (Apple Git-130)


