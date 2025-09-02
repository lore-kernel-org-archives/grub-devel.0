Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5AF03CA0FFE
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:47:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKn8-0004Lk-1M; Tue, 02 Sep 2025 02:46:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmb-0003ve-5a
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:22 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmZ-0001GE-8C
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:20 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3d118d8fa91so610076f8f.1
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795577; x=1757400377; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=t+YVf3xKn4H3T17IWIs8TmXYCHIafIP49QkCP6CMfzk=;
 b=BP42Z5i1t+XQubTkvbq+5MMkRUt9laU5TH7CxyfknoOPb5oaK3nzZ54T0KjvkEL6CZ
 wZG3QIEVo6tOzM7y0lgZMk4fPKnN8VnhmVSaIANjGXMmYqmxvRYiDWlphXfn9Jg9OPoS
 YVMFAkFYhykC4CqyCW5sxD1RJbdBGSBUmkcUWrHk9GPoV5KRAI++rvCX70Cw4g3VlBSu
 AltQYxrWtvOwRX7rJn811LxuwIClKWfeg9z1f9yVYPLGhXavT5heZO/seAPnvhfr7Z7v
 NIZzoKW2GKxq0kbi/ibuMQ4REDaZWoJJmhQTDiwWqR3dCC+v0TpFK/obQmjduaprkRd/
 l7Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795577; x=1757400377;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=t+YVf3xKn4H3T17IWIs8TmXYCHIafIP49QkCP6CMfzk=;
 b=RcJGrxgKCgM2vHG2uid8wrPJ+lCJYOwoMyVE4afEmF3sHSoe5u2rGWGCTwntvQbl99
 Ff6veYrR1/yCx6oUVGs2QhUhpPvhySE3zXc8M+8dgdmkJbCL4WIijA4bbhMcJ5eUqQXb
 ZMDOcw4wp6BcXOymu1rutWxnn/CfHdgHr+xo+Tk09w3HIsrIsxJe69dYkpyWUymDY2eM
 uqpc0keNsFmv0zncmlSckB+lUa21BEoJtG34lGiiAXga6YQtFY//D4GWOmF/mQNbDigr
 hLQsNRngGKAbj1wJcKyo4z3mB0JODB3/sNsFle2AR9i5epNgTu3C/ww48l/02cCoeGrK
 5Ogg==
X-Gm-Message-State: AOJu0Yz/rKiGQA6fYXALmRJe9iwKEK8zS6hf+fZlBUftF6YsW5eFflly
 xUxGn4pAh/rsC+67fXXuAwdRpJNYn9V8gF75onUHPE9hWJ0nLFOZElHBkcE7ElCtKM6UISRzTOG
 w/mKp
X-Gm-Gg: ASbGncvecZRcRs7XPOG32rVzySlLu6u9W1KiPrVyaxWfOxVwhvms1hYw6PjPcXh0S0H
 4SALo8CvEwe1uotRdCFrrILEPfSBtg81fjMFaG9wGuQxQkQdnEEjCb/Ln1isE6MJARkjPYV/BbE
 VmwxoxHBGyrxasLiDp31H4ZoGXTSPnC2UgocspKmWJWFyeZS1wPFiQLcAuasGQrY8gp0X7pasMl
 QvZM5YOOIxu4dOSYkdS3ZLLxRCTjCdr/4JpEzacFIKJOF8lK5rJQ0FY+dWyQSNHs9B4WBjMLNWO
 KGQA2IDMxuwxjV7EXXYpR3DwYa/tOh+RE1kU2okcfbSjlVdEtuvYbSpACmp0qUppVOqSy36GeVs
 pocBzIkAfREvES4q35s1h/8tZDCxAucLc0bTJB1MOZ76Oe4/7wD1PIfzU0BJ6o2TLHReK99+3nU
 LfbJ7iR82ggdBn1Y4=
X-Google-Smtp-Source: AGHT+IFjwdOc2p/YUAGDF6iahUNivOiGyUEEyg+OU9FSrCFm+xbFGsi2C0MiK9N+E3KxNRLBvpyA0A==
X-Received: by 2002:a5d:64ee:0:b0:3d1:abf7:e1d3 with SMTP id
 ffacd0b85a97d-3d1b1aef463mr7439961f8f.20.1756795576994; 
 Mon, 01 Sep 2025 23:46:16 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d2e1a72fcca58-7722a090c77sm12377256b3a.0.2025.09.01.23.46.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:16 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 3/8] util/grub-editenv: add fs_envblk write helper
Date: Tue,  2 Sep 2025 14:45:59 +0800
Message-ID: <20250902064605.206895-4-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mchang@suse.com; helo=mail-wr1-x42d.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBhZGRzIHRoZSBmdW5jdGlvbiBmc19lbnZibGtfd3JpdGUgdG8gdXBkYXRlIHRo
ZSByZXNlcnZlZAplbnZpcm9ubWVudCBibG9jayBvbiBkaXNrLiBUaGUgaGVscGVyIHRha2VzIGFu
IGluIG1lbW9yeSBlbnZibGsgYnVmZmVyCmFuZCB3cml0ZXMgaXQgYmFjayB0byB0aGUgZGV2aWNl
IGF0IHRoZSBsb2NhdGlvbiBkZWZpbmVkIGJ5IHRoZQpmc19lbnZibGsgc3BlY2lmaWNhdGlvbi4g
SXQgcGVyZm9ybXMgc2l6ZSBjaGVja3MgYW5kIHVzZXMgZmlsZSBzeW5jIHRvCmVuc3VyZSB0aGF0
IHRoZSB1cGRhdGVkIGRhdGEgaXMgZmx1c2hlZC4KClRoZSBoZWxwZXIgaXMgYWxzbyBhZGRlZCBp
bnRvIHRoZSBmc19lbnZibGsgb3BzIHRhYmxlLCB0b2dldGhlciB3aXRoIHRoZQpvcGVuIGhlbHBl
ciBmcm9tIHRoZSBwcmV2aW91cyBwYXRjaC4gV2l0aCB0aGlzIGNoYW5nZSB0aGUgYmFzaWMgaW5w
dXQKYW5kIG91dHB1dCBwYXRoIGZvciBhbiBleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayBpcyBj
b21wbGV0ZS4gVGhlCmNob2ljZSBvZiB3aGljaCB2YXJpYWJsZXMgc2hvdWxkIGJlIHdyaXR0ZW4g
ZXh0ZXJuYWxseSB3aWxsIGJlIGhhbmRsZWQKYnkgbGF0ZXIgcGF0Y2hlcy4KClNpZ25lZC1vZmYt
Ynk6IE1pY2hhZWwgQ2hhbmcgPG1jaGFuZ0BzdXNlLmNvbT4KUmV2aWV3ZWQtYnk6IE5lYWwgR29t
cGEgPG5nb21wYTEzQGdtYWlsLmNvbT4KLS0tCiB1dGlsL2dydWItZWRpdGVudi5jIHwgMzcgKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDM2IGlu
c2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVu
di5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCA3YmM4NzJkYzcuLmEzMTlkMDFiNyAxMDA2
NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBA
IC0xMzMsMTEgKzEzMywxNCBAQCBzdHJ1Y3QgZnNfZW52YmxrX3NwZWMgewogfTsKIAogc3RhdGlj
IGdydWJfZW52YmxrX3QgZnNfZW52YmxrX29wZW4gKGdydWJfZW52YmxrX3QgZW52YmxrKTsKK3N0
YXRpYyB2b2lkIGZzX2VudmJsa193cml0ZSAoZ3J1Yl9lbnZibGtfdCBlbnZibGspOwogCiBzdHJ1
Y3QgZnNfZW52YmxrX29wcyB7CiAgIGdydWJfZW52YmxrX3QgKCpvcGVuKSAoZ3J1Yl9lbnZibGtf
dCk7CisgIHZvaWQgKCp3cml0ZSkgKGdydWJfZW52YmxrX3QpOwogfSBmc19lbnZibGtfb3BzID0g
ewotICAub3BlbiA9IGZzX2VudmJsa19vcGVuCisgIC5vcGVuID0gZnNfZW52YmxrX29wZW4sCisg
IC53cml0ZSA9IGZzX2VudmJsa193cml0ZQogfTsKIAogc3RydWN0IGZzX2VudmJsayB7CkBAIC0z
NTYsNiArMzU5LDM4IEBAIHdyaXRlX2VudmJsayAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl9lbnZi
bGtfdCBlbnZibGspCiAgIGZjbG9zZSAoZnApOwogfQogCitzdGF0aWMgdm9pZAorZnNfZW52Ymxr
X3dyaXRlIChncnViX2VudmJsa190IGVudmJsaykKK3sKKyAgRklMRSAqZnA7CisgIGNvbnN0IGNo
YXIgKmRldmljZTsKKyAgaW50IG9mZnNldCwgc2l6ZTsKKworICBpZiAoZW52YmxrID09IE5VTEwp
CisgICAgcmV0dXJuOworCisgIGRldmljZSA9IGZzX2VudmJsay0+ZGV2OworICBvZmZzZXQgPSBm
c19lbnZibGstPnNwZWMtPm9mZnNldDsKKyAgc2l6ZSA9IGZzX2VudmJsay0+c3BlYy0+c2l6ZTsK
KworICBpZiAoZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSA+IHNpemUpCisgICAgZ3J1Yl91dGls
X2Vycm9yICgiJXMiLCBfKCJlbnZpcm9ubWVudCBibG9jayB0b28gc21hbGwiKSk7CisKKyAgZnAg
PSBncnViX3V0aWxfZm9wZW4gKGRldmljZSwgInIrYiIpOworCisgIGlmICghIGZwKQorICAgIGdy
dWJfdXRpbF9lcnJvciAoXygiY2Fubm90IG9wZW4gYCVzJzogJXMiKSwgZGV2aWNlLCBzdHJlcnJv
ciAoZXJybm8pKTsKKworICBpZiAoZnNlZWsgKGZwLCBvZmZzZXQsIFNFRUtfU0VUKSA8IDApCisg
ICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgc2VlayBgJXMnOiAlcyIpLCBkZXZpY2UsIHN0
cmVycm9yIChlcnJubykpOworCisgIGlmIChmd3JpdGUgKGdydWJfZW52YmxrX2J1ZmZlciAoZW52
YmxrKSwgMSwgZ3J1Yl9lbnZibGtfc2l6ZSAoZW52YmxrKSwgZnApICE9IGdydWJfZW52YmxrX3Np
emUgKGVudmJsaykpCisgICAgZ3J1Yl91dGlsX2Vycm9yIChfKCJjYW5ub3Qgd3JpdGUgdG8gYCVz
JzogJXMiKSwgZGV2aWNlLCBzdHJlcnJvciAoZXJybm8pKTsKKworICBncnViX3V0aWxfZmlsZV9z
eW5jIChmcCk7CisgIGZjbG9zZSAoZnApOworfQorCiBzdGF0aWMgdm9pZAogc2V0X3ZhcmlhYmxl
cyAoY29uc3QgY2hhciAqbmFtZSwgaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIHsKLS0gCjIuNTAu
MQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
