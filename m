Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 66036C83F07
	for <grub-devel@archiver.kernel.org>; Mon,  7 Jul 2025 15:24:36 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uYnhD-0000dw-Il; Mon, 07 Jul 2025 11:23:56 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnGA-0000iW-82
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:56:08 -0400
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uYnG6-0007h2-5r
 for grub-devel@gnu.org; Mon, 07 Jul 2025 10:55:55 -0400
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-451d3f72391so33051005e9.3
 for <grub-devel@gnu.org>; Mon, 07 Jul 2025 07:55:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1751900152; x=1752504952; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=2x4w+zW2+FVOLNfa5imWXbqRwGF6hUkcpk5HW4w9ocM=;
 b=XX4BOIhM3d00p+OzXM45gCy6r/MHYyU7YGSq+BB0B/nrwkGLXSo8ShiB2roVGsTfHn
 CxKUa1OfKm9K7lWf9mZVKlfokc0l2LsNWyD7JHm4F/zYpVVK8O/draMhqRUBANsve+p1
 na6wcQ3QjGs6Ax5nqbbvS4MosWm3PTI+9uTv17EPRGLXX77k0PR9vek71l1bjwDkFChO
 icTBkwxuakwnetYSHbyYzDPP1E6KnxiwTqDEzqHT0Vb7WTDX7dD9Qc2oOZgr87Qji+Hv
 /VWgBK0HQ+YgoemkbdFxgyw6QpkCYEzJrqsMkSDTdjWkZc+tO0ocMdOtrIzkEkb5NIZz
 MJWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1751900152; x=1752504952;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=2x4w+zW2+FVOLNfa5imWXbqRwGF6hUkcpk5HW4w9ocM=;
 b=uwT/V1IaCWSYwpmXzKrOz/Ugg1fj2HzULdxJ0dRE2RUnu556mDO8QtNmQEKtu33ji3
 cJRUWQjfBfwXia57yHrEfEAr4gl0ozH8zfitBKdVMy29YywGDHEaYi+OLoDm7SZUhhIC
 5uoGUf1kd8T2rJf0l4g3t1mQqvndTgU3Mg/OtgdvLvRAJZiHrC4B8fn7e9QcTL44UVoB
 8HcW5ygGEt3q3UCepWnj+d7pddzGLM21WjIxSN6m8Hyk3j0mygpNBtCKH4J+h1H1Crh2
 bkY9ax/DfkQ60kY5oHqnmaU5VmNZ2B5NoghrtHb45KvV0G8+FVwQZamvGI2wk5ydm3HG
 ZaZg==
X-Gm-Message-State: AOJu0YxcSCJe0ui9pr+EnF8H0rqX73I+PjTB07B2VUuGFlShG7QGCp9U
 jWFUqf6JGpmCz7ChbEg653cTigy7WgoHw9nOqordgxVmVL3AZq7Gtac6iHfM2RS3
X-Gm-Gg: ASbGncvTTmAra+SiVjMq+Dt631LoJNHy45vYbh/PFBR8iBrHQEu6kn5/a3XkgGTGZyx
 4xmlyqw+YwGqh1XfDvPFfKyUVDkX5Wf2pwFNMIv5LvlFb24KjkWwL/1UuneGKGUTniA4cIiVoZX
 AK7hfsCIdAyIPxUcOrMxdp1Oh3zLkO2FuvPnbeN5k5AlW0ISj/pB5bvl6rkZPB3R5vesOv01Qdt
 9JSUxhohVZcTXF9aWrnAgmNhOQzE+GGS8hKKGN3Izrelkv5dn11wevidwE7QJSAl98vH5ejpaqD
 ZSobmGlz1ikfgI4oUP0F1Le/XArDHVNO8b/Bf7YOB7gOIPWkXA9qqWRJRlQqg7hWiAkxsXeiLw6
 MtB07hbqoMjHNrF8Tpk9ZKcYsEA==
X-Google-Smtp-Source: AGHT+IHLV9EKS5YU6o1LWoXSBJwkaHTNw3p/ioPrbhAe5HAYs+Rea7486Edtjm8yg7qO0vUOMTZuJg==
X-Received: by 2002:a05:6000:2891:b0:3a5:2599:4178 with SMTP id
 ffacd0b85a97d-3b4964ff2femr9568958f8f.19.1751900151297; 
 Mon, 07 Jul 2025 07:55:51 -0700 (PDT)
Received: from localhost (92-184-98-90.mobile.fr.orangecustomers.net.
 [92.184.98.90]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-454a9bde8c8sm146062465e9.31.2025.07.07.07.55.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Jul 2025 07:55:50 -0700 (PDT)
From: Vladimir Serbinenko <phcoder@gmail.com>
To: grub-devel@gnu.org
Cc: Vladimir Serbinenko <phcoder@gmail.com>
Subject: [PATCH v14 15/15] Write how to import new libgcrypt
Date: Mon,  7 Jul 2025 14:52:21 +0000
Message-ID: <20250707145318.97596-16-phcoder@gmail.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20250707145318.97596-1-phcoder@gmail.com>
References: <20250707145318.97596-1-phcoder@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=phcoder@gmail.com; helo=mail-wm1-x336.google.com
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
LQogZG9jcy9ncnViLWRldi50ZXhpIHwgMzggKysrKysrKysrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCAzOCBpbnNlcnRpb25zKCspCgpkaWZmIC0tZ2l0IGEv
ZG9jcy9ncnViLWRldi50ZXhpIGIvZG9jcy9ncnViLWRldi50ZXhpCmluZGV4IGY0MzY3Zjg5NS4u
NjJhZDQzYzlkIDEwMDY0NAotLS0gYS9kb2NzL2dydWItZGV2LnRleGkKKysrIGIvZG9jcy9ncnVi
LWRldi50ZXhpCkBAIC01MDcsNiArNTA3LDcgQEAgdG8gdXBkYXRlIGl0LgogKiBqc21uOjoKICog
bWluaWx6bzo6CiAqIGxpYnRhc24xOjoKKyogbGliZ2NyeXB0OjoKIEBlbmQgbWVudQogCiBAbm9k
ZSBHbnVsaWIKQEAgLTYzMSw2ICs2MzIsNDMgQEAgcGxlYXNlIGluY2x1ZGUgdXBkYXRlZCBwYXRj
aGVzIGFzIHBhcnQgb2YgdGhlIGEgcGF0Y2ggc2V0IHNlbnQgdG8gdGhlIGxpc3QuCiBJZiBuZXcg
cGF0Y2hlcyBhcmUgbmVlZGVkIG9yIGV4aXN0aW5nIHBhdGNoZXMgYXJlIG5vdCBuZWVkZWQsIGFs
c28gcGxlYXNlIHNlbmQKIGFkZGl0aW9ucyBvciByZW1vdmFscyBhcyBwYXJ0IG9mIGFueSBwYXRj
aCBzZXQgdXBncmFkaW5nIGxpYnRhc24xLgogCitAbm9kZSBsaWJnY3J5cHQKK0BzZWN0aW9uIGxp
YmdjcnlwdAorCitsaWJnY3J5cHQgaXMgYSBHTlUgaW1wbGVtZW50YXRpb24gb2YgY3J5cHRvIGxp
YnJhcnkuIFRvIGltcG9ydCBhIG5ldyB2ZXJzaW9uCit5b3UgbmVlZCB0byB1bnBhY2sgdGhlIHJl
bGVhc2UgdGFyYmFsbCBpbnRvIGdydWItY29yZS9saWIvbGliZ2NyeXB0LiBEZWxldGUKK2ZvbGxv
d2luZyBmaWxlcy9kaXJlY3RvcmllczoKKyogYWNpbmNsdWRlLm00CisqIGFjbG9jYWwubTQKKyog
YXV0b2dlbi5yYworKiBhdXRvZ2VuLnNoCisqIGJ1aWxkLWF1eAorKiBDaGFuZ2VMb2cKKyogQ2hh
bmdlTG9nLTIwMTEKKyogZG9jCisqIElOU1RBTEwKKyogbTQKKyogTWFrZWZpbGUuYW0KKyogTWFr
ZWZpbGUuaW4KKyogTkVXUworKiByYW5kb20KKyogdGVzdHMKKyogVE9ETworKiAqL01ha2VmaWxl
LmluCisqIG1waS9ocHBhMS4xCisKK1JlZ2VuZXJhdGUgdGhlIGZpbGUgZ29zdC1zYi5oOgorZ3J1
Yi1jb3JlL2xpYi9saWJnY3J5cHQvY2lwaGVyJCBnY2MgLW8gZ29zdC1zLWJveCBnb3N0LXMtYm94
LmMKK2dydWItY29yZS9saWIvbGliZ2NyeXB0L2NpcGhlciQgLi9nb3N0LXMtYm94IGdvc3Qtc2Iu
aAorCitUaGVuIHJlcnVuIC4vYm9vdHN0cmFwIGFuZCBwYXkgYXR0ZW50aW9uIHRvIHRoZSBlcnJv
cnMuIEVzcGVjaWFsbHkgdG8gd2FybmluZ3MKK3RoYXQgYSBmaWxlIGlzbid0IGEgbW9kdWxlIGFz
IGl0IG1lYW5zIHRoYXQgc29tZSBmaWxlIGlzIGFjdHVhbGx5IHVudXNlZCBieQorR1JVQi4gSWYg
YW55LCBmaW5kIHdoZXJlIGl0IGRlY2xhcmVzIGl0cyBjaXBoZXIgb3IgaGFzaCBhbmQgYWRkIGEg
cGF0dGVybiB0bworaW1wb3J0X2djcnkucHkuIFNlZSBjb21taXQgYGBsaWJnY3J5cHQ6IEltcG9y
dCBibGFrZSBmYW1pbHkgb2YgaGFzaGVzJycgZm9yIGFuCitleGFtcGxlLiBJZiBmaWxlIHJlYWxs
bHkgaXMgdXNlbGVzcyB0byBHUlVCIGluIGl0cyBjdXJyZW50IHN0YXRlLCBhZGQgaXQgdG8KK3do
aXRlbGlzdCBpbiBpbXBvcnRfZ2NyeS5weS4KK0NvbXBpbGUgYW5kIGZpeCBhbnkgbmV3IGVycm9y
cy4gUHV0IHBhdGNoZXMgaW50byBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzCisKIEBu
b2RlIERlYnVnZ2luZwogQGNoYXB0ZXIgRGVidWdnaW5nCiAKLS0gCjIuNDkuMAoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
