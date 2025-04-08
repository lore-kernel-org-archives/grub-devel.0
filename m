Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B029C369A2
	for <grub-devel@archiver.kernel.org>; Tue,  8 Apr 2025 13:18:38 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u28ph-0005DC-2P; Tue, 08 Apr 2025 09:17:42 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pX-0005CB-GT
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:32 -0400
Received: from mail-lf1-x134.google.com ([2a00:1450:4864:20::134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1u28pT-0007og-Tt
 for grub-devel@gnu.org; Tue, 08 Apr 2025 09:17:30 -0400
Received: by mail-lf1-x134.google.com with SMTP id
 2adb3069b0e04-549b116321aso6330259e87.3
 for <grub-devel@gnu.org>; Tue, 08 Apr 2025 06:17:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1744118246; x=1744723046; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=2qPz5mqz6O6U+rD/NWTVQGRI4jAugJfFHrkQerzIAYE=;
 b=igWf9NxfXSbkZSXsVufzpgcFJINZqVWuRRn8UVwQMdnFEVGDMw6yK9eFtTByrep3Pt
 OW5Mm6oHU+/s61Un+sneaPqPeAREPCCGQZEx6Aw70xrwtwd59s2xeGPNy6naJMF/kVHs
 ASI9ThpPqmsKenOEBUM7Rl09Uu1YcnKLZfZ/XGCfo8Tbe5qysh0ZGfG+xMccY+AckExt
 Bsfjak0W8s3VNPDYzdqBGv10VGMTAhG9vyvaqmrwjWHFJf2FhNrxMpH09jErvqnILGh6
 KBEp6/T4U9hoeR8lqkQXn2BxIEUFSprfcV3+kT90lYslwyuEpRSJAEsUQFqPsDIPlKcA
 PYcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1744118246; x=1744723046;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=2qPz5mqz6O6U+rD/NWTVQGRI4jAugJfFHrkQerzIAYE=;
 b=I/rgQPUhZrNM5TB7g9ss/Gdf7YJYPgCWK8AEW8453xHlCuI+MU546ZdzGYWPk+jHtV
 3a/XQ4lJI+3rS6Ot6lHJC9srgy4dMdnwiNmi8dhYB0D/odZ094fHmknRuevMIYutmWE1
 NJFz6AqvjKvsaSaHcXHweLMfRu5lVROSBNAEZ4vFdh4IeBr+OsaiCidM3HYwrvRojZXN
 tYNDdQMBRdfDHO1KSHIfWnqhs4fIe3rt29/NqExkT/TJqVB68ypZZ8xA4lSmGqFqO00i
 BzCvTPyJ98Z44NlcASmEp5ipNuuZyy/ENDDqyVYS55tTu6bz5WprtzLFVyjGi8QCGwI4
 eSCA==
X-Gm-Message-State: AOJu0YzQKLD/NH95AGXyqmXEvL4P1CWaKOkjGXR1HMLhhk4hpVUH+hiE
 FIv5fKkXN7OjH7iv2IpIxkUEXxIGJPEmD9grru5HaR4R9v0D7JiuuWVPJolG
X-Gm-Gg: ASbGncv38Vlq/pyTKF/ABa5kAtNGj7AyUWCcptW5srs3y+/mNX0IS5r1YVDteFV/tha
 oTDSUAUrboMrAayY1YJ2JYuTWEHrFwjpZFszt7lAxrgqU4DmdM1VSIZtC5U71VwFHuIrTm0TalI
 AVOUF2TGBdIWrdQuwJwUOOx96hBMI1RAuR+e0g5aKG3PGABvCrIaqX+HkbkxMlLUPU+V9CZb/8i
 Lto1rpMEjvhQrvO0O2SaA5Jd3jeF3+0ip8+FLqdU6+0NzzshI4KMQnZnBX+a8pV1nktkWXy/Hn9
 wMVFjUJwgs8o+Ma79qFp6yVAY/Otxpp/9PMYAgLUREYyw3vLNRVx0NYpCQM=
X-Google-Smtp-Source: AGHT+IHzRcTtVGn6DqCc+wlXZx0i7rTc1ic8rwtl6M2xz74VgXhizx6jwdGwU/CrT1rr8ofPfzZ/Jw==
X-Received: by 2002:a05:6512:6ce:b0:545:c7d:1791 with SMTP id
 2adb3069b0e04-54c227dc858mr5258015e87.43.1744118245547; 
 Tue, 08 Apr 2025 06:17:25 -0700 (PDT)
Received: from localhost (vds2213055.my-ihor.ru. [94.142.141.192])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54c1e5c0b78sm1510726e87.59.2025.04.08.06.17.25
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Apr 2025 06:17:25 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH v9 00/11] Update libgcrypt to 1.11
Date: Tue,  8 Apr 2025 16:13:05 +0300
Message-ID: <20250408131720.3294860-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::134;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x134.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyB1cGdyYWRlcyBsaWJnY3J5cHQgdG8gMS4xMS4KCkRpZmZl
cmVuY2VzIHRvIHZlcnNpb24gODoKCiogQWRkIGJhY2sgbWlzc2luZyBmaWxlCiogRml4IG1pcHMg
Y29tcGlsYXRpb24KKiBTaWxlbmNlIHRoZSB3YXJuaW5ncwoqIEVuYWJsZWQgYmxha2UgaGFzaGVz
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
