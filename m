Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DC9A3C0650F
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 08:34:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxjgR-0002Gr-M3; Fri, 19 Apr 2024 04:33:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjff-0001Es-9m
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:32:36 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjfd-00048a-Ji
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:32:34 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-34a00533d08so1203577f8f.3
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 01:32:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713515552; x=1714120352; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7IoJb7exEuAzwJEmuClPX4YTAfw3hd6KlCpCabijb30=;
 b=KEjYc4STusfxSz0rRH+SPbUoTbDCfJfYaWnZGySlrzHxyiTecN3zIx/IVaNkxrTMkY
 HDojbnEOlDdD6J5LWusgZfGjgIojYuezF6H2eWNhVggFuYLAQj0HjzyTgQonE5QMqGPd
 //hgzVKLEHOOCjim4Kjfnp1xUXSw8izZ37wrBXNbmFJtUWIIiNu8pMcdkwN0YscXi68o
 cO3J5URq/Ov8mUn/xOWWqWZw1Tjwf3pXLsJDh0rFphxltpy0NE2Y1l5z9idEn0fCnXOV
 HwItxyZo9yjhHeChbm/VHKsjSjozdxrPa+U8TsWDPNMFt/3m2YFUOfQ/8m5BivxxZWtO
 0uDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713515552; x=1714120352;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=7IoJb7exEuAzwJEmuClPX4YTAfw3hd6KlCpCabijb30=;
 b=HwfW6Eyl542BUZECCmFH3LrIoT9ANqowMcds3F0QS6qmwvZIg6M+8fro6Vym8Yh9D4
 g8F6haGDl/T5oKD3+Fh5qjTSX5x2Gcgs336xAM4qDExbodYOW5Dm8YX0mFwGf5WncJbW
 QJAYjl/SBd3Dog3E9oOZOeiJjbZrBbPkC0G+kkPr5WbfkiEtDO8To3j/mM9zXd0kQDwD
 vhNSJaKZ28ZB3GeIQM7RpgnclFb9DOnchbX4phqt7/qFMVB4De/fCtyVMbgX5rzqVdAz
 oCe1rmIz6MMwzwfIapf0WFIQeamxyV+VTX23BPKHwlOG1BNi/G2BObv2Hez0yCO/HHLV
 V+6w==
X-Gm-Message-State: AOJu0Yy9afxOFUt21A8cxIjg0I/sN0pTUwO4WtPrIYEfeoPZ+ObNuQUh
 7BChNu3uHD89tS4OJIbdQE1xIgI+FeI4R1DtdZeSzl0+WDp0sMIfp/hrO19oX6dwGZ49be5OrIT
 d
X-Google-Smtp-Source: AGHT+IFOH0oRgVU+YnRqjpG7BkWSbXEWzKdD4Qt5xPSstfbskzQbXJnJel//O3qQuBsyCj+pfah/1g==
X-Received: by 2002:a5d:654e:0:b0:343:7228:f70f with SMTP id
 z14-20020a5d654e000000b003437228f70fmr1125980wrv.61.1713515551781; 
 Fri, 19 Apr 2024 01:32:31 -0700 (PDT)
Received: from localhost (111-240-132-174.dynamic-ip.hinet.net.
 [111.240.132.174]) by smtp.gmail.com with ESMTPSA id
 cs7-20020a056000088700b00346cdf48262sm3860715wrb.2.2024.04.19.01.32.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Apr 2024 01:32:31 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v12 17/20] cryptodisk: wipe out the cached keys from protectors
Date: Fri, 19 Apr 2024 16:31:01 +0800
Message-Id: <20240419083104.22350-18-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240419083104.22350-1-glin@suse.com>
References: <20240419083104.22350-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Fabian Vogt <fvogt@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QW4gYXR0YWNrZXIgbWF5IGluc2VydCBhIG1hbGljaW91cyBkaXNrIHdpdGggdGhlIHNhbWUgY3J5
cHRvIFVVSUQgYW5kCnRyaWNrIGdydWIyIHRvIG1vdW50IHRoZSBmYWtlIHJvb3QuIEV2ZW4gdGhv
dWdoIHRoZSBrZXkgZnJvbSB0aGUga2V5CnByb3RlY3RvciBmYWlscyB0byB1bmxvY2sgdGhlIGZh
a2Ugcm9vdCwgaXQncyBub3Qgd2lwZWQgb3V0IGNsZWFubHkgc28KdGhlIGF0dGFja2VyIGNvdWxk
IGR1bXAgdGhlIG1lbW9yeSB0byByZXRyaWV2ZSB0aGUgc2VjcmV0IGtleS4gVG8gZGVmZW5kCnN1
Y2ggYXR0YWNrLCB3aXBlIG91dCB0aGUgY2FjaGVkIGtleSB3aGVuIHdlIGRvbid0IG5lZWQgaXQu
CgpDYzogRmFiaWFuIFZvZ3QgPGZ2b2d0QHN1c2UuY29tPgpTaWduZWQtb2ZmLWJ5OiBHYXJ5IExp
biA8Z2xpbkBzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IFN0ZWZhbiBCZXJnZXIgPHN0ZWZhbmJAbGlu
dXguaWJtLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMgfCA2ICsrKysrLQog
MSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdp
dCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rp
c2suYwppbmRleCA4ZjAwZjIyYTguLjNiMTlmMmQyZCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rp
c2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTM0
OSw3ICsxMzQ5LDExIEBAIGdydWJfY3J5cHRvZGlza19jbGVhcl9rZXlfY2FjaGUgKHN0cnVjdCBn
cnViX2NyeXB0b21vdW50X2FyZ3MgKmNhcmdzKQogICAgIHJldHVybjsKIAogICBmb3IgKGkgPSAw
OyBjYXJncy0+cHJvdGVjdG9yc1tpXTsgaSsrKQotICAgIGdydWJfZnJlZSAoY2FyZ3MtPmtleV9j
YWNoZVtpXS5rZXkpOworICAgIHsKKyAgICAgIGlmIChjYXJncy0+a2V5X2NhY2hlW2ldLmtleSkK
KwlncnViX21lbXNldCAoY2FyZ3MtPmtleV9jYWNoZVtpXS5rZXksIDAsIGNhcmdzLT5rZXlfY2Fj
aGVbaV0ua2V5X2xlbik7CisgICAgICBncnViX2ZyZWUgKGNhcmdzLT5rZXlfY2FjaGVbaV0ua2V5
KTsKKyAgICB9CiAKICAgZ3J1Yl9mcmVlIChjYXJncy0+a2V5X2NhY2hlKTsKIH0KLS0gCjIuMzUu
MwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
