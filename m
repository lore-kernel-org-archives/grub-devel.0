Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9BEF6C369DC
	for <grub-devel@archiver.kernel.org>; Thu,  1 May 2025 20:35:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uAad9-0000bd-Sz; Thu, 01 May 2025 16:35:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAad7-0000We-US
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:37 -0400
Received: from mail-lf1-x12a.google.com ([2a00:1450:4864:20::12a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uAad6-00013w-4R
 for grub-devel@gnu.org; Thu, 01 May 2025 16:35:37 -0400
Received: by mail-lf1-x12a.google.com with SMTP id
 2adb3069b0e04-54b09cb06b0so1408428e87.1
 for <grub-devel@gnu.org>; Thu, 01 May 2025 13:35:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1746131734; x=1746736534; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=zyXlqoMYlizR2fchq8e/X6RtcqfoQecQQhiDCDvCIS8=;
 b=hrfQk5bQQmvnnfy5NB2PYt8z5VLdbYrZqHfmeFGvpiSOR0n0XacaLLGva+e6t/CPgX
 k64eEn3agqk9oMw4WeZ44i6MFX3G29kmo5b6/VqQXqEZjnLYX8a8lTusC1cY6k3m4bXw
 FtJGAF8McWhYNshj8uY1GL1r6oZs13nzrE5MpBKWY4LO6QrM2pvznUJ+2yZS9Mmnfo64
 sKNoSK5dz8c8h5a3Jkf7h129tOexe/v8JxGkcNeV3Bdn12+NrVFNVSBSSo8cPfl3c9ER
 LxkOCEQgnHd6BQvLUYKi91ibihK1IH8/VXz0QHSL1u32eQNG3RosusrQ8nF+Z7OBGp2A
 3JAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1746131734; x=1746736534;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=zyXlqoMYlizR2fchq8e/X6RtcqfoQecQQhiDCDvCIS8=;
 b=EGDi5rUK1HFMnBnaljcGCeOH++vDqt4RKEre6WujX6bUZE7FgoO+136EpTVk+yQYj4
 TX6F1OvoGVjWCTzMCsXGeTnO7r5ADM14LOixPelaPq0LIiJXAe3Ahb6bMXInma+7oEfv
 LUJVmXNA3q/4tHUSTrjN04zrT9wvcYRqdh7Mfmr4QFf+eJcIo0RoJxizFWP+F0PHU7dP
 hTOwAgdc8ovnTSTehVEJHUV9oPPQE9I5uD3TFw3vVO1pkY9SvvsAUniPQ5VH9rozdmSi
 ylWqqpQpNK5pB1Mt4ulax6j8/VdDxEK6Gws3iJL9zHBRHEVbqv1dw87KQgDkCp0R6jHv
 29Rg==
X-Gm-Message-State: AOJu0YzGqfUQzVTT/OUAzbaBUwwpWkoeahVz4vBba2IdCBPgm+cInPyk
 OP7st6bdF9JTnRDiOgqblr/Ex6Utw/HU36EVJuXsbUQwR5Gikzab3kOpTQ==
X-Gm-Gg: ASbGnctvV2cc94fKGG2MOV2N+DUc1L9xuRjzLLTo0mMDV5JaVRQtaTzEQVQuS6pKOLv
 TloulR/IUBNAc74kdb32wihOJnnNqzgRll7evx2XcO+oizpegXfdoSHks/LFcOMksnmR8HjKeh/
 gUHIjuS6HgQdalxBMUJ0nCjmDJ9sKsv581+zrlkWsR0V29Ldv0Pig3iU001Yff+mM5jh/Ck4K2K
 vRKUs60+FELURK7IPdQ5v/njDMwNxop8SS2mLWS6tf/36ur+7/lofrXHyixw5ON7mMuIugI8fbE
 fVreZ+jUp4nfP8+A6vUovULlR80krnrKv05j
X-Google-Smtp-Source: AGHT+IHhN0RBfFZVY88JDZKeDd8wFh7baUzRyODXV2pUaIwkOv02xh9uOg/BYqGnTXABeJLnVpF5/w==
X-Received: by 2002:a05:6512:3f22:b0:54e:8194:9a72 with SMTP id
 2adb3069b0e04-54eac20d826mr68815e87.28.1746131733837; 
 Thu, 01 May 2025 13:35:33 -0700 (PDT)
Received: from localhost ([178.176.231.137]) by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-54ea94f15ddsm184727e87.159.2025.05.01.13.35.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 01 May 2025 13:35:33 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH 1/3] Fix error when cross-compiling for windows from unix-like
 OS
Date: Thu,  1 May 2025 20:34:19 +0000
Message-ID: <20250501203527.725790-2-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250501203527.725790-1-phcoder@gmail.com>
References: <20250501203527.725790-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::12a;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x12a.google.com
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

SW4gdGhpcyBjYXNlIGV4ZWV4dCBkb2Vzbid0IG1hdGNoIHRoZSBleHBlY3RlZCB2YWx1ZSBieSBh
dXRvY29uZgphbmQgc28gdGVzdHMgZmFpbCBhcyBhdXRvY29uZiBsb29rcyBmb3IgY29tcGlsZWQg
YmluYXJpZXMgdW5kZXIKd3JvbmcgbmFtZS4KClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJp
bmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGNvbmZpZ3VyZS5hYyB8IDEyICsrKysrKysr
KysrKwogMSBmaWxlIGNoYW5nZWQsIDEyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9jb25m
aWd1cmUuYWMgYi9jb25maWd1cmUuYWMKaW5kZXggODNlM2RkZjkwLi5lOWM2YWQ4Y2MgMTAwNjQ0
Ci0tLSBhL2NvbmZpZ3VyZS5hYworKysgYi9jb25maWd1cmUuYWMKQEAgLTU3NSwxMiArNTc1LDIy
IEBAIHRtcF9DRkxBR1M9IiRDRkxBR1MiCiB0bXBfTERGTEFHUz0iJExERkxBR1MiCiB0bXBfQ1BQ
RkxBR1M9IiRDUFBGTEFHUyIKIHRtcF9MSUJTPSIkTElCUyIKK3RtcF9FWEVFWFQ9IiRFWEVFWFQi
Cit0bXBfYWNfZXhlZXh0PSIkYWNfZXhlZXh0IgogQ0M9IiRUQVJHRVRfQ0MiCiBDRkxBR1M9IiRU
QVJHRVRfQ0ZMQUdTIgogQ1BQRkxBR1M9IiRUQVJHRVRfQ1BQRkxBR1MiCiBMREZMQUdTPSIkVEFS
R0VUX0xERkxBR1MiCiBMSUJTPSIiCiAKK2Nhc2UgIiR0YXJnZXRfb3MiIGluCisgIGN5Z3dpbip8
bWluZ3czMip8bWluZ3c2NCopCQlUQVJHRVRfRVhFRVhUPS5leGUgOzsKKyAgKikJCQkJCVRBUkdF
VF9FWEVFWFQ9IDs7Citlc2FjCisKK0VYRUVYVD0iJFRBUkdFVF9FWEVFWFQiCithY19leGVleHQ9
IiRUQVJHRVRfRVhFRVhUIgorCiBpZiB0ZXN0ICJ4JHRhcmdldF9tMzIiID0geDE7IHRoZW4KICAg
IyBGb3JjZSAzMi1iaXQgbW9kZS4KICAgVEFSR0VUX0NGTEFHUz0iJFRBUkdFVF9DRkxBR1MgLW0z
MiIKQEAgLTE2MTgsNiArMTYyOCw4IEBAIENGTEFHUz0iJHRtcF9DRkxBR1MiCiBDUFBGTEFHUz0i
JHRtcF9DUFBGTEFHUyIKIExERkxBR1M9IiR0bXBfTERGTEFHUyIKIExJQlM9IiR0bXBfTElCUyIK
K0VYRUVYVD0iJHRtcF9FWEVFWFQiCithY19leGVleHQ9IiR0bXBfYWNfZXhlZXh0IgogCiAjCiAj
IENoZWNrIGZvciBvcHRpb25zLgotLSAKMi40OS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZl
bEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2
ZWwK
