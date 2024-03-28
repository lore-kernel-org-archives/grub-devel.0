Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 63BA8C54E67
	for <grub-devel@archiver.kernel.org>; Thu, 28 Mar 2024 15:11:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rprP7-0007YW-U2; Thu, 28 Mar 2024 11:10:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprP6-0007Y3-1J
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:10:56 -0400
Received: from mail-qt1-x835.google.com ([2607:f8b0:4864:20::835])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ross.lagerwall@cloud.com>)
 id 1rprP3-0002Y4-D6
 for grub-devel@gnu.org; Thu, 28 Mar 2024 11:10:55 -0400
Received: by mail-qt1-x835.google.com with SMTP id
 d75a77b69052e-430c4d0408eso5919801cf.3
 for <grub-devel@gnu.org>; Thu, 28 Mar 2024 08:10:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=citrix.com; s=google; t=1711638651; x=1712243451; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=D7ZTVrLp8nqWSOYziUzeIG369jCymeRAwqlJzMSZjtw=;
 b=Vkpx25HZ8I1lJNpfARJDz87b9htRurwSK+FlzS/3e/BZEhUSksia2L7Bp8vLdaKqyO
 LCHy+8yMRW1Vf/jb8taAIBGDcagGv17ImHweGBkezYgOsu2WpTH5c/rOLziPKf1D5iTF
 2EECHKECTqNMGqX+IFz3SsSlTWmsUz8qWojYc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1711638651; x=1712243451;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=D7ZTVrLp8nqWSOYziUzeIG369jCymeRAwqlJzMSZjtw=;
 b=pAZ7rej2Y8Qv8NTf6ODhazTpFReFRH4BsPgQ9ZQSH6GQuj0wHckfwYvk8Vds5WLmMp
 rm8G4CGYKUpnoKE6En1+7wODhx3SaKuA+jSGEXUaj+wUXkT5yKXSTPaPQqslzlFNUA5i
 kz9Ksrz0aP76BddmZkUhgJaQHYiTtO7PkJHN7ioYCDzZLb0b19FP8nBs+Z6ecagcHsNF
 jCAXNn7m3q+dyMYkPQynwAVkqlqtOJvzJh6qgSskzBCqh76eqZvvRhFzi134vkmGGlUm
 9ilSkynDSC+yn1/0hjThX4d41TccT+n/3G5B93lq0TdyBD+BX4lSiB9OVTCzXJkeMw8X
 0z4g==
X-Gm-Message-State: AOJu0Yw89augSF0qho7sFA9L0mvppQF+wqTHuMkLFkkyvn4lznGEPXhu
 IP/a6N9/q2mYtn9izNqwma2hMpVl1+h6Nwe4Ugke2/6GxO+YSUHM8hz8AU5mfxwh1+A6d2fwcmv
 xJw==
X-Google-Smtp-Source: AGHT+IH+f8EDLf9KaL9c0bwJt6k3fppNPjsyLjLixhJayQ1QFvhFrKJAZcpweX+igkrDOrT/SdPcLw==
X-Received: by 2002:ac8:5ac2:0:b0:431:7f86:958f with SMTP id
 d2-20020ac85ac2000000b004317f86958fmr3650447qtd.8.1711638651543; 
 Thu, 28 Mar 2024 08:10:51 -0700 (PDT)
Received: from rossla-lxenia.eng.citrite.net ([185.25.67.249])
 by smtp.gmail.com with ESMTPSA id
 cr7-20020a05622a428700b004313f54aaa9sm696300qtb.5.2024.03.28.08.10.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 28 Mar 2024 08:10:50 -0700 (PDT)
To: grub-devel@gnu.org
Subject: [PATCH v2 0/3] GRUB: Supporting Secure Boot of xen
Date: Thu, 28 Mar 2024 15:12:59 +0000
Message-ID: <20240328151302.1451158-1-ross.lagerwall@citrix.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::835;
 envelope-from=ross.lagerwall@cloud.com; helo=mail-qt1-x835.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.08,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Ross Lagerwall via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Ross Lagerwall <ross.lagerwall@citrix.com>, xen-devel@lists.xenproject.org,
 Daniel Kiper <daniel.kiper@oracle.com>, Daniel Kiper <dkiper@net-space.pl>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 =?UTF-8?q?Roger=20Pau=20Monn=C3=A9?= <roger.pau@citrix.com>,
 Jan Beulich <jbeulich@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBzZXJpZXMgaW1wbGVtZW50cyBzdXBwb3J0IGZvciBsb2FkaW5nIGFuZCB2ZXJp
ZnlpbmcgYSBzaWduZWQKeGVuIGJpbmFyeS4gVGhpcyB3b3VsZCBhbGxvdyB0aGUgc2FtZSB4ZW4g
YmluYXJ5IHRvIGJlIHVzZWQgZm9yIEJJT1MKYm9vdCwgVUVGSSBib290LCBhbmQgVUVGSSBib290
IHdpdGggU2VjdXJlIEJvb3QgdmVyaWZpY2F0aW9uLgpUaGVyZSBpcyBhbiBhY2NvbXBhbnlpbmcg
WGVuIHBhdGNoIHNlcmllcy4KClRoZSBmaXJzdCBwYXRjaCB1cGRhdGVzIHRoZSBtdWx0aWJvb3Qy
IHNwZWNpZmljYXRpb24gdG8gYWxsb3cgUEUKYmluYXJpZXMuCgpQYXRjaCAyIGltcGxlbWVudHMg
dGhlIHNwZWMgY2hhbmdlLgpQYXRjaCAzIGFsbG93cyBsb2FkaW5nIG11bHRpYm9vdCBtb2R1bGVz
IHdpdGhvdXQgdmVyaWZpY2F0aW9uIHNpbmNlIHRoZQptdWx0aWJvb3Qga2VybmVsIGlzIGV4cGVj
dGVkIHRvIHZlcmlmeSB0aGVtIGlmIG5lZWRlZC4KClJvc3MKCkNoYW5nZWQgaW4gdjI6CgoqIFVz
ZSBtYWdpYyBudW1iZXJzIHRvIGRldGVybWluZSB3aGV0aGVyIHRvIGxvYWQgYXMgRUxGIG9yIFBF
IHJhdGhlcgogIHRoYW4gaW50cm9kdWNpbmcgYSBsb2FkIHR5cGUgdGFnLgoqIERyb3AgdGhlIDY0
IGJpdCBlbnRyeSBhZGRyZXNzIGV4dGVuc2lvbnMgdG8gdGhlIHByb3RvY29sIC0gdGhpcyBpcyBu
bwogIGxvbmdlciBuZWNlc3NhcnkgYWZ0ZXIgc29tZSBYZW4gYnVpbGQgY2hhbmdlcy4KKiBEcm9w
cGVkIHRoZSBwYXRjaCB0byBhbGxvdyB2ZXJpZmljYXRpb24gYWZ0ZXIgY29tcHJlc3Npb24gc2lu
Y2UgaXQgaXMKICBub3QgY3JpdGljYWwgdG8gbWFrZSB0aGlzIHdvcmsuCgpEaWZmIHN0YXQgZm9y
IHBhdGNoIDEgKHRvIGJlIGFwcGxpZWQgdG8gIHRoZSAibXVsdGlib290MiIgYnJhbmNoKToKClJv
c3MgTGFnZXJ3YWxsICgxKToKICBtdWx0aWJvb3QyOiBBZGQgc3VwcG9ydCBmb3IgdGhlIFBFIGJp
bmFyeSB0eXBlCgogZG9jL211bHRpYm9vdC50ZXhpIHwgMTkgKysrKysrKysrKystLS0tLS0tLQog
MSBmaWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDggZGVsZXRpb25zKC0pCgpEaWZmIHN0
YXQgZm9yIHBhdGNoIDIgYW5kIDMgKHRvIGJlIGFwcGxpZWQgdG8gdGhlICJtYXN0ZXIiIGJyYW5j
aCk6CgpSb3NzIExhZ2Vyd2FsbCAoMik6CiAgbXVsdGlib290MjogQWRkIFBFIGxvYWQgc3VwcG9y
dAogIGVmaTogQWxsb3cgbG9hZGluZyBtdWx0aWJvb3QgbW9kdWxlcyB3aXRob3V0IHZlcmlmaWNh
dGlvbgoKIGdydWItY29yZS9NYWtlZmlsZS5jb3JlLmRlZiAgICAgICB8ICAgMSArCiBncnViLWNv
cmUva2Vybi9lZmkvc2IuYyAgICAgICAgICAgfCAgIDEgKwogZ3J1Yi1jb3JlL2xvYWRlci9tdWx0
aWJvb3QuYyAgICAgIHwgICA3ICsKIGdydWItY29yZS9sb2FkZXIvbXVsdGlib290X21iaTIuYyB8
ICAxMSArLQogZ3J1Yi1jb3JlL2xvYWRlci9tdWx0aWJvb3RfcGUuYyAgIHwgNzAyICsrKysrKysr
KysrKysrKysrKysrKysrKysrKysrKwogaW5jbHVkZS9ncnViL2VmaS9wZTMyLmggICAgICAgICAg
IHwgIDY0ICsrKwogaW5jbHVkZS9ncnViL211bHRpYm9vdC5oICAgICAgICAgIHwgICAzICsKIGlu
Y2x1ZGUvZ3J1Yi9tdWx0aWJvb3QyLmggICAgICAgICB8ICAgOSArCiA4IGZpbGVzIGNoYW5nZWQs
IDc5NyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pCiBjcmVhdGUgbW9kZSAxMDA2NDQgZ3J1
Yi1jb3JlL2xvYWRlci9tdWx0aWJvb3RfcGUuYwoKLS0gCjIuNDMuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
