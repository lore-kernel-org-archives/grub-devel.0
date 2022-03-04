Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nQ1eJ-0001kb-3W
	for mharc-grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:47 -0500
Received: from eggs.gnu.org ([209.51.188.92]:52044)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eF-0001iZ-RH
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:43 -0500
Received: from smtp26.services.sfr.fr ([93.17.128.192]:45942)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ehaouas@noos.fr>) id 1nQ1eC-0005QA-VD
 for grub-devel@gnu.org; Fri, 04 Mar 2022 01:42:43 -0500
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvy2vDfz1LQKdL",
 "contextId":"79765586-bb7b-4450-82a9-3d997d6e5c97"}
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPS id 4K8yvy2vDfz1LQKdL;
 Fri,  4 Mar 2022 07:42:38 +0100 (CET)
X-mail-filterd: {"version":"1.3.4", "queueID":"4K8yvy26sNz1LQKcv",
 "contextId":"2d242ef7-41fe-444e-9e83-ea07ab6dff18"}
X-sfr-mailing: LEGIT
X-sfr-spamrating: 40
X-sfr-spam: not-spam
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=noos.fr; s=202006;
 t=1646376158; h=From:To:Cc:Subject:Date:In-Reply-To:References; bh=vD4BgvAIrk
 bfvLn/gVUyLgUPcY9/qU0UsPkWCMn8WGU=; b=PjtA0DRMwTNuhC+icb/wj1BIGVQia1NY8u+SOZ
 DarxGH2pXIii4hFn2wMaEg2QelmhRCXpBARamg/2dXt9nhxQ4Ys25+fgg9yxlQDjc8nqqMEPfvK+
 utmkSPyH123qWqcqGVywyOIN5G/MR5BUdNiv1iqPQhatfv5EwX4Wo9o59U0XCStz/zm0tX/HCmUy
 rVAfOUzBs9vP80LoLFE0xEVJAXu9XVhmXpdF5uIrJ9e1+QKeFoRA5BBtAdAP/QnERurN77hJLs/3
 DuMsSCvbfpdGANG+3ikYny9tZwUUMTdpAeDANqv5+P71fEN31cEDAeYbTlB8CoZ1GwtdWYxZ1nog
 ==
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 by msfrf2606.sfr.fr (SMTP Server) with ESMTP id 4K8yvy26sNz1LQKcv;
 Fri,  4 Mar 2022 07:42:38 +0100 (CET)
Received: from debian.numericable.fr (89-156-196-228.rev.numericable.fr
 [89.156.196.228])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 (Authenticated sender: ehaouas@noos.fr)
 by msfrf2606.sfr.fr (SMTP Server) with ESMTPSA;
 Fri,  4 Mar 2022 07:42:38 +0100 (CET)
Authentication-Results: sfr.fr; auth=pass (LOGIN) smtp.auth=ehaouas@noos.fr
From: Elyes Haouas <ehaouas@noos.fr>
To: grub-devel@gnu.org
Cc: Elyes Haouas <ehaouas@noos.fr>
Subject: [PATCH 08/21] io: Remove trailing whitespaces
Date: Fri,  4 Mar 2022 07:42:02 +0100
Message-Id: <20220304064215.2474-8-ehaouas@noos.fr>
X-Mailer: git-send-email 2.35.1
In-Reply-To: <20220304064215.2474-1-ehaouas@noos.fr>
References: <20220304064215.2474-1-ehaouas@noos.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=93.17.128.192; envelope-from=ehaouas@noos.fr;
 helo=smtp26.services.sfr.fr
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
X-List-Received-Date: Fri, 04 Mar 2022 06:42:44 -0000

Signed-off-by: Elyes Haouas <ehaouas@noos.fr>
---
 grub-core/io/gzio.c | 2 +-
 grub-core/io/xzio.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/io/gzio.c b/grub-core/io/gzio.c
index 10156e569..4fa31ff21 100644
--- a/grub-core/io/gzio.c
+++ b/grub-core/io/gzio.c
@@ -1252,7 +1252,7 @@ static int
 test_zlib_header (grub_gzio_t gzio)
 {
   grub_uint8_t cmf, flg;
-  
+
   cmf = get_byte (gzio);
   flg = get_byte (gzio);
 
diff --git a/grub-core/io/xzio.c b/grub-core/io/xzio.c
index 516c4dfca..63d8cda6a 100644
--- a/grub-core/io/xzio.c
+++ b/grub-core/io/xzio.c
@@ -283,7 +283,7 @@ grub_xzio_read (grub_file_t file, char *buf, grub_size_t len)
 
       {
 	grub_off_t new_offset = current_offset + xzio->buf.out_pos;
-	
+
 	if (file->offset <= new_offset)
 	  /* Store first chunk of data in buffer.  */
 	  {
-- 
2.35.1


