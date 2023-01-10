Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pFLrn-0001yP-Gm
	for mharc-grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrj-0001xs-K8
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:04 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pFLrg-0002bh-1g
 for grub-devel@gnu.org; Tue, 10 Jan 2023 16:09:02 -0500
Received: by mail-pg1-x52e.google.com with SMTP id 36so9114771pgp.10
 for <grub-devel@gnu.org>; Tue, 10 Jan 2023 13:08:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=qTsepvUawNd72OdupjtsdaPXMNYnIdD0xUV6g2g24Lk=;
 b=7GSMyW1ui9qsVhWp9pGWPEtzX0fN35B0ICk4cohSq4aXxOcprkXxxboWlDM1hgotgu
 +hBXTu2XeqYu2fLD9f42uZ1ipT4eT1TzNxdXVRDSKk1/msbc6TVgytw20R/z9qmoxxZi
 /vyDV1Z7w+K1wI/fgCIsRy0awLhv+1crhTXlfxl2PE6vFn/w9CUPvaas8vyAh1nWsD/+
 64GT8w/+ih7CjaKMhaetPRwQjAuISWPkWCr8cjfLaAz5Io1MfHPK+cxgr7jPh5CK8Jct
 1l2OlhteumQVtIMQCnrda3R4l+9wbLTwljvM2HPdOf27wRablixRjTpDFesAXWy9ldp6
 1LAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=qTsepvUawNd72OdupjtsdaPXMNYnIdD0xUV6g2g24Lk=;
 b=6qJvxP/vonA2Ly8EPhxiHqQ6uljnW1NbHzxPpqOGcLFxqy2fdYcL2H5gxIeQ+ghhy0
 OOqAHryMACeDrRnhVwIr7VEnIdLd2mz+T20VbUFCa8X/AOcPSk4wv1Q6ypVoyv6pCPsz
 VxkmbTuExyh1pc6juI3Stx11vsgTaJSGqM2TXqWnfl5XsGIJ+HMg0n+xaAemZDUeXNkp
 ajeLY3kWaEyL8VMbW5QHy1TNFLW1dL6qzcyqqz4eDkoV4vG2TLxK9+otVrlumOUjnZZu
 qJcL9O6Thmp9TbNG96pZc8ONz+0+HhNd+ftZZz3qk05GDsJSpLnPezPoKbKpYeMsKjDt
 WQPw==
X-Gm-Message-State: AFqh2krauFx1ccPQqFX4Fgh8LPLhDQ2hRE0b5p5vrzlgzwN5lk3Grvz3
 I7nXN6HiUVZ1mQ3wJ1lp6GDzkSep6Yw4+jSH
X-Google-Smtp-Source: AMrXdXsZaXi15fFNk0ATMWGVPDgjRvjdxIAcfAaNlNSs6T+0MQOE9JpbdXruiDV2qD9hwegUye3kbg==
X-Received: by 2002:a62:834b:0:b0:582:998a:bed5 with SMTP id
 h72-20020a62834b000000b00582998abed5mr30385606pfe.23.1673384932318; 
 Tue, 10 Jan 2023 13:08:52 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 y24-20020aa79438000000b00574ebfdc721sm8832626pfo.16.2023.01.10.13.08.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 10 Jan 2023 13:08:51 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/3] misc: Fix spacing
Date: Tue, 10 Jan 2023 15:08:34 -0600
Message-Id: <20230110210835.1246128-3-development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20230110210835.1246128-1-development@efficientek.com>
References: <20230110210835.1246128-1-development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=development@efficientek.com; helo=mail-pg1-x52e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 10 Jan 2023 21:09:05 -0000

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 grub-core/disk/loopback.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/disk/loopback.c b/grub-core/disk/loopback.c
index 2cfc53a916..4635dcfdee 100644
--- a/grub-core/disk/loopback.c
+++ b/grub-core/disk/loopback.c
@@ -89,7 +89,7 @@ grub_cmd_loopback (grub_extcmd_context_t ctxt, int argc, char **args)
 
   /* Check if `-d' was used.  */
   if (state[0].set)
-      return delete_loopback (args[0]);
+    return delete_loopback (args[0]);
 
   if (!state[1].set)
     type |= GRUB_FILE_TYPE_NO_DECOMPRESS;
-- 
2.34.1


