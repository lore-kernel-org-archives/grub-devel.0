Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p8JXO-0007vm-Pg
	for mharc-grub-devel@gnu.org; Thu, 22 Dec 2022 06:15:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <leo.yan@linaro.org>)
 id 1p8JXM-0007v8-Dg
 for grub-devel@gnu.org; Thu, 22 Dec 2022 06:14:56 -0500
Received: from mail-pj1-x102e.google.com ([2607:f8b0:4864:20::102e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <leo.yan@linaro.org>)
 id 1p8JXH-0002k9-Rw
 for grub-devel@gnu.org; Thu, 22 Dec 2022 06:14:54 -0500
Received: by mail-pj1-x102e.google.com with SMTP id v23so1579623pju.3
 for <grub-devel@gnu.org>; Thu, 22 Dec 2022 03:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=kCQj+af7filc06nxE7iZvorEa8OL8mtj5V5B7Qywr/A=;
 b=uVRgJVLSMuBIgeElGd0EHsjd3f0quERDsiO9xJVgFVoKVcVQ+3QKfEQ+/SKln3SUNA
 oo5na/GH0JI3GRxDGgZ6f7Bus9M58cIg2CqSbGsmMniVYr878OYrCl3RJNs9/tian9Ct
 IbVpE+PZRUIyfoqmeixlpEFmgs8ABJQrUHPzpBmlmbBcl8M83SMGQHv2l8tJoZlPtvcq
 ROSrReJId7VTm39jDXLoNOA/je9+z6z9zSRTr1L6hdUPOuIOXtxp/yqq4HRqBYyDQc7L
 Jf/XbNsI/N/ph0uniV5L9psd+huNnihsaGBjvXTLSEihpj3ELCK/UtI49HeJ9mZe9K4z
 wYqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=kCQj+af7filc06nxE7iZvorEa8OL8mtj5V5B7Qywr/A=;
 b=ur4wMS1hIzOTy+wPQAVQD/mkLWXAJ1YTeqR5dc1mZrmC83Xj5FvMKPxz7BzIjhhf1j
 isy1aevNF0lQqGEx+861sXGEOiRNPt8emXJdSd0bR4SenOFHoe980zQx87FDbj4Mqo8i
 z6HNUc8tc3kyfUbmAq4HsySRri5qSXZtKnIa1YdCG16djo74uKYYQWlRL6vAQvWNs5B9
 hZkvn38TD4iqeB17uBryIklNRKmRwP5vPnox54QVGV92ckPF2luf0Qv77HGPexNfbMlK
 h0O/A1/fmYoV8Fi1Nx/h1x4/LZMlP+1cn1Es53hKdInbkrE+nn/fSC8dgcu/DzpeBOK3
 pTBA==
X-Gm-Message-State: AFqh2kqMm407HHI+MCAAld3GKya7t0Bb/Fqms+VC6/0WA6V58v0hCNpv
 c6AWjsiT4GxBFLXhecioSxr/ew==
X-Google-Smtp-Source: AMrXdXv9tv+S1F7YxMUxVyFF1C3vZdMjdrIJkTZJtGiTBf5PdGV/st8rSPbv4Y1KdYW/bTMkbXyJIw==
X-Received: by 2002:a05:6a21:999d:b0:9e:9685:f15e with SMTP id
 ve29-20020a056a21999d00b0009e9685f15emr8905223pzb.0.1671707686190; 
 Thu, 22 Dec 2022 03:14:46 -0800 (PST)
Received: from leoy-yangtze.lan (n058152048225.netvigator.com. [58.152.48.225])
 by smtp.gmail.com with ESMTPSA id
 x68-20020a626347000000b0056bc742d21esm444686pfb.176.2022.12.22.03.14.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 22 Dec 2022 03:14:45 -0800 (PST)
From: Leo Yan <leo.yan@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>, Daniel Kiper <dkiper@net-space.pl>,
 Alex Burmashev <alexander.burmashev@oracle.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, grub-devel@gnu.org
Cc: Leo Yan <leo.yan@linaro.org>
Subject: [PATCH] verifiers: Don't return error for deferred image
Date: Thu, 22 Dec 2022 19:14:39 +0800
Message-Id: <20221222111439.2653118-1-leo.yan@linaro.org>
X-Mailer: git-send-email 2.35.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102e;
 envelope-from=leo.yan@linaro.org; helo=mail-pj1-x102e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Thu, 22 Dec 2022 11:14:56 -0000

When boot from menu and the flag GRUB_VERIFY_FLAGS_DEFER_AUTH is set,
grub returns error:

 Booting a command list

 error: verification requested but nobody cares: (hd0,gpt1)/Image.

 Press any key to continue...

In this case, the image should be deferred for authentication, grub
should return the file handle and pass down to later firmware (e.g.
U-Boot, etc) for authentication.

For this purpose, rather than returning error, this patch prints log
and returns file handler.

Signed-off-by: Leo Yan <leo.yan@linaro.org>
---
 grub-core/kern/verifiers.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/grub-core/kern/verifiers.c b/grub-core/kern/verifiers.c
index 75d7994cf..ada753e69 100644
--- a/grub-core/kern/verifiers.c
+++ b/grub-core/kern/verifiers.c
@@ -115,11 +115,7 @@ grub_verifiers_open (grub_file_t io, enum grub_file_type type)
   if (!ver)
     {
       if (defer)
-	{
-	  grub_error (GRUB_ERR_ACCESS_DENIED,
-		      N_("verification requested but nobody cares: %s"), io->name);
-	  goto fail_noclose;
-	}
+	grub_printf("%s verification is deferred\n", io->name);
 
       /* No verifiers wanted to verify. Just return underlying file. */
       return io;
-- 
2.35.1


