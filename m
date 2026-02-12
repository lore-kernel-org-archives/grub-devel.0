Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 42797EDF053
	for <grub-devel@archiver.kernel.org>; Thu, 12 Feb 2026 07:54:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vqRWh-0005Oa-RV; Thu, 12 Feb 2026 02:54:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vqRWf-0005NF-GO
 for grub-devel@gnu.org; Thu, 12 Feb 2026 02:54:13 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vqRWd-0006By-Vj
 for grub-devel@gnu.org; Thu, 12 Feb 2026 02:54:13 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-483487335c2so34137685e9.2
 for <grub-devel@gnu.org>; Wed, 11 Feb 2026 23:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1770882849; x=1771487649; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yQJl8Dl9Yznp6tQh9j6GCcCIOpzKmC/zcfoaQxhWSdY=;
 b=JRBGEeiiTjPI5NZBO12503dT7nXhBFzWCj2QVLzmYC9EvuF1ND2veyw84vAosr8Fco
 Cmy878gJTRYTghscE5Y0aGEQEtOrWEY0482By4i5FZ08Agp2a/WUPaq8D6z+jB8SfAXl
 U+slpU87dU/dWmYm/f0bp/6gHRUyXZPahJk12TmwzzoGOkVWhXud6/crX9AD4VR11wo7
 NPNSTaEcPeSvlaqT12G3WdzFenT4UeOFL61W5zPtcmFljLI3N1BOqR5Gkm8jnKEPNhIX
 VGQ/4DkdHcaT/aRYklWBCRvj9E6RhnUerSDJQKY0cDtGgTuXcPjqI5kG11p7QKMogEur
 Yo5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1770882849; x=1771487649;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=yQJl8Dl9Yznp6tQh9j6GCcCIOpzKmC/zcfoaQxhWSdY=;
 b=UoC1ilQRKjx2LRItS+9QhtPJO0+TJhIn5taUZW+FSqvWAxcNJPSLcCWvnaOqEUcuBo
 wpb4xtk/8B1Np8eCjcXLoqjvjarurpVjxh8vXkW7gNc6i6+WE0THu47cLLJ8q4Ri8PSo
 WSbATsHWy9+17+utZ07mJvbw9O2DGV7uXUm3hLej60UDgCk55rk8oMEfHwJGrXtCSN7T
 lu+R37yCeC2vmbnnsefoZcq4O6BI+4Hl/7yytjzWQWtYYEjcUJqKPMlh3O4zx7mRBdq2
 mnNBpKGEFGpEkTsxKCJjOBzhSxQxJK/x0M732Wt6XgFS1FU9yKT+NSkjsQLbU3aWc6Ad
 0Wjw==
X-Forwarded-Encrypted: i=1;
 AJvYcCXpQs+xirPuLe3IU5d3/B9Gum9CMg1ZgPhIdP+y3XQerg0qyPXN26H85zftOdlazGXKU/8oAQSgg8IL@gnu.org
X-Gm-Message-State: AOJu0Yx7tmddJ9COEEW/XFsTJ4abb5xFsaANGeZ/fA2J260oHgffqgq3
 tMz1vJPg2Q7ynwqhUOaG4kkMAOhsD8RRlvxj2Bpr7pyz0SOqg0RsubsXgGchXVd3Z6VaTpFwohq
 PKCDb
X-Gm-Gg: AZuq6aLVsM6quyw7nhckUsQcBzqQn3asTfNbISTR6HLi3wqgDN8T1meM05fvUaA6Dw8
 1WtPZVj8SmmntaUL6CwxfQUR+GZVjsq41Paey+vUG9oC7i0j3MmHQ5BdOzu0jGxt0aUWjdMJ/tu
 37LC3XZ3RMF7JMRoOJYlXwjOzPGVa/OLZRcdCmNLItKroUqV8ceOZ4BZAQnC+1SH7qzNBtCXFc4
 Pxn4w/ml32MMyA79mgAtoThbm1+Ra/3XsczVwdu1rXrSGXY2lf0wp3Ygdo3QWZw/Rev5aXoIc56
 q4a+95LOFFm78lsmkwiYQiiG6OWkNarXUgDrlPB3wJ/fm+CwBw2NmjHDxK2i6iA95yJV0AhLDc/
 60HR0+kf/LVDKOCdN6svhYPa88293iXfaa1eT7AkwtdbnaPPtv3ag8KDbmqg+L554kGycZ4DL3e
 dH2DkVPhzJSV99luxngtMX44pNPgM2OqrdwTl+PfNUEw==
X-Received: by 2002:a05:600c:450e:b0:483:612d:7a9a with SMTP id
 5b1f17b1804b1-4836560ef77mr23919915e9.0.1770882849510; 
 Wed, 11 Feb 2026 23:54:09 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4835dcfafcdsm153763795e9.9.2026.02.11.23.54.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 11 Feb 2026 23:54:09 -0800 (PST)
To: nvinson234@gmail.com
Subject: [PATCH] Fix build with glibc 2.43 after new ISO C23 changes
Date: Thu, 12 Feb 2026 09:46:24 +0200
Message-ID: <20260212075340.686878-1-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
References: <5d473776-e5dc-402e-8038-e395ae42821a@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x335.google.com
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, dkiper@net-space.pl,
 grub-devel@gnu.org, floppym@gentoo.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Rm9yIElTTyBDMjMsIHRoZSBmdW5jdGlvbnMgYnNlYXJjaCwgbWVtY2hyLCBzdHJjaHIsIHN0cnBi
cmssIHN0cnJjaHIsCnN0cnN0ciwgd2NzY2hyLCB3Y3NwYnJrLCB3Y3NyY2hyLCB3Y3NzdHIgYW5k
IHdtZW1jaHIgdGhhdCByZXR1cm4KcG9pbnRlcnMgaW50byB0aGVpciBpbnB1dCBhcnJheXMgbm93
IGhhdmUgZGVmaW5pdGlvbnMgYXMgbWFjcm9zIHRoYXQKcmV0dXJuIGEgcG9pbnRlciB0byBhIGNv
bnN0LXF1YWxpZmllZCB0eXBlIHdoZW4gdGhlIGlucHV0IGFyZ3VtZW50IGlzCmEgcG9pbnRlciB0
byBhIGNvbnN0LXF1YWxpZmllZCB0eXBlLgoKU2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYg
PHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgotLS0KIGdydWItY29yZS9vc2RlcC9saW51eC9vZnBh
dGguYyB8IDQgKystLQogdXRpbC9wcm9iZS5jICAgICAgICAgICAgICAgICAgIHwgNiArKystLS0K
IHV0aWwvcmVzb2x2ZS5jICAgICAgICAgICAgICAgICB8IDggKysrKy0tLS0KIDMgZmlsZXMgY2hh
bmdlZCwgOSBpbnNlcnRpb25zKCspLCA5IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9vc2RlcC9saW51eC9vZnBhdGguYyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGgu
YwppbmRleCAyNGE0ZDVjOGQuLmNiY2M0MzMyZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVw
L2xpbnV4L29mcGF0aC5jCisrKyBiL2dydWItY29yZS9vc2RlcC9saW51eC9vZnBhdGguYwpAQCAt
NDg4LDEzICs0ODgsMTMgQEAgY2hlY2tfaGJhX2lkZW50aWZpZXJzIChjb25zdCBjaGFyICpzeXNm
c19wYXRoLCBpbnQgKnZlbmRvciwgaW50ICpkZXZpY2VfaWQpCiBzdGF0aWMgdm9pZAogY2hlY2tf
c2FzIChjb25zdCBjaGFyICpzeXNmc19wYXRoLCBpbnQgKnRndCwgdW5zaWduZWQgbG9uZyBpbnQg
KnNhc19hZGRyZXNzKQogewotICBjaGFyICplZCA9IHN0cnN0ciAoc3lzZnNfcGF0aCwgImVuZF9k
ZXZpY2UiKTsKKyAgY2hhciAqZWQ7CiAgIGNoYXIgKnAsICpxLCAqcGF0aDsKICAgY2hhciBwaHlb
MjFdOwogICBpbnQgZmQ7CiAgIHNpemVfdCBwYXRoX3NpemU7CiAKLSAgaWYgKCFlZCkKKyAgaWYg
KCFzdHJzdHIoc3lzZnNfcGF0aCwgImVuZF9kZXZpY2UiKSkKICAgICByZXR1cm47CiAKICAgLyog
U0FTIGRldmljZXMgYXJlIGlkZW50aWZpZWQgdXNpbmcgZGlza0AkUEhZX0lEICovCmRpZmYgLS1n
aXQgYS91dGlsL3Byb2JlLmMgYi91dGlsL3Byb2JlLmMKaW5kZXggODFkOTFjZjU5Li5hOTE1OGQ2
NDAgMTAwNjQ0Ci0tLSBhL3V0aWwvcHJvYmUuYworKysgYi91dGlsL3Byb2JlLmMKQEAgLTcwLDcg
KzcwLDcgQEAgY2hhciAqCiBncnViX3V0aWxfZ3Vlc3NfYmlvc19kcml2ZSAoY29uc3QgY2hhciAq
b3JpZ19wYXRoKQogewogICBjaGFyICpjYW5vbjsKLSAgY2hhciAqcHRyOworICBjb25zdCBjaGFy
ICpwdHI7CiAgIGNhbm9uID0gZ3J1Yl9jYW5vbmljYWxpemVfZmlsZV9uYW1lIChvcmlnX3BhdGgp
OwogICBpZiAoIWNhbm9uKQogICAgIHJldHVybiBOVUxMOwpAQCAtOTksNyArOTksNyBAQCBjaGFy
ICoKIGdydWJfdXRpbF9ndWVzc19lZmlfZHJpdmUgKGNvbnN0IGNoYXIgKm9yaWdfcGF0aCkKIHsK
ICAgY2hhciAqY2Fub247Ci0gIGNoYXIgKnB0cjsKKyAgY29uc3QgY2hhciAqcHRyOwogICBjYW5v
biA9IGdydWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAob3JpZ19wYXRoKTsKICAgaWYgKCFjYW5v
bikKICAgICByZXR1cm4gTlVMTDsKQEAgLTEyOCw3ICsxMjgsNyBAQCBjaGFyICoKIGdydWJfdXRp
bF9ndWVzc19iYXJlbWV0YWxfZHJpdmUgKGNvbnN0IGNoYXIgKm9yaWdfcGF0aCkKIHsKICAgY2hh
ciAqY2Fub247Ci0gIGNoYXIgKnB0cjsKKyAgY29uc3QgY2hhciAqcHRyOwogICBjYW5vbiA9IGdy
dWJfY2Fub25pY2FsaXplX2ZpbGVfbmFtZSAob3JpZ19wYXRoKTsKICAgaWYgKCFjYW5vbikKICAg
ICByZXR1cm4gTlVMTDsKZGlmZiAtLWdpdCBhL3V0aWwvcmVzb2x2ZS5jIGIvdXRpbC9yZXNvbHZl
LmMKaW5kZXggYjZlMjYzMTJmLi41MzEwYTU1MjEgMTAwNjQ0Ci0tLSBhL3V0aWwvcmVzb2x2ZS5j
CisrKyBiL3V0aWwvcmVzb2x2ZS5jCkBAIC0xMzgsOCArMTM4LDggQEAgcmVhZF9kZXBfbGlzdCAo
RklMRSAqZnApCiBzdGF0aWMgY2hhciAqCiBnZXRfbW9kdWxlX25hbWUgKGNvbnN0IGNoYXIgKnN0
cikKIHsKLSAgY2hhciAqYmFzZTsKLSAgY2hhciAqZXh0OworICBjb25zdCBjaGFyICpiYXNlOwor
ICBjb25zdCBjaGFyICpleHQ7CiAKICAgYmFzZSA9IHN0cnJjaHIgKHN0ciwgJy8nKTsKICAgaWYg
KCEgYmFzZSkKQEAgLTE2NCw5ICsxNjQsOSBAQCBnZXRfbW9kdWxlX25hbWUgKGNvbnN0IGNoYXIg
KnN0cikKIHN0YXRpYyBjaGFyICoKIGdldF9tb2R1bGVfcGF0aCAoY29uc3QgY2hhciAqcHJlZml4
LCBjb25zdCBjaGFyICpzdHIpCiB7Ci0gIGNoYXIgKmRpcjsKKyAgY29uc3QgY2hhciAqZGlyOwog
ICBjaGFyICpiYXNlOwotICBjaGFyICpleHQ7CisgIGNvbnN0IGNoYXIgKmV4dDsKICAgY2hhciAq
cmV0OwogCiAgIGV4dCA9IHN0cnJjaHIgKHN0ciwgJy4nKTsKLS0gCjIuNTIuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
