Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D856DC83F0C
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:27:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYnjj-0003nn-J8; Mon, 07 Jul 2025 11:26:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnG1-0000bu-1S
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:52 -0400
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnFy-0007fL-Ro
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:48 -0400
Received: by mail-wm1-x334.google.com with SMTP id
 5b1f17b1804b1-4538a2fc7ffso30458975e9.0
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900145; x=1752504945; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=0IA866Pipxi/7v5QhYqHwLKoMDOEV37xbunwBOS070o=;
 b=CnJMw/Un/3jXpWutRGE+TIweWNdyU8XfmOahBX8nr7tfbv8YZcaa0eWNEMW5KXghQy
 Xfnd8GOdlZwKUwOBBNdT1GM9l41Mn6s7LQ8TRifhAhJ8xH5AHQK9Sr6mdMlI+Wa7dd5E
 TrQUWfeW0otl+jt3w7+fgXjh62ECuhnrNRqc4A8gK2f2jYRyu4vUILmpt4aRO8PvixN/
 jmBwP6m+95F6ZCqAGqhooApZv65Uyh3EZdaI4KMyJVFJRVIVWCjE1o5vFlsWNnVeVbWi
 hx28mXXsgmqiBrG44273xZE87jOECNpBoJ6y4KwYd8v/VjlVEo+Goq97PJ8TvlaDB8Rc
 2f6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900145; x=1752504945;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=0IA866Pipxi/7v5QhYqHwLKoMDOEV37xbunwBOS070o=;
 b=EhSLxgW6ifb+ZvR+eJhccjxIdPrwSdHK+V+wnlIBf/PM777WLeWfxl6ZJcyXTlEDNg
 8to+bL0OwyXlmdybOI/2l7v5gSyId76RR/LPduCmVb1qnvw35lrvbC3+sw0Si/HXXeul
 XxBC9Xpn7yCrLh5yd0/Nw2FdoQ6WwfpnG5iky6LQJoIz4aUyt00Bz93zE7QDP2q4Z1i7
 xdIY882Ev+PPkZ812TEFYKfmyNNHkaLKM28dtJgowOiI107YPzgz+9fXvuPzHmPSOuHp
 ncEG9m+Fd5CIWYZvFwf5KWxM+31WwrX5wwt2BV/fpTwiXSaeB5IEaRFo/B63Dhvfd6O+
 tcCg==
X-Gm-Message-State: AOJu0YzXz26PrKlwta/jMQG/dyR0xV5iMWqi47txMgVZjKjOHthis/ml
 lOO4bFHlNC76eSW6VLnoeUXrVEmg936KqtSkdMssNKNkY9itXpgxhauaah8xAxtY
X-Gm-Gg: ASbGnct0tGgkBd4rYX3/q+a/Mn8fGr05APU5STdZvd7zaum6mFIQa7fIafMFAPJ4+R6
 XGEfdrmg3YzjszJdmVBQj0mVs8rmWLkUPUEs1BkIb8ZbFoTw2nXbnBO9JHML4wMcx0VaKkbl4s4
 ovLKuCE5NxTpX4jJtp0l64hkq0qF5lAdoBqxXFBnsl1d5nrmjL4c+L/yTxp+1EPix7NqgNgIJMS
 gbJWdjJg1sK2uOYbTMj3nZqGF8uBhLsnW4EvFLOqP1crIYB2CXFIcu9LVNyPxfZ03KGjzaj51/f
 fv3pMAje//LyCmOZpaQs+h9VOX+Pq1XK6TpboBSlvVeiOzlwQ/6aFLkynh+gpLIM7UEiG8h9jhF
 5e6rL79b/IBXt6HXV7hdnwXWBEQ==
X-Google-Smtp-Source: AGHT+IE/5uwDXTX1kuqrb+Wr4Aq7adnn8jv8irFbwHosubVUfPNFWh2B40vnIGxUgDop2IazKul9Rg==
X-Received: by 2002:a05:6000:2a86:b0:3b2:e0ad:758c with SMTP id
 ffacd0b85a97d-3b492584666mr7142989f8f.3.1751900144690; 
 Mon, 07 Jul 2025 07:55:44 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454b161f351sm116086725e9.4.2025.07.07.07.55.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:44 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 13/15] libgcrypt: Don't use 64-bit division on platforms
 where it's slow
Date: Mon,  7 Jul 2025 14:52:19 +0000
Message-ID: <20250707145318.97596-14-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::334;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x334.google.com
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

U2lnbmVkLW9mZi1ieTogVmxhZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0t
LQogLi4uL2xpYi9saWJnY3J5cHQtcGF0Y2hlcy8wN19kaXNhYmxlXzY0ZGl2LnBhdGNoICB8IDE1
ICsrKysrKysrKysrKysrKwogMSBmaWxlIGNoYW5nZWQsIDE1IGluc2VydGlvbnMoKykKIGNyZWF0
ZSBtb2RlIDEwMDY0NCBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzA3X2Rpc2FibGVf
NjRkaXYucGF0Y2gKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzA3X2Rpc2FibGVfNjRkaXYucGF0Y2ggYi9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVz
LzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKbmV3IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDAwMDAw
MDAwLi5iYjQ3YmRmYWIKLS0tIC9kZXYvbnVsbAorKysgYi9ncnViLWNvcmUvbGliL2xpYmdjcnlw
dC1wYXRjaGVzLzA3X2Rpc2FibGVfNjRkaXYucGF0Y2gKQEAgLTAsMCArMSwxNSBAQAorRG9uJ3Qg
dXNlIDY0LWJpdCBkaXZpc2lvbiBvbiBwbGF0Zm9ybXMgd2hlcmUgaXQncyBzbG93CisKK2RpZmYg
LS1naXQgYS9ncnViLWNvcmUvbGliL2xpYmdjcnlwdC9tcGkvbG9uZ2xvbmcuaCBiL2dydWItY29y
ZS9saWIvbGliZ2NyeXB0L21waS9sb25nbG9uZy5oCitpbmRleCAyMWJkMWE3ZWYuLjY3MjQ0ODcy
NCAxMDA2NDQKKy0tLSBhL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2xvbmdsb25n
LmgKKysrKyBiL2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvbXBpL2xvbmdsb25nLmgKK0BA
IC0xNzExLDcgKzE3MTEsNyBAQCB0eXBlZGVmIHVuc2lnbmVkIGludCBVVEl0eXBlIF9fYXR0cmli
dXRlX18gKChtb2RlIChUSSkpKTsKKyAgIH0gd2hpbGUgKDApCisgCisgLyogVXNlIGRvdWJsZSB3
b3JkIHR5cGUgaWYgYXZhaWxhYmxlLiAqLworLSNpZiAhZGVmaW5lZCAodWRpdl9xcm5uZCkgJiYg
ZGVmaW5lZCAoVURXdHlwZSkKKysjaWYgIWRlZmluZWQgKHVkaXZfcXJubmQpICYmIGRlZmluZWQg
KFVEV3R5cGUpICYmICFkZWZpbmVkKF9fYXJtX18pICYmICFkZWZpbmVkKF9fbWlwc19fKSAmJiAh
ZGVmaW5lZChfX3Bvd2VycGNfXykKKyAjICBkZWZpbmUgdWRpdl9xcm5uZChxLCByLCBuaCwgbmws
IGQpIFwKKyAgIGRvIHsJCQkJCQkJCQlcCisgICAgIFVXdHlwZSBfX2QgPSAoZCk7CQkJCQkJCVwK
LS0gCjIuNDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
