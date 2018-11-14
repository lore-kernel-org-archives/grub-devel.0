Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0qy-0000kM-ON
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41173)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qw-0000jW-Ho
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qs-0004rC-94
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:30 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:53801)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gN0qs-0004qY-3Y
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:26 -0500
Received: by mail-wm1-x342.google.com with SMTP id f10-v6so16530128wme.3
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:29:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=6KVR067qvb5Booq3gXsoyOTOo5QFqsFGhLnB6NaK+xM=;
	b=IMNlSVn1mPcHhs1EB5jiZEJwXxUs0n91snogCNbU1fOA3FWuJI0ULt13mQHMnlL6l2
	duYyC+3oit65FSfcUUuAU7R3MsVkT9WFAhalDkeoOiB7x+dnoJjCVEmiCbbHZLhO8z1F
	+iCJk0zQ0Qsviy97++z82HNqJI+8dSHmcep4A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=6KVR067qvb5Booq3gXsoyOTOo5QFqsFGhLnB6NaK+xM=;
	b=S2mJidVYvx9DzCQoTZgVjlGD+kOsna4G6K0wwdLsw3wcVEZ4bls4JQFmGgCYLCm4tu
	PbYqtO+pHnWsJSgjNR1RVHsZDaGKK15sj+BMORGp9qYW2jtEOww+LwHWU7QZHLRZCC+G
	PohKpRK18BX/pMI9YvEGLCHdBjryz/HcaHwFldoTBH6Thz9ktHfkq9K87Sbr6I1BNmMa
	tPQvapewYpXOLY02AUHZvszGdPP4LKeq/9BQifp6+zRJF1AaWRZjL9SKZvKJx7G7TJ74
	68BLep3bt0FYytkwS5Fy1pBUPqvB8jmTOw0dYKGYO/OkiQ5wKIYPt4WVs3oAvChDvAgF
	mgYA==
X-Gm-Message-State: AGRZ1gKLaF+PQzwluKWhdTOVrJpB6axNkCkPxY2rJ+3uWwFYO1wW+o2g
	8BiKaGIeRRa+DuSPbYAOuYkNOpCQCCqSiA==
X-Google-Smtp-Source: AJdET5eh1i/1ggdVvqDBgMG8d2+dAtnqJSxC7ozTPcMljyQnGnpmmFTFxBi2c0OhXnExcTgmCEqUgg==
X-Received: by 2002:a1c:9855:: with SMTP id a82mr1686254wme.20.1542223764366; 
	Wed, 14 Nov 2018 11:29:24 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id 127sm6260278wmb.4.2018.11.14.11.29.22
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 14 Nov 2018 11:29:23 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: [PATCH 2/5] file.h: add device tree file type
Date: Wed, 14 Nov 2018 19:29:16 +0000
Message-Id: <20181114192919.24655-3-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Nov 2018 19:29:31 -0000

The api change of grub_file_open for adding verifiers did not include
a type for device tree blobs. Add GRUB_FILE_TYPE_DEVICE_TREE_IMAGE to
the grub_file_type enum.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 include/grub/file.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/grub/file.h b/include/grub/file.h
index 19dda67f6..9aae46355 100644
--- a/include/grub/file.h
+++ b/include/grub/file.h
@@ -69,6 +69,8 @@ enum grub_file_type
 
     GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE,
 
+    GRUB_FILE_TYPE_DEVICE_TREE_IMAGE,
+
     /* File holding signature.  */
     GRUB_FILE_TYPE_SIGNATURE,
     /* File holding public key to verify signature once.  */
-- 
2.11.0


