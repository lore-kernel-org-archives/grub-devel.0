Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 29574CFA466
	for <grub-devel@archiver.kernel.org>; Mon, 24 Nov 2025 09:40:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vNT3g-0007g5-Oa; Mon, 24 Nov 2025 04:40:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT3F-0007Wc-5b
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:12 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vNT39-00088G-KB
 for grub-devel@gnu.org; Mon, 24 Nov 2025 04:40:01 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-477563e28a3so27417325e9.1
 for <grub-devel@gnu.org>; Mon, 24 Nov 2025 01:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763977198; x=1764581998; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=v50NwyP280VU9yqxkjDXARfevqpL9rYiFxM+DHLB03o=;
 b=fBPJKEK2cu86VIE/t0uhbgGrOYspxXMpmOzELkjsU1K+QMPWrHorhdHm41b+xMdCep
 MkLnffYQuMAGDilerROjSDjrTkCaj1RAu6mnIS8NFeW0kRjsG35pZ6rF+CRz+hFPdU/R
 tAL7DKWzJnDH+2bSOAq11F/3TRMNkRHBZy3Hc/NRjayX/1t1MJIDCvzArmxm7qHF3daN
 idorv6Eo57SAWv1ZLOvH48Mdb6iSwnBphWeqjYYFUKpBtzWkzS5z2fiZE1qfuxwMlIZD
 Dei6NPxiA/EHJcNen73Hj9/aQaafIW13gX9www3c0mXwt5Ln7caH+QHR2YIcJQMmZizl
 +N/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763977198; x=1764581998;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=v50NwyP280VU9yqxkjDXARfevqpL9rYiFxM+DHLB03o=;
 b=byYSyWUqNQP8XPtLD62Uoqi9z5K/417XaxVg/5SqVEHPg8u3SnQw8+p09vFcyAzETt
 dywrj01nsGAfjfMd28tHkVFdwrkIyXdtPgQWY7PbMEXafqVHtdR0vGf1gTJno/MDu0M+
 oqE6+AiZ0LEKk8Ej/vfjtOcSfc55YFjhXnQz7Cx0huG5zVP4ag78TeQ/VwxTtf5ml25A
 tms6IO6a3RQQoyl5hCDAInwQb3MKIIz4Eyjj2o8YNsEny+oMYgRibc1eEW8gY/xzZdnz
 27bVwdawvShw4s5x9c+FfqUyfr86vEAdlC4tUcDTSJX6PFrpGgbCa1S9X3RcTSJ1ZXiV
 HDGQ==
X-Gm-Message-State: AOJu0Yy6fEkpZKWL8KmB6jn/mrhnt9rEgnG04Ch6N1dfpo9YoM4KbB+I
 Zra+uBk4lc9Jnqgo5xxrQTMpzl4EeeI4iDQNbJcrrdDrvqQuOINsonQHTStT2DGZEcgrPFoQl+e
 w9J0v
X-Gm-Gg: ASbGncugeMQ47xBEpthPCLWyBd8Abkt6EKgdnhp8eeb9E2MlsymcxfyZ50WQmZ2FUAg
 GrbCeLIjacH2Ep7m140l10Xy4zfAl4EuTXR/62Wvqysza/Osj50JkGvZ5x/n0Htk5WTvqaKIhiy
 fR4d+d8XrEVAd7C9TzmnRL0P3UiigJ4PgD2+hu/gYQ9P0Tx6HkNtbBkedycAKD7pRQrDb1xbKz5
 cuRY2PYbdVV2uhdtFJoyz3iy4KHZWyVz5lX4lfwMnuaUpptPfqw3uJ6GyP5nKSoPaC0u2/nensa
 m6XtwYph9JvYM55C2TiKdesIXX8WWpKC+b1t2zriz8WmKhrZBOnlXW2hOgbYQu9o3rZcexfT2q1
 X0KJO0l25dbwN9i9ZIkYOgvuSkhWcbRSRG3EF8TSjLm5hxqztljabSpkFeGd7cIT3JQmu6FBIBo
 ZbFWM91BHeW7E3uVPzFZEq9yG6gM+eu1j2uAPB65hJ
X-Google-Smtp-Source: AGHT+IFyeC0Znpa5z9Og1NSv7FywGoONpZG+P9/P8EnBdPwXAg1ORqvoE1lB2pvMAILS36UsuhgBjQ==
X-Received: by 2002:a05:600c:3ba7:b0:46e:59bd:f7e2 with SMTP id
 5b1f17b1804b1-477c05139c2mr140749595e9.11.1763977197815; 
 Mon, 24 Nov 2025 01:39:57 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-477a9dfd643sm142702435e9.14.2025.11.24.01.39.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Nov 2025 01:39:57 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v2 2/5] blsuki: fix blscfg command summary
Date: Mon, 24 Nov 2025 11:39:44 +0200
Message-ID: <20251124093947.4040532-3-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251124093947.4040532-1-radoslav.kolev@suse.com>
References: <20251124093947.4040532-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x329.google.com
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCA4ODM3ZTEx
YzkuLmNkZDhkY2MxZSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTQ3Niw3ICsxNDc2LDcgQEAgc3Rh
dGljIGdydWJfZXh0Y21kX3QgdWtpX2NtZDsKIEdSVUJfTU9EX0lOSVQoYmxzdWtpKQogewogICBi
bHNfY21kID0gZ3J1Yl9yZWdpc3Rlcl9leHRjbWQgKCJibHNjZmciLCBncnViX2NtZF9ibHNjZmcs
IDAsCi0JCQkJICBOXygiWy1wfC0tcGF0aF0gWy1mfC0tZW5hYmxlLWZhbGxiYWNrXSBESVIgWy1k
fC0tc2hvdy1kZWZhdWx0XSBbLW58LS1zaG93LW5vbi1kZWZhdWx0XSBbLWV8LS1lbnRyeV0gRklM
RSIpLAorCQkJCSAgTl8oIlstcHwtLXBhdGhdIERJUiBbLWZ8LS1lbmFibGUtZmFsbGJhY2tdIFst
ZHwtLXNob3ctZGVmYXVsdF0gWy1ufC0tc2hvdy1ub24tZGVmYXVsdF0gWy1lfC0tZW50cnldIEZJ
TEUiKSwKIAkJCQkgIE5fKCJJbXBvcnQgQm9vdCBMb2FkZXIgU3BlY2lmaWNhdGlvbiBzbmlwcGV0
cy4iKSwKIAkJCQkgIGJsc19vcHQpOwogI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKLS0gCjIuNTEu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
