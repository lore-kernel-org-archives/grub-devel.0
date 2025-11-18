Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12C98CEBF91
	for <grub-devel@archiver.kernel.org>; Tue, 18 Nov 2025 00:02:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vL9Ah-00079J-UN; Mon, 17 Nov 2025 19:02:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Af-00078Y-9i
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:09 -0500
Received: from mail-qt1-x832.google.com ([2607:f8b0:4864:20::832])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1vL9Ad-00086x-Hz
 for grub-devel@gnu.org; Mon, 17 Nov 2025 19:02:09 -0500
Received: by mail-qt1-x832.google.com with SMTP id
 d75a77b69052e-4ed75832448so62321481cf.2
 for <grub-devel@gnu.org>; Mon, 17 Nov 2025 16:02:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1763424126;
 x=1764028926; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=BD4OL8dEIA0simI1I+9qiirPiwwYG2MSRlcCiA1Ni1Q=;
 b=Ul5cOnbs2/dmxP2okJD9wCy4Uvk7zOCqOKr/dh+EpENJF3b//xlbRn9OjQXcVfgwV3
 sCZnjjl0K89orKhx67AOCBcTt61WnFmj3DwShvf5WF6yfDC2+9V7QhIZEYMbaMLNqh8m
 S6eDZ5yhfdY3ZnS4qRnfHPdfqHzmXrU+L0B+IG2cgKShI1kteH+10WHQ0pVjGk+Ylorq
 O6kZBdqj8yMlZMrcGDiAH3PmLWDsHKTBo1beugAPLA7pPzgjP77iyxnZzirWm2MK0gMT
 nktUNH3pfchZ74NSMeYS9um9YMCwzX1sv636RaaxAbCPWPTh+vd9aofpUBWqLsU2n94y
 pzbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763424126; x=1764028926;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=BD4OL8dEIA0simI1I+9qiirPiwwYG2MSRlcCiA1Ni1Q=;
 b=uew/oelnbeX3KsUBjkUfkAcPbvMiH+m+KhtoUm39n1uc8KIX8+MDGjH/XUfJOoray1
 KhREJkvBeeK8Mm7o4FaUUxewLFzCQxzjtNO0uiSFA4SQmQpmLSlDmhRjh6BdFu8+CoHM
 Ac0ZJRafSw9SyiuhcromVQnrXyZ6DxbhXyHavO+NO6IHbvTEzmpTq9ct7LGc/yCIPTOb
 LLKDeM2o0L9guEfFpndQLjTzhX1qmvhXh0QkBk0ppnYLJ/a9/b3wVbONH8tAUO+z+BwV
 Klzj9A0RTa2H7oScZIxh4AfEsBGrGDXXiIW0WibSyIXmQLvn+dlFRV5DW7V2JVUHK7d1
 PDDw==
X-Gm-Message-State: AOJu0Yx7HQz8/V/okTKk6zsJhAcBGv3EwzcZZaVn6Yac4RR7jP3W/a32
 ZSpt6L7Ly4xjhFdDFYp2tbvvBxDZcL4Txq7tMu29p7pVoI/azZop5AfA2e09RLeq6wJ8f7FTAyN
 6J6Y=
X-Gm-Gg: ASbGnct0UX3Ksm21yPLj74CMlwT0xirIRzQG2l75Ru/rCEQRd0fpBoDkI4cztwmSOwg
 ZA9zB+eRpfV4LdTV1pDy9PzuH+RXrmM48TO0c371KjrompwsiKtnP3gKWSUtyhh22AW93ttOX/T
 M/SdB+tCD5MwW0SWdVBeuHsL5oF1yOBAsmIq4covc0RI2SXsv1NaVBwGad9L8/JyJS0Kj8cJ35o
 jI3bvVJcvmznU0QHWRZsuwF8VTZBt/DxB3UnAv7/WDUSoTJzhFbV5DRoa70QL6rSjHZiSfYAxkO
 MAbjE3MQIAW3gOZuMSKDzDRhxy6kEZigkfjTAnfQo76CTGbPMTGcCNOtwgqRoivWCrsYiz/e7FO
 V29UK/YRhEZhawByvuPqlyXpEtTxauq2yhyx+Exty5xIZ9mx0LgONbASBRsfLDGIMWzZkvJxtkW
 snq25W1qOLkG3Z+x6Ggw1o/fqr34HObOh85ODLoj2MuXOvVA==
X-Google-Smtp-Source: AGHT+IEuc+o+Of7TJjb7VRBry+gevZaoigfw9J3rwsZrvm50A2VHSK9jPD9hELz4TNyrySfb6PZkhg==
X-Received: by 2002:a05:622a:40e:b0:4ee:20ac:4d7e with SMTP id
 d75a77b69052e-4ee20ac50ccmr64655181cf.63.1763424125745; 
 Mon, 17 Nov 2025 16:02:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2.lan ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-4ee275abad5sm21446191cf.14.2025.11.17.16.02.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Nov 2025 16:02:05 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Andrew Hamilton <adhamilt@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH 0/5] Various doc fixes and test code explanation
Date: Mon, 17 Nov 2025 18:01:39 -0600
Message-Id: <cover.1763423880.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::832;
 envelope-from=development@efficientek.com; helo=mail-qt1-x832.google.com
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

UGF0Y2ggIzEgaXMgYSBzbWFsbCBzcGVsbGluZyBlcnJvciBvciB0eXBvIGFuZCBjb3VsZCBiZSBm
b2xkZWQgaW50byBwYXRjaAojMiwgb3Igc29tZSBvdGhlciBwYXRjaCBvZiB0cml2aWFsIHNwZWxs
aW5nIGZpeGVzLCBub3Qgc3VyZSB3aGljaCBpcwpwcmVmZXJyZWQuIFBhdGNoICMyIHdhcyBjcmVh
dGVkIHZpYSBhIGN1cnNvcnkgcmVhZCB0aHJvdWdoLiBUaGVyZSBhcmUKbW9yZSBpbXByb3ZtZW50
cyB0byBiZSBoYWQgYW5kIEkgdGhpbmsgc29tZSBwYXJ0cyB3aGVyZSBJIHdhcyB1bnN1cmUgb2YK
dGhlIG1lYW5pbmcuIFRoZSByZXN0IG9mIHRoZSBwYXRjaGVzIGFyZSBzZWxmLWV4cGxhbmF0b3J5
LgoKR2xlbm4KCkdsZW5uIFdhc2hidXJuICg1KToKICBtaXNjOiBGaXggc3BlbGxpbmcgbWlzdGFr
ZXMKICBkb2NzOiBGaXggc3BlbGxpbmcsIGdyYW1tYXRpY2FsIGFuZCB1c2FnZSBpc3N1ZXMgd2l0
aCBuZXcgUG9ydGluZwogICAgc2VjdGlvbgogIGRvY3M6IEFkZCBub3RlIGFuZCBleHBsYW5hdGlv
biB0aGF0IHRoZSBwcml2aWxlZ2VkIHVzZXIgaXMgcmVxdWlyZWQKICAgIGZvciBwcm9wZXJseSBy
dW5uaW5nIHRoZSB0ZXN0cwogIGRvY3M6IFJlb3JnYW5pemUgdGVzdCBzZWN0aW9uIGFuZCBhZGQg
c2VjdGlvbiBvbiB3cml0aW5nIHRlc3RzCiAgSU5TVEFMTDogTWFrZSBub3RlIHRoYXQgbGludXgg
a2VybmVsIDYuMTIueCBvciBlYXJsaWVyIGlzIG5lZWRlZAoKIElOU1RBTEwgICAgICAgICAgICAg
IHwgICA4ICsrLQogZG9jcy9ncnViLWRldi50ZXhpICAgfCAxNjggKysrKysrKysrKysrKysrKysr
KysrKysrKysrKy0tLS0tLS0tLS0tLS0tLQogZG9jcy9ncnViLnRleGkgICAgICAgfCAgIDIgKy0K
IHV0aWwvZ3J1Yi1ta3Jlc2N1ZS5jIHwgICAyICstCiA0IGZpbGVzIGNoYW5nZWQsIDExNiBpbnNl
cnRpb25zKCspLCA2NCBkZWxldGlvbnMoLSkKCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
