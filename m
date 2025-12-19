Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C3154D74962
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 14:26:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWbQK-0006HH-FX; Fri, 19 Dec 2025 09:25:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ2-0006Ce-5s
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:27 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbPz-00033C-82
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:20 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-477b91680f8so16025235e9.0
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 06:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1766154316; x=1766759116; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=xNSLGpMbUPOP/R0zjgHk+lburyW7N/MnMJ0EQcDD+FM=;
 b=RbNoTeN6/E119P4rnLbeGlY2FeIXdlT/zL4MY9arMKi8Y2Yl4JWTK+F5OaD+t5ErV1
 9WHJlKaMEsfZo/YsBpyBQnEptuC1mFlmjSDUbOASNhyWzHMihU1xc+Fv+g97RDdzKpvo
 fQB7uMKKxmJU1voOXQbv23ROOnocFz5uhTrHiCWVsZK+kmlOeHklXHwNR1QkzOGaNbPV
 RPuoNHVbOBljjr2DHOmcMEJ/cCCByi3wKgRR/m2VGwOa4264Jdd3Ft7mx2VuCLocLjXx
 JOwxuXs6l+bWfhrCQYIPYL/Q919ByV3yxiYv3tr7/aCNR/3PiTQ+ONQ1ek5oFN2A1B0c
 cmGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766154316; x=1766759116;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=xNSLGpMbUPOP/R0zjgHk+lburyW7N/MnMJ0EQcDD+FM=;
 b=J2sKs5YvWrohq5m7eWA2svFclZqZPGEeYVX7Q5MwQBpYPsCgkN6Bs+dqnRqDXp3Pdm
 UTDFpjKFVerYJtLQuvim4kr3agG1rnLD+4sqHlB7u5HSB1AxPwIOFbbic0F3z0RtKkFV
 OpXVFJsYUjJn7GR0ibdIgM0NSC9+UWEZS0advyTDuFon0eaG9gHna/aisyZpyV3coYKB
 KKX0XnptkuPhxkXoncY9rONC/n1eZ0cOrIaguVe/iqOoTnWNnHxRyXef4X8n7vQUOeSN
 MxVPoyMYmm48TPT9JyAHbMrClmKCuDShSltfs2JJdgL8d73i4Tm1n7k0rMvJTswy2cq+
 8HXA==
X-Gm-Message-State: AOJu0YyOSxCqgVFM3NpTqJ8JSX9rNOEOUEmj8yc2B2iqWhSAAheKIChf
 bOhJEmjaJkMQVbtKqzbGVrV7oBV+QeYqXF0lVL/4uzTBxQXCS28bW9YbVfKtiSKU6r1cda+xU8d
 uZXPr
X-Gm-Gg: AY/fxX7mOCkcLRQsUkeIZXf+MRdnXHUpUyDFRMGkZNnQX7xzv9EXzFjTZi8yiG2JiBI
 MfcKq9T/KAeu73mw/vwVGcdgxsShNFRih1C5/SH5ll1AyTRTI8X40DI2buMBfNbIcYA4nDHYELQ
 +s2BJ8I921h02a6G/wgB5pOwoMMi2DKHpyD4M0boaSz50aXnMYirbC6iKrer6FRjaOHhKX0HtAa
 4Fg/3CdkZ9VsLgd2fNrxn7wIj9X8hQTJQgni7KqdP1P65O/b6ibAovQrjqffWsuFb4BUQj9W2af
 X5J5Cn87dEkyfH/3Qwca9mmnKM4A7uuw8+rwYdA5VoCeHTsiuIQPx4xlyKKGS0hvtn5UKRj834q
 Umm5mZnU655B4TS3mzVF8mH0V0AufWyQV4W5FyaDDqOrw9lorInLhTauMMTI2q6elIE03TYpkTY
 6oQpWpqVU8hcHrc8giIL9G779wXjstJSeJKHmUcYpO
X-Google-Smtp-Source: AGHT+IG1gelb8aco746Z4nfSs0cLj3gt+mrvx8Ljgk4QzKA7MdrxcM/soSOYathHsb70HyYKRQQbIw==
X-Received: by 2002:a05:600c:6388:b0:477:639d:bca2 with SMTP id
 5b1f17b1804b1-47d1956ec01mr22477825e9.4.1766154315893; 
 Fri, 19 Dec 2025 06:25:15 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47be279c637sm93071735e9.11.2025.12.19.06.25.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Dec 2025 06:25:15 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v3 2/5] blsuki: fix position of DIR parameter in blscfg
 command summary
Date: Fri, 19 Dec 2025 16:25:00 +0200
Message-ID: <20251219142503.417995-3-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251219142503.417995-1-radoslav.kolev@suse.com>
References: <20251219142503.417995-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x330.google.com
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlIERJUiBwYXJhbWV0ZXIgaW4gdGhlIGV4YW1wbGUgc2hvdWxkIGJlIHNwZWNpZmllZCBhZnRl
ciB0aGUgLXB8LS1wYXRoIG9wdGlvbgppbnN0ZWFkIG9mIGFmdGVyIC1mfGZhbGxiYWNrLgoKU2ln
bmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgotLS0K
IGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5k
cy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCAzZTRmYTBiYjMu
LmMxMDdmNGJiMyAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisrKyBi
L2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTQ4MCw3ICsxNDgwLDcgQEAgc3RhdGlj
IGdydWJfZXh0Y21kX3QgdWtpX2NtZDsKIEdSVUJfTU9EX0lOSVQoYmxzdWtpKQogewogICBibHNf
Y21kID0gZ3J1Yl9yZWdpc3Rlcl9leHRjbWQgKCJibHNjZmciLCBncnViX2NtZF9ibHNjZmcsIDAs
Ci0JCQkJICBOXygiWy1wfC0tcGF0aF0gWy1mfC0tZW5hYmxlLWZhbGxiYWNrXSBESVIgWy1kfC0t
c2hvdy1kZWZhdWx0XSBbLW58LS1zaG93LW5vbi1kZWZhdWx0XSBbLWV8LS1lbnRyeV0gRklMRSIp
LAorCQkJCSAgTl8oIlstcHwtLXBhdGhdIERJUiBbLWZ8LS1lbmFibGUtZmFsbGJhY2tdIFstZHwt
LXNob3ctZGVmYXVsdF0gWy1ufC0tc2hvdy1ub24tZGVmYXVsdF0gWy1lfC0tZW50cnldIEZJTEUi
KSwKIAkJCQkgIE5fKCJJbXBvcnQgQm9vdCBMb2FkZXIgU3BlY2lmaWNhdGlvbiBzbmlwcGV0cy4i
KSwKIAkJCQkgIGJsc19vcHQpOwogI2lmZGVmIEdSVUJfTUFDSElORV9FRkkKLS0gCjIuNTEuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
