Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F155EC2BA1A
	for <grub-devel@archiver.kernel.org>; Fri, 21 Jun 2024 08:21:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sKZVj-000774-VX; Fri, 21 Jun 2024 04:20:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1sKZVi-00076w-Tp
 for grub-devel@gnu.org; Fri, 21 Jun 2024 04:20:42 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <rmetrich@redhat.com>)
 id 1sKZVh-0002jA-8h
 for grub-devel@gnu.org; Fri, 21 Jun 2024 04:20:42 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1718958039;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=xgVf4OniI0yt0jt6hauJNTIHLRlMl17BCHEhr2GnJWM=;
 b=JXlc56x7VwbKV4upTfYOZGULTS1DJzacstnuh/BOVBELS7KYhgBKJavKs/s1TZnYp/uwKu
 Kd+ESCunK81L7Eb0720pYMoJuggjw+he6iUFFNtLyAjwrasTiecRvG5NyYbnyVUkdoOfXz
 eza6zmATeqYIvI/T2sUvCceMLMaO8fM=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-279-ukz5x2EDPXSYvZebDYGDZA-1; Fri, 21 Jun 2024 04:19:29 -0400
X-MC-Unique: ukz5x2EDPXSYvZebDYGDZA-1
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-a6ef6ac6e0aso95461466b.0
 for <grub-devel@gnu.org>; Fri, 21 Jun 2024 01:19:29 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718957968; x=1719562768;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=xgVf4OniI0yt0jt6hauJNTIHLRlMl17BCHEhr2GnJWM=;
 b=GS6z9pcJZ27uJFFpl8XAnZBc+M24hcz3SF0l0tA48NCxzc0cuWUaFAwakAuSjnd87y
 7KVyYUzNjSO/Fvk3sJnYZTvBORp6cYBE86hEaXHbZMRyoFiHL4hJWqqWK5PsQViDYI4i
 TNqo71DLTKmEzNvx0U6MpYdGCNKgmKVQIRthpqtk4ZqG9B0GCZrfRT0aqL/chDqBAx6m
 WxREA91y19xyYSQp8EF5mCa2TDdBpD2B0wan20J98Cm/ZGhps/Thy9G6YqX0AMIlMLaO
 yZTP71VIpSpULYtLZ8Ep3U19BPfwytr6oOY/8neGDaT81RgUZXf64h+4WqNe1MQ3blZ6
 ATAw==
X-Gm-Message-State: AOJu0YxdHswxS9V8phuzG0m6dIkuUxNQGveYOckj799mMZ9HMxG0B1pO
 wgqSqgQsQ1++lGXJDCPVanaDUyYkUgWCEWZOSZSPQb5KXvNqUc3wq7sOyV7T2xvl4+UeI4H4vbh
 QtJVZ/zEH7avT2rN1RyoLEtfEg/vsLzX00jZ/ALApu5aO5SFnrbr7LdQ6qEs510EX2qt9imlDqR
 f2THiKjTx6UJ7gjXCntDzuA9c2GVdakbxw
X-Received: by 2002:a17:907:c5c7:b0:a6f:796d:c747 with SMTP id
 a640c23a62f3a-a6fb54ed9a2mr484181466b.39.1718957968442; 
 Fri, 21 Jun 2024 01:19:28 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IH0wKx2aiKlVA9JvuCNKVIA3yoJpId3f/hfUh4/HU9WPHEosk/SfaHIc4YOmdUr2HgUnOYJjQ==
X-Received: by 2002:a17:907:c5c7:b0:a6f:796d:c747 with SMTP id
 a640c23a62f3a-a6fb54ed9a2mr484179866b.39.1718957968006; 
 Fri, 21 Jun 2024 01:19:28 -0700 (PDT)
Received: from p1.libvirt (ip-62-129-184-28.evc.net. [62.129.184.28])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-a6fcf54923fsm55765866b.104.2024.06.21.01.19.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Jun 2024 01:19:27 -0700 (PDT)
From: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Renaud=20M=C3=A9trich?= <rmetrich@redhat.com>,
 dkiper@net-space.pl
Subject: [PATCH v1] grub-probe: detect DDF container similar to IMSM
Date: Fri, 21 Jun 2024 10:19:19 +0200
Message-ID: <20240621081919.212329-1-rmetrich@redhat.com>
X-Mailer: git-send-email 2.45.2
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=rmetrich@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.152,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

RERGIGFuZCBJTVNNIGFyZSB2ZXJ5IHNpbWlsYXIgaW4gaGFuZGxpbmcsIGVzcGVjaWFsbHkgdGhl
c2Ugc2hvdWxkIG5vdApiZSBjb25zaWRlcmVkIGFzIFJBSUQgYWJzdHJhY3Rpb24uClRoaXMgZml4
ZXMgdGhlIHJlcXVpcmVtZW50IG9mIGhhdmluZyBhIGRldmljZSBtYXAgd2hlbiBwcm9iaW5nIERE
Rgpjb250YWluZXJzLgoKRml4ZXMgaHR0cHM6Ly9pc3N1ZXMucmVkaGF0LmNvbS9icm93c2UvUkhF
TC00NDMzNgoKU2lnbmVkLW9mZi1ieTogUmVuYXVkIE3DqXRyaWNoIDxybWV0cmljaEByZWRoYXQu
Y29tPgotLS0KIGdydWItY29yZS9vc2RlcC9saW51eC9nZXRyb290LmMgfCAxOSArKysrKysrKysr
KysrLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMo
LSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvb3NkZXAvbGludXgvZ2V0cm9vdC5jIGIvZ3J1Yi1j
b3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYwppbmRleCA3ZGQ3NzVkMmEuLjBjNmMxMjk0NSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL29zZGVwL2xpbnV4L2dldHJvb3QuYworKysgYi9ncnViLWNvcmUv
b3NkZXAvbGludXgvZ2V0cm9vdC5jCkBAIC0xMTksNyArMTE5LDcgQEAgc3RydWN0IGJ0cmZzX2lv
Y3RsX3NlYXJjaF9hcmdzIHsKICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdHJ1Y3Qg
YnRyZnNfaW9jdGxfZnNfaW5mb19hcmdzKQogCiBzdGF0aWMgaW50Ci1ncnViX3V0aWxfaXNfaW1z
bSAoY29uc3QgY2hhciAqb3NfZGV2KTsKK2dydWJfdXRpbF9pc19pbXNtX29yX2RkZiAoY29uc3Qg
Y2hhciAqb3NfZGV2KTsKIAogCiAjZGVmaW5lIEVTQ0FQRURfUEFUSF9NQVggKDQgKiBQQVRIX01B
WCkKQEAgLTYzNSwxMCArNjM1LDEwIEBAIG91dDoKIH0KIAogc3RhdGljIGludAotZ3J1Yl91dGls
X2lzX2ltc20gKGNvbnN0IGNoYXIgKm9zX2RldikKK2dydWJfdXRpbF9pc19pbXNtX29yX2RkZiAo
Y29uc3QgY2hhciAqb3NfZGV2KQogewogICBpbnQgcmV0cnk7Ci0gIGludCBpc19pbXNtID0gMDsK
KyAgaW50IGlzX2ltc21fb3JfZGRmID0gMDsKICAgaW50IGNvbnRhaW5lcl9zZWVuID0gMDsKICAg
Y29uc3QgY2hhciAqZGV2ID0gb3NfZGV2OwogCkBAIC02OTksMTAgKzY5OSwxNyBAQCBncnViX3V0
aWxfaXNfaW1zbSAoY29uc3QgY2hhciAqb3NfZGV2KQogCSAgaWYgKHN0cm5jbXAgKGJ1ZiwgIk1E
X01FVEFEQVRBPWltc20iLAogCQkgICAgICAgc2l6ZW9mICgiTURfTUVUQURBVEE9aW1zbSIpIC0g
MSkgPT0gMCkKIAkgICAgewotCSAgICAgIGlzX2ltc20gPSAxOworCSAgICAgIGlzX2ltc21fb3Jf
ZGRmID0gMTsKIAkgICAgICBncnViX3V0aWxfaW5mbyAoIiVzIGlzIGltc20iLCBkZXYpOwogCSAg
ICAgIGJyZWFrOwogCSAgICB9CisJICBpZiAoc3RybmNtcCAoYnVmLCAiTURfTUVUQURBVEE9ZGRm
IiwKKwkJICAgICAgIHNpemVvZiAoIk1EX01FVEFEQVRBPWRkZiIpIC0gMSkgPT0gMCkKKwkgICAg
eworCSAgICAgIGlzX2ltc21fb3JfZGRmID0gMTsKKwkgICAgICBncnViX3V0aWxfaW5mbyAoIiVz
IGlzIGRkZiIsIGRldik7CisJICAgICAgYnJlYWs7CisJICAgIH0KIAl9CiAKICAgICAgIGZyZWUg
KGJ1Zik7CkBAIC03MTMsNyArNzIwLDcgQEAgZ3J1Yl91dGlsX2lzX2ltc20gKGNvbnN0IGNoYXIg
Km9zX2RldikKIAogICBpZiAoZGV2ICE9IG9zX2RldikKICAgICBmcmVlICgodm9pZCAqKSBkZXYp
OwotICByZXR1cm4gaXNfaW1zbTsKKyAgcmV0dXJuIGlzX2ltc21fb3JfZGRmOwogfQogCiBjaGFy
ICoKQEAgLTEwNzgsNyArMTA4NSw3IEBAIGdydWJfdXRpbF9nZXRfZGV2X2Fic3RyYWN0aW9uX29z
IChjb25zdCBjaGFyICpvc19kZXYpCiAKICAgLyogQ2hlY2sgZm9yIFJBSUQuICAqLwogICBpZiAo
IXN0cm5jbXAgKG9zX2RldiwgIi9kZXYvbWQiLCA3KSAmJiAhIGdydWJfdXRpbF9kZXZpY2VfaXNf
bWFwcGVkIChvc19kZXYpCi0gICAgICAmJiAhZ3J1Yl91dGlsX2lzX2ltc20gKG9zX2RldikpCisg
ICAgICAmJiAhZ3J1Yl91dGlsX2lzX2ltc21fb3JfZGRmIChvc19kZXYpKQogICAgIHJldHVybiBH
UlVCX0RFVl9BQlNUUkFDVElPTl9SQUlEOwogICByZXR1cm4gR1JVQl9ERVZfQUJTVFJBQ1RJT05f
Tk9ORTsKIH0KLS0gCjIuNDUuMgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
