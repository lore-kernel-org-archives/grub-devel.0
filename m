Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 659A5CCA470
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 03:24:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4WNX-00036K-C0; Thu, 02 Oct 2025 23:22:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNS-00034m-Ck
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:38 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNE-0008IG-8i
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:31 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3ecdf2b1751so1137606f8f.0
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 20:22:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759461737; x=1760066537; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7tHIvHYuAE+IJEqmAqe2K1chIdCyB35rNSR++23fDgU=;
 b=fA2PTuAG9Xyce6qMXwnp8jhdufuHSyqqMztGEXQtFpAHnMj4wTijiipMQG3VZ5vx0Q
 XwtWVnWBOwgYRuCVQAnnw5O/s4iVsxa6WBngHxYvM2skc5NGLMpHuGJ5sqRfuTfllYHU
 1lUPB3/G2Dks9sN68TYeZ1o/TTYqUt432Jiy2IhayddA+zo+ctOUky/bKrQiMgJY8n7E
 t9qZlx78khazaSjVDoNAQJXdXEWwVnw4M9V3nLlil/98Bvh+zSQdxueB/OgMPWm5T/a7
 0b9uwCqYKieTSvjYTo+cJmBc3a19+f1T9sv7UK12yGNLr/jX8VhqjPXgi1SLgZUbFSp5
 ZYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759461737; x=1760066537;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7tHIvHYuAE+IJEqmAqe2K1chIdCyB35rNSR++23fDgU=;
 b=OQWaAFeevKKWB9KiKfk1IR2Gomsu/K0Y6FVGRivY3y+idaFBWmDTElOHdUq7VXovXn
 KyK0H1GzcoyhyLDAkfKN+tKzrP1rnqE/stopv9F62h3ygQY3pmrW0nzW2twtpMFzhc/X
 QBKyn6IcY4aqPcCZ4b9lY4Ciutr1+QUQTIuap8vy6IK00Vd5u7FLBKRh7OmmHWTIJaiG
 O+pdfRC5Yj3VsNbGkG7+l10f7n4qEHkacKFGxQR7jxHJoT5zEqqZRab2aBoJptfxEZqT
 d9kcXXRtdFBhlbvI0U4x6z7IPN6rp/ms1oucghYqvBQ5Q2F+4X+mTN3rm0mjRPQ5DKBM
 Aw4w==
X-Gm-Message-State: AOJu0YzwhHKHcEhk4xdU6XzQKXI41TdHZnBmEtDT/Usgi8WDyD2MWw+E
 W5vjWXsFhErjWNj0pi1lrSQZRIzC+3/Jy2lc685xhn2LPcyVAlaUee1PkgzxMPOot6vKri1oyO2
 ZdLvT
X-Gm-Gg: ASbGncsa8GwOHvpv4sP5sswM7mPUfDH1G6hWZXgFGRuehq6d7yBDv4E4TwHGE+THYQA
 GHv7etvQUmFC+4IXx9sXfmXeuA4ryG+Vfh6kvb9ueDLaLOai76I8bqKCSM1Qv5GSVJQ8zPPDJdK
 BMp2Vl0Xt4lHSidodafEhpLQpJY3N1qPXv7A1PgB+9vQVBXvd21OffNPOiYSrEbLlK2W6fGq9ii
 RA9mC+BUN/vAoJXVdO0O15Wm+izdEt85lDXVL5KojnySXaI5uQRmyBdG4erNKg5TuKcYgO0NQKU
 OXckrlFNzu/ALkvHcbuq2YXYuIyH6q3Tcx7qeXZvbmyOY5BbidqqB26q9DjK5/lqTEkaJZ9c/Xy
 0vA/9r6M11GfGisxV99Mrk12x97bkjMuZM4DtKKHjdJCpLB5cgsiMgS85Kw8DHD8V8GDUXCwOzf
 lQ
X-Google-Smtp-Source: AGHT+IHqta3tJG2nFcRhGEWeM2wLDkke17x1vX2XQRgk7XyJgvu3C+g3973r6qddXw9BBFk4wDliXQ==
X-Received: by 2002:a05:6000:420e:b0:3ec:75c0:9cf5 with SMTP id
 ffacd0b85a97d-42567193348mr664505f8f.47.1759461736910; 
 Thu, 02 Oct 2025 20:22:16 -0700 (PDT)
Received: from localhost (111-240-142-105.dynamic-ip.hinet.net.
 [111.240.142.105]) by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-28e8d1d5cdesm35045235ad.112.2025.10.02.20.22.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 Oct 2025 20:22:16 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 2/7] tss2: Introduce grub_tcg2_cap_pcr()
Date: Fri,  3 Oct 2025 11:22:03 +0800
Message-ID: <20251003032208.16672-3-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251003032208.16672-1-glin@suse.com>
References: <20251003032208.16672-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBjb21taXQgaW50cm9kdWNlcyB0aGUgZGVmaW5pdGlvbiBvZiBncnViX3RjZzJfY2FwX3Bj
cigpLCBhIG5ldwpmdW5jdGlvbiBkZXNpZ25lZCB0byBlbmhhbmNlIHRoZSBzZWN1cml0eSBvZiBz
ZWFsZWQga2V5cy4gSXRzIHByaW1hcnkKcHVycG9zZSBpcyB0byAiY2FwIiBhIHNwZWNpZmljIFBD
UiBieSBleHRlbmRpbmcgaXQgd2l0aCBhbiBFVl9TRVBBUkFUT1IKZXZlbnQuIFRoaXMgYWN0aW9u
IGNyeXB0b2dyYXBoaWNhbGx5IGFsdGVycyB0aGUgUENSIHZhbHVlLCBtYWtpbmcgaXQKaW1wb3Nz
aWJsZSB0byB1bnNlYWwgYW55IGtleSB0aGF0IHdhcyBwcmV2aW91c2x5IHNlYWxlZCB0byB0aGUg
b3JpZ2luYWwKUENSIHN0YXRlLiBDb25zZXF1ZW50bHksIHRoZSBzZWFsZWQga2V5IHJlbWFpbnMg
cHJvdGVjdGVkIGFnYWluc3QKdW5hdXRob3JpemVkIHVuc2VhbGluZyBhdHRlbXB0cyB1bnRpbCB0
aGUgYXNzb2NpYXRlZCBQQ1JzIGFyZSByZXNldCB0bwp0aGVpciBpbml0aWFsIGNvbmZpZ3VyYXRp
b24sIHR5cGljYWxseSBvY2N1cnJpbmcgZHVyaW5nIGEgc3Vic2VxdWVudApzeXN0ZW0gYm9vdC4K
ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogU3Rl
ZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogU3VkaGFrYXIg
S3VwcHVzYW15IDxzdWRoYWthckBsaW51eC5pYm0uY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtp
cGVyIDxkYW5pZWwua2lwZXJAb3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvbGliL3RzczIvdGNn
Mi5oIHwgNSArKysrKwogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9saWIvdHNzMi90Y2cyLmggYi9ncnViLWNvcmUvbGliL3RzczIvdGNnMi5o
CmluZGV4IDNkMjYzNzNkZC4uYmEzZDExMjc4IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGliL3Rz
czIvdGNnMi5oCisrKyBiL2dydWItY29yZS9saWIvdHNzMi90Y2cyLmgKQEAgLTIzLDYgKzIzLDgg
QEAKICNpbmNsdWRlIDxncnViL2Vyci5oPgogI2luY2x1ZGUgPGdydWIvdHlwZXMuaD4KIAorI2Rl
ZmluZSBHUlVCX0VWX1NFUEFSQVRPUiAweDA0CisKIGV4dGVybiBncnViX2Vycl90CiBncnViX3Rj
ZzJfZ2V0X21heF9vdXRwdXRfc2l6ZSAoZ3J1Yl9zaXplX3QgKnNpemUpOwogCkBAIC0zMiw0ICsz
NCw3IEBAIGdydWJfdGNnMl9zdWJtaXRfY29tbWFuZCAoZ3J1Yl9zaXplX3QgaW5wdXRfc2l6ZSwK
IAkJCSAgZ3J1Yl9zaXplX3Qgb3V0cHV0X3NpemUsCiAJCQkgIGdydWJfdWludDhfdCAqb3V0cHV0
KTsKIAorZXh0ZXJuIGdydWJfZXJyX3QKK2dydWJfdGNnMl9jYXBfcGNyIChncnViX3VpbnQ4X3Qg
cGNyKTsKKwogI2VuZGlmIC8qICEgR1JVQl9UUE0yX1RDRzJfSEVBREVSICovCi0tIAoyLjUxLjAK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
