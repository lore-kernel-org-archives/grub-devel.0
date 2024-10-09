Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CBB81CED62A
	for <grub-devel@archiver.kernel.org>; Wed,  9 Oct 2024 08:18:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syRt0-0000F7-GZ; Wed, 09 Oct 2024 04:17:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsx-0000Ak-Bn
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:31 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsu-00078x-02
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:31 -0400
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 19B1F40643
 for <grub-devel@gnu.org>; Wed,  9 Oct 2024 08:17:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728461828;
 bh=YZbiQTluoMg9DNmhQy81pb/Ccw/2Z+UrkOPp33YXouM=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=dXDbcja/ojROI78OEbdOrsE280mR9NDCqyhNbvI5FIWmr+9R4AWA/wA4YfqqhnuGD
 OV5z8O+VOIF1yclmyiVx7efFsYbZ5LlkkUSyWtSJbizRbBFXAMf/0BL6/zBEA735IO
 ic7BO4pBZ0UuD8a7ccrWbkGSXKARVJAfjYTWLPbWwzw+aPc/7iNDfem8dCvTAnRcop
 o1InyzNU23puf7WTM34zjSyhCUDbnRshtjY2cZRsxZUAeVZZS3tfIKO8cnuZWDOYQQ
 xtIjq7+3UB9E/FDhhUiDpxVGCK4AMJk6ox1RiRYYL6blvk+LQn/Osvc2MvPcLBcBB8
 rUM8wIVCU9L+w==
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-42cb857fc7dso56164625e9.0
 for <grub-devel@gnu.org>; Wed, 09 Oct 2024 01:17:08 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728461812; x=1729066612;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=YZbiQTluoMg9DNmhQy81pb/Ccw/2Z+UrkOPp33YXouM=;
 b=w2tYMHsIe/VX9UDGILKybgShNzcL34Xa2xuEgk1pKGRjBkq3Xt1kCPgGiCnzjqWJ4i
 J/RvFZHb2VJ6cchiVXGiKjjn50tKDD70l8L4R9OjPb9RWLOObWTVDw5Sgb15VHnsvIF8
 HRLX5N+yVG7GCdirBkQSURVD+sVyYMFCj0+cTxmpKFuJ9jVSRc13JSQP2EDkLfyizrr6
 qRST04CEal5cYRaWoHO+c1NV15NAuHm91ONQ6goBZryIXsK0bxXWswXfJjuH/DuAoYeu
 43r7N34pYkl1SABk06A2lxgfCLzuprSWjOJrM+J0aaUVOQT9G0D2hSd0FzL4gGdX6XAV
 1CUg==
X-Gm-Message-State: AOJu0YzwEEgaYEHf2Y47q9EOzaOAN45HvWwxfOtHw9ai6D7fbrqpaGP3
 J8IMotxQDK3oI23u19VjgSCyaLsiHaABZOSRNLVY7SdvrhNQmhVtka7EYF+uPzhORm8UBKdChM1
 ruAtICj+dtMf3EGRtXwDiplLcH0eJtw599yz68sAOvmh1rCcP+AVpuZAj0lMx6szqOsPjqRl2
X-Received: by 2002:a05:600c:4ec7:b0:42c:b7f9:4bbd with SMTP id
 5b1f17b1804b1-430d59b780amr11583255e9.26.1728461812501; 
 Wed, 09 Oct 2024 01:16:52 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFHbYugCzCVQewnfHJH6XBSbNZNh27jWlQLYKq/51A8MJcCBFzF6VeZgVGriqyFecPB+rRgag==
X-Received: by 2002:a05:600c:4ec7:b0:42c:b7f9:4bbd with SMTP id
 5b1f17b1804b1-430d59b780amr11583095e9.26.1728461812117; 
 Wed, 09 Oct 2024 01:16:52 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4304efc2b1bsm31561045e9.1.2024.10.09.01.16.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Oct 2024 01:16:51 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Mate Kukri <mate.kukri@canonical.com>, Peter Jones <pjones@redhat.com>,
 Robbie Harwood <rharwood@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>
Subject: [PATCH v8 06/10] nx: set page permissions for loaded modules.
Date: Wed,  9 Oct 2024 09:16:41 +0100
Message-Id: <20241009081645.27489-7-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241009081645.27489-1-mate.kukri@canonical.com>
References: <20241009081645.27489-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.151,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

Rm9yIE5YLCB3ZSBuZWVkIHRvIHNldCB3cml0ZSBhbmQgZXhlY3V0YWJsZSBwZXJtaXNzaW9ucyBv
biB0aGUgc2VjdGlvbnMKb2YgR1JVQiBtb2R1bGVzIHdoZW4gd2UgbG9hZCB0aGVtLgoKQWxsIGFs
bG9jYXRhYmxlIHNlY3Rpb25zIGFyZSBtYXJrZWQgcmVhZGFibGUuIEluIGFkZGl0aW9uLAotIFNI
Rl9XUklURSBzZWN0aW9ucyBhcmUgbWFya2VkIGFzIHdyaXRhYmxlLAotIGFuZCBTSEZfRVhFQ0lO
U1RSIHNlY3Rpb25zIGFyZSBtYXJrZWQgYXMgZXhlY3V0YWJsZS4KCldoZXJlIHJlbGV2YW50IGZv
ciB0aGUgcGxhZm9ybSwgdGhlIHRyYW1wIGFuZCBHT1QgYXJlYXMgYXJlIG1hcmtlZApub24td3Jp
dGFibGUuCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+ClNp
Z25lZC1vZmYtYnk6IFJvYmJpZSBIYXJ3b29kIDxyaGFyd29vZEByZWRoYXQuY29tPgpTaWduZWQt
b2ZmLWJ5OiBMYXN6bG8gRXJzZWsgPGxlcnNla0ByZWRoYXQuY29tPgpTaWduZWQtb2ZmLWJ5OiBK
YW4gU2V0amUtRWlsZXJzIDxqYW4uc2V0amVlaWxlcnNAb3JhY2xlLmNvbT4KU2lnbmVkLW9mZi1i
eTogTWF0ZSBLdWtyaSA8bWF0ZS5rdWtyaUBjYW5vbmljYWwuY29tPgotLS0KIGdydWItY29yZS9r
ZXJuL2RsLmMgfCA5MSArKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
Ky0KIDEgZmlsZSBjaGFuZ2VkLCA5MCBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2tlcm4vZGwuYyBiL2dydWItY29yZS9rZXJuL2RsLmMKaW5kZXgg
NWRjMTVmMDcwLi5iZTFlZjU0NzYgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2RsLmMKKysr
IGIvZ3J1Yi1jb3JlL2tlcm4vZGwuYwpAQCAtNjI3LDYgKzYyNyw5NCBAQCBncnViX2RsX3JlbG9j
YXRlX3N5bWJvbHMgKGdydWJfZGxfdCBtb2QsIHZvaWQgKmVoZHIpCiAgIHJldHVybiBHUlVCX0VS
Ul9OT05FOwogfQogCisvKiBPbmx5IGRlZmluZSB0aGlzIG9uIEVGSSB0byBzYXZlIHNwYWNlIGlu
IGNvcmUgKi8KKyNpZmRlZiBHUlVCX01BQ0hJTkVfRUZJCitzdGF0aWMgZ3J1Yl9lcnJfdAorZ3J1
Yl9kbF9zZXRfbWVtX2F0dHJzIChncnViX2RsX3QgbW9kLCB2b2lkICplaGRyKQoreworICB1bnNp
Z25lZCBpOworICBjb25zdCBFbGZfU2hkciAqczsKKyAgY29uc3QgRWxmX0VoZHIgKmUgPSBlaGRy
OworICBncnViX2Vycl90IGVycjsKKyNpZiAhZGVmaW5lZCAoX19pMzg2X18pICYmICFkZWZpbmVk
IChfX3g4Nl82NF9fKSAmJiAhZGVmaW5lZChfX3Jpc2N2KSAmJiBcCisgICFkZWZpbmVkIChfX2xv
b25nYXJjaF9fKQorICBncnViX3NpemVfdCBhcmNoX2FkZHJhbGlnbiA9IEdSVUJfRExfQUxJR047
CisgIGdydWJfYWRkcl90IHRnYWRkcjsKKyAgZ3J1Yl9zaXplX3QgdGdzejsKKyNlbmRpZgorCisg
IGZvciAoaSA9IDAsIHMgPSAoY29uc3QgRWxmX1NoZHIgKikgKChjb25zdCBjaGFyICopIGUgKyBl
LT5lX3Nob2ZmKTsKKyAgICAgICBpIDwgZS0+ZV9zaG51bTsKKyAgICAgICBpKyssIHMgPSAoY29u
c3QgRWxmX1NoZHIgKikgKChjb25zdCBjaGFyICopIHMgKyBlLT5lX3NoZW50c2l6ZSkpCisgICAg
eworICAgICAgZ3J1Yl9kbF9zZWdtZW50X3Qgc2VnOworICAgICAgZ3J1Yl91aW50NjRfdCBzZXRf
YXR0cnMgPSBHUlVCX01FTV9BVFRSX1I7CisgICAgICBncnViX3VpbnQ2NF90IGNsZWFyX2F0dHJz
ID0gR1JVQl9NRU1fQVRUUl9XIHwgR1JVQl9NRU1fQVRUUl9YOworCisgICAgICBmb3IgKHNlZyA9
IG1vZC0+c2VnbWVudDsgc2VnOyBzZWcgPSBzZWctPm5leHQpCisgICAgICAJLyogRG9lcyB0aGlz
IEVMRiBzZWN0aW9uJ3MgaW5kZXggbWF0Y2ggR1JVQiBETCBzZWdtZW50PyAqLworCWlmIChzZWct
PnNlY3Rpb24gPT0gcy0+c2hfaW5mbykKKwkgIGJyZWFrOworCisgICAgICAvKiBObyBHUlVCIERM
IHNlZ21lbnQgZm91bmQgZm9yIHRoaXMgRUxGIHNlY3Rpb24sIHNraXAgaXQgKi8KKyAgICAgIGlm
ICghc2VnKQorCWNvbnRpbnVlOworCisgICAgICBpZiAoc2VnLT5zaXplID09IDAgfHwgIShzLT5z
aF9mbGFncyAmIFNIRl9BTExPQykpCisJY29udGludWU7CisKKyAgICAgIGlmIChzLT5zaF9mbGFn
cyAmIFNIRl9XUklURSkKKwl7CisJICBzZXRfYXR0cnMgfD0gR1JVQl9NRU1fQVRUUl9XOworCSAg
Y2xlYXJfYXR0cnMgJj0gfkdSVUJfTUVNX0FUVFJfVzsKKwl9CisKKyAgICAgIGlmIChzLT5zaF9m
bGFncyAmIFNIRl9FWEVDSU5TVFIpCisJeworCSAgc2V0X2F0dHJzIHw9IEdSVUJfTUVNX0FUVFJf
WDsKKwkgIGNsZWFyX2F0dHJzICY9IH5HUlVCX01FTV9BVFRSX1g7CisJfQorCisgICAgICBlcnIg
PSBncnViX3VwZGF0ZV9tZW1fYXR0cnMgKChncnViX2FkZHJfdCkgc2VnLT5hZGRyLCBzZWctPnNp
emUsCisJCQkJICAgc2V0X2F0dHJzLCBjbGVhcl9hdHRycyk7CisgICAgICBpZiAoZXJyICE9IEdS
VUJfRVJSX05PTkUpCisJcmV0dXJuIGVycjsKKyAgICB9CisKKyNpZiAhZGVmaW5lZCAoX19pMzg2
X18pICYmICFkZWZpbmVkIChfX3g4Nl82NF9fKSAmJiAhZGVmaW5lZChfX3Jpc2N2KSAmJiBcCisg
ICFkZWZpbmVkIChfX2xvb25nYXJjaF9fKQorICB0Z2FkZHIgPSBncnViX21pbiAoKGdydWJfYWRk
cl90KSBtb2QtPnRyYW1wLCAoZ3J1Yl9hZGRyX3QpIG1vZC0+Z290KTsKKyAgdGdzeiA9IGdydWJf
bWF4ICgoZ3J1Yl9hZGRyX3QpIG1vZC0+dHJhbXBwdHIsIChncnViX2FkZHJfdCkgbW9kLT5nb3Rw
dHIpIC0gdGdhZGRyOworCisgIGlmICh0Z3N6KQorICAgIHsKKyAgICAgIHRnc3ogPSBBTElHTl9V
UCAodGdzeiwgYXJjaF9hZGRyYWxpZ24pOworCisgICAgICBpZiAodGdhZGRyIDwgKGdydWJfYWRk
cl90KSBtb2QtPmJhc2UgfHwKKwkgIHRnc3ogPiAoZ3J1Yl9hZGRyX3QpIC0xIC0gdGdhZGRyIHx8
CisJICB0Z2FkZHIgKyB0Z3N6ID4gKGdydWJfYWRkcl90KSBtb2QtPmJhc2UgKyBtb2QtPnN6KQor
CXJldHVybiBncnViX2Vycm9yIChHUlVCX0VSUl9CVUcsCisJCQkgICAiQlVHOiB0cnlpbmcgdG8g
cHJvdGVjdCBwYWdlcyBvdXRzaWRlIG9mIG1vZHVsZSAiCisJCQkgICAiYWxsb2NhdGlvbiAoXCIl
c1wiKTogbW9kdWxlIGJhc2UgJXAsIHNpemUgMHglIgorCQkJICAgUFJJeEdSVUJfU0laRSAiOyB0
cmFtcC9HT1QgYmFzZSAweCUiIFBSSXhHUlVCX0FERFIKKwkJCSAgICIsIHNpemUgMHglIiBQUkl4
R1JVQl9TSVpFLAorCQkJICAgbW9kLT5uYW1lLCBtb2QtPmJhc2UsIG1vZC0+c3osIHRnYWRkciwg
dGdzeik7CisgICAgICBlcnIgPSBncnViX3VwZGF0ZV9tZW1fYXR0cnMgKHRnYWRkciwgdGdzeiwg
R1JVQl9NRU1fQVRUUl9SIHwgR1JVQl9NRU1fQVRUUl9YLCBHUlVCX01FTV9BVFRSX1cpOworICAg
ICAgaWYgKGVyciAhPSBHUlVCX0VSUl9OT05FKQorCXJldHVybiBlcnI7CisgICAgfQorI2VuZGlm
CisKKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9CisjZWxzZQorc3RhdGljIGdydWJfZXJyX3QK
K2dydWJfZGxfc2V0X21lbV9hdHRycyAoZ3J1Yl9kbF90IG1vZCwgdm9pZCAqZWhkcikKK3sKKyAg
cmV0dXJuIEdSVUJfRVJSX05PTkU7Cit9CisjZW5kaWYKKwogLyogTG9hZCBhIG1vZHVsZSBmcm9t
IGNvcmUgbWVtb3J5LiAgKi8KIGdydWJfZGxfdAogZ3J1Yl9kbF9sb2FkX2NvcmVfbm9pbml0ICh2
b2lkICphZGRyLCBncnViX3NpemVfdCBzaXplKQpAQCAtNjczLDcgKzc2MSw4IEBAIGdydWJfZGxf
bG9hZF9jb3JlX25vaW5pdCAodm9pZCAqYWRkciwgZ3J1Yl9zaXplX3Qgc2l6ZSkKICAgICAgIHx8
IGdydWJfZGxfcmVzb2x2ZV9kZXBlbmRlbmNpZXMgKG1vZCwgZSkKICAgICAgIHx8IGdydWJfZGxf
bG9hZF9zZWdtZW50cyAobW9kLCBlKQogICAgICAgfHwgZ3J1Yl9kbF9yZXNvbHZlX3N5bWJvbHMg
KG1vZCwgZSkKLSAgICAgIHx8IGdydWJfZGxfcmVsb2NhdGVfc3ltYm9scyAobW9kLCBlKSkKKyAg
ICAgIHx8IGdydWJfZGxfcmVsb2NhdGVfc3ltYm9scyAobW9kLCBlKQorICAgICAgfHwgZ3J1Yl9k
bF9zZXRfbWVtX2F0dHJzIChtb2QsIGUpKQogICAgIHsKICAgICAgIG1vZC0+ZmluaSA9IDA7CiAg
ICAgICBncnViX2RsX3VubG9hZCAobW9kKTsKLS0gCjIuMzkuMgoKCl9fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0Ckdy
dWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCg==
