Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 683DAC25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 19:23:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7gh2-0000Rw-U6; Thu, 16 May 2024 15:23:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7gh0-0000Rj-TT
 for grub-devel@gnu.org; Thu, 16 May 2024 15:23:06 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1s7ggz-00050H-0I
 for grub-devel@gnu.org; Thu, 16 May 2024 15:23:06 -0400
Received: by mail-ed1-x536.google.com with SMTP id
 4fb4d7f45d1cf-5708d8beec6so3872531a12.0
 for <grub-devel@gnu.org>; Thu, 16 May 2024 12:23:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1715887383; x=1716492183; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=XCurGA8VkrDwwNO4dLns1lFyyXt6Nzwe5B9VcM5AQR8=;
 b=ejp8/Hv7ewhjHfhUamwLcXR8e5YlrookN2b2GHqQXBYSLQFXKT7WJwGgiVbmu/eXAh
 Cs7hKjnqslG89yGbJYnYRJSKwbOP7yaop0jzFlue+tMRUMKWsj6MDaPXMWayWgTEWiFR
 +ED1mM189W27yue3R2bNEYauWXCiFHUX7/IjGeIHT9JK8cF9O24WAmgCi5ptqKowPUvX
 9N2rEVjjR3LgWghZhzHOWPY6g5Cxyo21Fe7AcT7Po9xNHODYgF5/avXA83wEqBPGuWQF
 Lk4gTLVDJrmhC1JFekfqWMgQx7Fx+lQQraLMUVPjYzNWGmALtOu+iu+1dNzCdiKrHd1h
 U+QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715887383; x=1716492183;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=XCurGA8VkrDwwNO4dLns1lFyyXt6Nzwe5B9VcM5AQR8=;
 b=rw36J5EUSzYStVJnpYI5cb9UTCxvwGQtj28mM5kCRj/pws+jxHXNePEuduY+kc7kbc
 7xTC8HOwlSO3tOgCRwDMi+pBtvEwvJgH7YtTYZwOsk2/4sXbi22x+0894p/TvsAFr2Gw
 S37cVGpv6ir6e/maQL/nh3eeZ+VBbAuF/edeHo7FVX70stCcP3UDUKEWz6L8i3/DZD+2
 Rz34Z4P26OIh6i/HXMiRcuDqtbOMLZoQQANdr8V8PUxRgRdJuQipwQa8uDOYUbF3ZN0h
 CWyqnSAZjpjTVTlADtOdXjKl7gk124R+OEfFGcCApsufoE3bcQjvOBueriLrbxgzJsm9
 aQ1g==
X-Gm-Message-State: AOJu0YznZaMjoz4vgTuQfoWKmTBEu+xAK7uScfoogj5vFjdCAYBSyfU4
 fmGwffPusjUvi0CP1Fuozt1ZMRdRpVGd34ryxjskd62ehdXdHT2tvjNIKekQ
X-Google-Smtp-Source: AGHT+IE26yo8MAI5y7ykzdoL/uPndXBh/RqNpNV3MzRShyuYrhwINCIQY6+tH6CpBsnu1vyerzjikQ==
X-Received: by 2002:a17:906:3551:b0:a53:ed1b:f3ba with SMTP id
 a640c23a62f3a-a5a2d572c03mr1874712966b.28.1715887382625; 
 Thu, 16 May 2024 12:23:02 -0700 (PDT)
Received: from localhost ([5.253.206.60]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a5a179c823dsm1009136966b.100.2024.05.16.12.23.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 16 May 2024 12:23:02 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH] Add missing cast in compile-time byteswaps
Date: Thu, 16 May 2024 22:22:58 +0300
Message-Id: <20240516192258.4245-1-phcoder@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::536;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x536.google.com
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

V2l0aG91dCB0aGVtIDB4ODBMTCBpcyAzMi1iaXQgYnl0ZS1zd2FwcGVkIHRvIDB4ZmZmZmZmZmY4
MDAwMDAwMCBpbnN0ZWFkCm9mIGNvcnJlY3QgMHg4MDAwMDAwMAoKU2lnbmVkLW9mZi1ieTogVmxh
ZGltaXIgU2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogaW5jbHVkZS9ncnViL3R5
cGVzLmggfCA0ICsrLS0KIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRp
b25zKC0pCgpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3R5cGVzLmggYi9pbmNsdWRlL2dydWIv
dHlwZXMuaAppbmRleCAwNjQwNjZlMmUuLjQ1MDc5YmY2NSAxMDA2NDQKLS0tIGEvaW5jbHVkZS9n
cnViL3R5cGVzLmgKKysrIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKQEAgLTE5Niw4ICsxOTYsOCBA
QCBzdGF0aWMgaW5saW5lIGdydWJfdWludDE2X3QgZ3J1Yl9zd2FwX2J5dGVzMTYoZ3J1Yl91aW50
MTZfdCBfeCkKICAgIHJldHVybiAoZ3J1Yl91aW50MTZfdCkgKChfeCA8PCA4KSB8IChfeCA+PiA4
KSk7CiB9CiAKLSNkZWZpbmUgZ3J1Yl9zd2FwX2J5dGVzMTZfY29tcGlsZV90aW1lKHgpICgoKCh4
KSAmIDB4ZmYpIDw8IDgpIHwgKCgoeCkgJiAweGZmMDApID4+IDgpKQotI2RlZmluZSBncnViX3N3
YXBfYnl0ZXMzMl9jb21waWxlX3RpbWUoeCkgKCgoKHgpICYgMHhmZikgPDwgMjQpIHwgKCgoeCkg
JiAweGZmMDApIDw8IDgpIHwgKCgoeCkgJiAweGZmMDAwMCkgPj4gOCkgfCAoKCh4KSAmIDB4ZmYw
MDAwMDBVTCkgPj4gMjQpKQorI2RlZmluZSBncnViX3N3YXBfYnl0ZXMxNl9jb21waWxlX3RpbWUo
eCkgKChncnViX3VpbnQxNl90KSgoKCh4KSAmIDB4ZmYpIDw8IDgpIHwgKCgoeCkgJiAweGZmMDAp
ID4+IDgpKSkKKyNkZWZpbmUgZ3J1Yl9zd2FwX2J5dGVzMzJfY29tcGlsZV90aW1lKHgpICgoZ3J1
Yl91aW50MzJfdCkoKCgoeCkgJiAweGZmKSA8PCAyNCkgfCAoKCh4KSAmIDB4ZmYwMCkgPDwgOCkg
fCAoKCh4KSAmIDB4ZmYwMDAwKSA+PiA4KSB8ICgoKHgpICYgMHhmZjAwMDAwMFVMKSA+PiAyNCkp
KQogI2RlZmluZSBncnViX3N3YXBfYnl0ZXM2NF9jb21waWxlX3RpbWUoeCkJXAogKHsgXAogICAg
Z3J1Yl91aW50NjRfdCBfeCA9ICh4KTsgXAotLSAKMi4zOS4yCgoKX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1
Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dy
dWItZGV2ZWwK
