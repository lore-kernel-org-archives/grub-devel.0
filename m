Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mj4ea-0002wd-8F
	for mharc-grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45768)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eY-0002sJ-Ig
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:30 -0400
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c]:33466)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1mj4eV-0005tM-9K
 for grub-devel@gnu.org; Fri, 05 Nov 2021 15:13:30 -0400
Received: by mail-qk1-x72c.google.com with SMTP id p17so8561569qkj.0
 for <grub-devel@gnu.org>; Fri, 05 Nov 2021 12:13:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=from:to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding;
 bh=11EBXT4bI9Zdf37xNHgYEd+aF6RSaCeLnNMcT0XdxKQ=;
 b=FVvOxR9X70FXB+WAWE2ygiP+3oD4vtW9+VJgJs8HL/wXSs0oayX66fQTZpEJ2+Czce
 EKE2UI1TAcbd6Xdwd3C8mVVxDHnaJWJ2xkVDzQ7e20Z/9FDVBCvbf4hnvU3DodDRrrqr
 SysqF4QTWFwGfqazfiewNF1YCYOQsLq/6WyC0oMuD9Ivqrin5pgyOpeFzJMuuGZJSlxd
 x7h+KkU6xWcmcOdMJc5cj5Ihbz/gv+pI2f842BEzWjUaHBiJ9K9qnYEh9/QP4vD8nNjj
 PNX+RJaxek12XCmKHcFcDlq5b4rS+na7dUMOLp61myIlV7nhtuirHgityMbip2y/UVzt
 WoVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
 :references:mime-version:content-transfer-encoding;
 bh=11EBXT4bI9Zdf37xNHgYEd+aF6RSaCeLnNMcT0XdxKQ=;
 b=60xGYBy+NhfexAK5wrndEeT7gxkty+aVTzc++TRepqIni+R9xjcBGvU0g5c9cywLp5
 cPbi9MWhuRYacGysrGZnIgRgl1oM8jADF+2gCXieIzWuvmkbLEisKu/s7Gz65S22J1H8
 X1wlXehlAaqsq8w6NEBBikQFjLvb4zUkaKVbeqWrqRAfqkI2J9DsIvRDsxlTgWo3DfYb
 yYg8znbIbUFD4F77Tcf95Nc6iFaDMoaYyeVUaPHy045YKrb0brHo2KCT88/rrx84eufw
 K3f2XbaAVW6qblYA//MPw9zCkRowzQ+gRUneZYOzkinaE/2KGPq353MDNiw2v3R85vJg
 ifuQ==
X-Gm-Message-State: AOAM5318phzbypQkUWoYwHjZC21Rc7uzKK1rGeaCt3mW2b+ScGlWUx4G
 VMcQ5pqNZraaWBNElfR2vCclnHj2nIAo5g==
X-Google-Smtp-Source: ABdhPJxGzPFSylr03qDgxc4p3t9EL7ofNF+21/m/vcjsGBpLmzneyLcSffBNl7r63qjayfturniPGw==
X-Received: by 2002:a05:620a:129b:: with SMTP id
 w27mr8318929qki.327.1636139603267; 
 Fri, 05 Nov 2021 12:13:23 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id x7sm6495454qkp.62.2021.11.05.12.13.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 05 Nov 2021 12:13:22 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>,
	grub-devel@gnu.org
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 2/4] docs: Update development docs to include information on
 running test suite
Date: Fri,  5 Nov 2021 14:12:56 -0500
Message-Id: <396b6110b85dc9bd204c0692a2e213e32158b5ad.1636139441.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
In-Reply-To: <cover.1636139441.git.development@efficientek.com>
References: <cover.1636139441.git.development@efficientek.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::72c;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72c.google.com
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
X-List-Received-Date: Fri, 05 Nov 2021 19:13:30 -0000

Add a section with minimal description on setting up and running the test
suite with a link to the INSTALL documentation which is a little more
detailed in terms of package requirements.

Signed-off-by: Glenn Washburn <development@efficientek.com>
---
 docs/grub-dev.texi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/docs/grub-dev.texi b/docs/grub-dev.texi
index fb2cc965e..1beff25a7 100644
--- a/docs/grub-dev.texi
+++ b/docs/grub-dev.texi
@@ -77,6 +77,7 @@ This edition documents version @value{VERSION}.
 * Coding style::
 * Finding your way around::
 * Contributing Changes::
+* Setting up and running test suite::
 * Updating External Code::
 * Porting::
 * Error Handling::
@@ -483,6 +484,17 @@ If your intention is to just get started, please do not submit a inclusion
 request. Instead, please subscribe to the mailing list, and communicate first
 (e.g. sending a patch, asking a question, commenting on another message...).
 
+@node Setting up and running test suite
+@chapter Setting up and running test suite
+
+GRUB is basically a tiny operating system with read support for many file
+systems and which has been ported to a variety of architectures. As such, its
+test suite has quite a few dependencies required to fully run the suite.
+These dependencies are currently documented in the
+@uref{http://git.savannah.gnu.org/cgit/grub.git/tree/INSTALL, INSTALL}
+file in the source repository. Once installed, the test suite can be started
+by running the @command{make check} command from the GRUB build directory.
+
 @node Updating External Code
 @chapter Updating external code
 
-- 
2.27.0


