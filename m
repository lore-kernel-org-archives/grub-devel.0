Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hKWdx-0001VQ-VH
	for mharc-grub-devel@gnu.org; Sat, 27 Apr 2019 19:22:06 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56045)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vincent.legoll@gmail.com>) id 1hKWdw-0001VJ-8w
	for grub-devel@gnu.org; Sat, 27 Apr 2019 19:22:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vincent.legoll@gmail.com>) id 1hKWdv-0001uW-CR
	for grub-devel@gnu.org; Sat, 27 Apr 2019 19:22:04 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334]:40531)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <vincent.legoll@gmail.com>)
	id 1hKWdv-0001tV-4b
	for grub-devel@gnu.org; Sat, 27 Apr 2019 19:22:03 -0400
Received: by mail-wm1-x334.google.com with SMTP id h11so9702963wmb.5
	for <grub-devel@gnu.org>; Sat, 27 Apr 2019 16:22:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=l/MV+BUOQquYSFysHevh+eDNe4ASStd9u4A5g6uEQOk=;
	b=WgZZe5EUWstePcTxf/ayUnA32PtxUIrzBi3TRRHSm7haHJswL9kOcj3rJu9M59jFhm
	rKnF4xgHRNX+AQuet3oaP3+TtDT11bW9AEMOlQ6XMH8LH0YG9Y313r4EOkL/rsFbEbV+
	iR+0WXxJWSYsCf2eaiICa+CaAMjrAHVDbfVdOG+eCgVBfaUQQTcdOjirbhpMUJK2XkzC
	TJ4eJVmVrlpWsrq20umI9H+CcWWn4ABNsllMUVQpJA/qLavNz8jJrGV+ezAfOqiknJIc
	rIvNTdnbxth7Raz6m38UBIueTuQFgDgGU1Yz6NmW3J8ZYzEgitU78ShC6Hjzcz9PjVqv
	laYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=l/MV+BUOQquYSFysHevh+eDNe4ASStd9u4A5g6uEQOk=;
	b=dPBxGOMsTzjg0qvAzURBUCkkqU9lFmpeatnr9ncOkqnWYKy/vhZ8DON/51xniS+SPG
	n5ZhF8PgbHhHm/BTVlGfc8vDkJB0n2XIzQRptIf3Les3nUHlZIC45HpNLDn6wxmpap34
	n5/TSPwod+xmOkQUj043TS2hlaIOX9GQB+yFpHuis8SBZ2qLw4qQv2qDtMR/IGeLO7Gd
	xrFIR8vjEwr6wwXPXKZbrL7VSzGk7FPWQL/iamnu3tQGp+ZzyQ3Cq7hq0moh360WLlUr
	RycJKyRe9espAQik/xSQmOf6OFvrodpbn7AAf8tSAjTILv3z+IANyCXtRbwcKOJd1Mn/
	W7Vw==
X-Gm-Message-State: APjAAAX2R5Szlj8RJqwqepiUfe8ih8BaiwWH2aY/d53fH6HiQJOUeZjV
	biDWsRllefO7TaK2JWYBTz71IGi4d1M=
X-Google-Smtp-Source: APXvYqwcHkartO1cGP+9wa+l2Rr8yG7Ok41O8S8jWCTxhUeBCMfTK/Hyewsfar1PM+3Gmzid+3LrgQ==
X-Received: by 2002:a7b:c243:: with SMTP id b3mr12226660wmj.122.1556407321169; 
	Sat, 27 Apr 2019 16:22:01 -0700 (PDT)
Received: from localhost.localdomain (se167-1-82-242-148-1.fbx.proxad.net.
	[82.242.148.1]) by smtp.gmail.com with ESMTPSA id
	g185sm16607669wmf.30.2019.04.27.16.22.00
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sat, 27 Apr 2019 16:22:00 -0700 (PDT)
From: Vincent Legoll <vincent.legoll@gmail.com>
To: grub-devel@gnu.org
Cc: Vincent Legoll <vincent.legoll@gmail.com>
Subject: [PATCH] Fix error message about the wrong command having failed:
	mformat instead of mcopy
Date: Sun, 28 Apr 2019 01:21:49 +0200
Message-Id: <20190427232149.29609-1-vincent.legoll@gmail.com>
X-Mailer: git-send-email 2.19.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::334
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
X-List-Received-Date: Sat, 27 Apr 2019 23:22:05 -0000

---
 util/grub-mkrescue.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-mkrescue.c b/util/grub-mkrescue.c
index 21e5ce4e4..ce2cbc4f1 100644
--- a/util/grub-mkrescue.c
+++ b/util/grub-mkrescue.c
@@ -815,7 +815,7 @@ main (int argc, char *argv[])
 	grub_util_error ("`%s` invocation failed\n", "mformat");
       rv = grub_util_exec ((const char * []) { "mcopy", "-s", "-i", efiimgfat, efidir_efi, "::/", NULL });
       if (rv != 0)
-	grub_util_error ("`%s` invocation failed\n", "mformat");
+	grub_util_error ("`%s` invocation failed\n", "mcopy");
       xorriso_push ("--efi-boot");
       xorriso_push ("efi.img");
       xorriso_push ("-efi-boot-part");
-- 
2.19.1


