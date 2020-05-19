Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jayR1-0000bh-9v
	for mharc-grub-devel@gnu.org; Tue, 19 May 2020 05:21:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58506)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jayQz-0000Wr-6b
 for grub-devel@gnu.org; Tue, 19 May 2020 05:21:13 -0400
Received: from us-smtp-1.mimecast.com ([205.139.110.61]:23048
 helo=us-smtp-delivery-1.mimecast.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_CBC_SHA1:256)
 (Exim 4.90_1) (envelope-from <javierm@redhat.com>)
 id 1jayQy-0003eA-4Z
 for grub-devel@gnu.org; Tue, 19 May 2020 05:21:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1589880070;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=F113lNh3evZMM6grO6/e2H06Pvl5OElf8kwTuP+RGDg=;
 b=ZlALUf+dDLez1bATewMajpZaZ3YkK4nvCJl1hfP0d9k1LEef0gW3ofo13FyRo2zBYVZuWR
 fMVqDNSrxZXe9Pj0dAnzp3KFaE3HOJ5fA3br/UHqYwhTE3qVgG8Q7fPcH5c5JJiXOjp0P2
 Bmsh/dXixrUMGW8TSVuk0EQXqS42a/M=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-468-WmfQA4mSNBmMsr1_wx54KQ-1; Tue, 19 May 2020 05:21:06 -0400
X-MC-Unique: WmfQA4mSNBmMsr1_wx54KQ-1
Received: by mail-wr1-f71.google.com with SMTP id d16so6960866wrv.18
 for <grub-devel@gnu.org>; Tue, 19 May 2020 02:21:06 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=F113lNh3evZMM6grO6/e2H06Pvl5OElf8kwTuP+RGDg=;
 b=Amv4lLoHqbQ/h5xvgIUk4Ya0065hArcVeErO7XTqsAa1JBfJgmaftHkeBnfH5ZkdDj
 Q4iicQASNKadJs8Yw3g++ps0mo/cNFFmbLyQNkCPAGS3yFYmri4eWVRRyoPAgWScunQt
 +Gv7MT6w1kpmwOTW2A01xfp8yTXkXzaJSurBSSTSqNecmmhMxXMFm/Y5xauTx1zdC83l
 VE9ncjApCqQf4q9Bt7iuOxg0tYNZAlc9XC8TPYgmXedVkbNft7fCpK5E19+s5PzzBuVu
 uvaVlgjNtbifG76rhykJ7TtfP8PFi8qxZU61z52GQ1Rs7EG6ZSTIYKAptryKsIcDqEQ4
 kzKQ==
X-Gm-Message-State: AOAM530JPsc7vHtP34WNS7Sio9nbDhyS5H+8kHVZ7iL+VP/wPaAs06LM
 +xTz5ziuUZOEKjytZ2qAbxcCuCOgN9jpWSxWfT1OhZVITdPNaK1QkmZ9XjdIQ5EWyB9+CbyN5IC
 Nva8NNboMs2A=
X-Received: by 2002:a7b:cc0e:: with SMTP id f14mr4344703wmh.39.1589880065107; 
 Tue, 19 May 2020 02:21:05 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJx6ueEbI5vIj39fEZjzinZYUSu2n5mIYLmjeNsBwEWGLrBgDwGGWivMLwNVo/gNS+okOoV7VA==
X-Received: by 2002:a7b:cc0e:: with SMTP id f14mr4344677wmh.39.1589880064899; 
 Tue, 19 May 2020 02:21:04 -0700 (PDT)
Received: from minerva.redhat.com ([2a01:c50f:ab80:6700:527f:85b3:5615:ff0b])
 by smtp.gmail.com with ESMTPSA id
 m3sm20039627wrn.96.2020.05.19.02.21.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 19 May 2020 02:21:04 -0700 (PDT)
From: Javier Martinez Canillas <javierm@redhat.com>
To: grub-devel@gnu.org
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Matthew Garrett <mjg59@google.com>
Subject: [PATCH] tpm: Enable module for all EFI platforms
Date: Tue, 19 May 2020 11:20:59 +0200
Message-Id: <20200519092059.1181915-1-javierm@redhat.com>
X-Mailer: git-send-email 2.26.2
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=205.139.110.61; envelope-from=javierm@redhat.com;
 helo=us-smtp-delivery-1.mimecast.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/18 23:19:13
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Tue, 19 May 2020 09:21:13 -0000

The module is only enabled for x86_64, but there's nothing specific to
x86_64 in the implementation and can be enabled for all EFI platforms.

Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
---

 grub-core/Makefile.core.def | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 48b82e76322..166b444c76b 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -2500,7 +2500,7 @@ module = {
   name = tpm;
   common = commands/tpm.c;
   efi = commands/efi/tpm.c;
-  enable = x86_64_efi;
+  enable = efi;
 };
 
 module = {
-- 
2.26.2


