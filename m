Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 75F61CAC5B8
	for <grub-devel@archiver.kernel.org>; Thu,  2 Oct 2025 06:49:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4D62-00062d-Eg; Thu, 02 Oct 2025 02:47:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5k-00060S-0t
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:04 -0400
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v4D5Y-0006sc-A7
 for grub-devel@gnu.org; Thu, 02 Oct 2025 02:47:03 -0400
Received: by mail-wm1-x331.google.com with SMTP id
 5b1f17b1804b1-46e48d6b95fso5198385e9.3
 for <grub-devel@gnu.org>; Wed, 01 Oct 2025 23:46:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759387604; x=1759992404; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=/E2x8OkUffQ4y80OpcjDFf5eopFgIqOrBewaZF+BbgU=;
 b=GO/RPrak2/bR4/MRERhsFqBdbd7u6oTndl+NkOP1Ol9Pu/pSRzwtBHc32A984qJI0A
 dGAnlmtQm4V9Vxs1NznGlKs6ppf+AzCFsvc4kkcXuN4hKtv1Dhma+/2/0PedgNWJAhFV
 lQmlMOoFznUe4WeZ8VGjEQCvVi50LIgtZ8U03JoDoQYrptSX8ga9H49R+8mRAqSo9s5b
 001lZt0c9Uv05zcxtEdDxv+obXtpGp+1cPQ+lkvVHO2Kgg/QkOfsGC3mLULVMIdt8sda
 FS+LwXqLQJw9ozILHko6aAQnc8ITdqB65qjGaW4qjT9rBibUp32UmZZ205YVx9Y7BO5E
 oOOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759387604; x=1759992404;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=/E2x8OkUffQ4y80OpcjDFf5eopFgIqOrBewaZF+BbgU=;
 b=CQVbGLgQEGUopRh5bLU5IHpeL4l+BIUtILO0eTGWnMSuS2K/4miE0jqaikzPS4Ij/0
 T9dweZv8MlDTJrdarz/cSGRDhmHsMpdVCTGqtMOJIpnW48Cl9zRexC2mo4WGaUnHvAUo
 rqm9BeviSS3yn9eeryGPi9ChWGvNb2pxqgN+S3JG9QCvZzSdq6Hr9zKCtqASKvhVEgoh
 Yx97z9TtrfZliXlD+IBx72IVX26EY8fssdb4V8s1TUqbGYmorMTGkvKNpQq0S1FQiJaF
 uF3Pbnl8vtZAHHV5ZX0vnva+M96kaACGZwC3w6It0G3XFLEeSYR0D0oPQP0P4XRwwaso
 DGOw==
X-Gm-Message-State: AOJu0YwS4dieaMuiDYNmKo8c8YGE5edHt+vW3Rz9Cft+73kVzEjSX4pG
 WgZVlIxllWl78bxuYt7LDbKt483C5xwCNhWbWpgF4hF3iQhdupa5pDqx9Rdw1eCj8ozbK9sDAA9
 4AJMXrac=
X-Gm-Gg: ASbGnct+cRm7QaP58wEEOPSSHKjMLbpvnRAUt53/RctarTKa7m4mbN5L6oJz3PvWpSU
 5sAJb35is0se0S5kQ6CD4AcjlAs4gW/zWPzvkmvHig7tF8Nx9JuCVZRXF0ig+xEatL6pibJ7zLw
 ORe14hYV8HCXRwWdhFjDyKfK2mhn49DQeIbhuzV1IzWvS7eQPJ6zSQUfFENLRazZhQL5WYaxUiU
 drXaPHlccJUnCR0e+umJhN1qa/ialhqIFSQFpWI2Ugw8jIAsQvDkUV2HgB7ydKQaB9VS4jQTNJR
 OSezLIzwRfA1ON8SadVbaIXXKO97cMO5aMZP44E5ahRBuM2BXi1+QDKlyfs5nOluj+887czEsnV
 wO8I1mMwO1hg5FXJdVoaRz8b+n0pY+jgbScYT9nar+0PAVTkkJU6IQ6EG5pypZzPyyvDXpZMVDC
 0Z+XpJplT66Mvmn3HpYzoqTsFdXmnUJKRinK0g6T8SiAVkCUechA==
X-Google-Smtp-Source: AGHT+IEOkOPJ2nuR/b5rmH8Yhy42DMPMG1RJ0k71lIcx+1aNXBVRLCRW8jKFRLTc3o7E2v4VxQcwbw==
X-Received: by 2002:a05:6000:22c3:b0:3f7:b7ac:f3d2 with SMTP id
 ffacd0b85a97d-42557819b52mr4330067f8f.43.1759387604513; 
 Wed, 01 Oct 2025 23:46:44 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-39cc-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:39cc:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-339a701cbffsm4119063a91.21.2025.10.01.23.46.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Oct 2025 23:46:43 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v3 7/9] btrfs: add environment block to reserved header area
Date: Thu,  2 Oct 2025 14:46:20 +0800
Message-ID: <20251002064622.154952-8-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251002064622.154952-1-mchang@suse.com>
References: <20251002064622.154952-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::331;
 envelope-from=mchang@suse.com; helo=mail-wm1-x331.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCByZXNlcnZlcyBzcGFjZSBmb3IgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sg
aW5zaWRlIHRoZQpCdHJmcyBoZWFkZXIuIFRoZSBibG9jayBpcyBwbGFjZWQgYXQgYW4gb2Zmc2V0
IG9mIDI1NiBLaUIgZnJvbSB0aGUgc3RhcnQKb2YgdGhlIGRldmljZSBhbmQgb2NjdXBpZXMgb25l
IHNlY3Rvci4gVG8gcHJvdGVjdCB0aGUgc3BhY2UsIG92ZXJmbG93Cmd1YXJkIHNlY3RvcnMgYXJl
IHBsYWNlZCBiZWZvcmUgYW5kIGFmdGVyIHRoZSByZXNlcnZlZCBibG9jay4KClRoZSBCdHJmcyBo
ZWFkZXIgYWxyZWFkeSBkZWZpbmVzIHJlZ2lvbnMgZm9yIGJvb3Rsb2FkZXIgdXNlLiBCeSBhZGRp
bmcKdGhpcyBlbnRyeSwgR1JVQiBnYWlucyBhIGZpeGVkIGFuZCBzYWZlIGxvY2F0aW9uIHRvIHN0
b3JlIHRoZQplbnZpcm9ubWVudCBibG9jayB3aXRob3V0IGNvbmZsaWN0aW5nIHdpdGggb3RoZXIg
c3RydWN0dXJlcyBpbiB0aGUKaGVhZGVyLgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8
bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwu
Y29tPgotLS0KIGdydWItY29yZS9mcy9idHJmcy5jIHwgMyArKy0KIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
YnRyZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCmluZGV4IDdiZjhkOTIyZi4uZDM1ZmY1ZmE1
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMuYworKysgYi9ncnViLWNvcmUvZnMvYnRy
ZnMuYwpAQCAtMjM0MSw3ICsyMzQxLDcgQEAgc3RydWN0IGVtYmVkX3JlZ2lvbiB7CiAKIHN0YXRp
YyBjb25zdCBzdHJ1Y3QgewogICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIGF2YWlsYWJsZTsKLSAgc3Ry
dWN0IGVtYmVkX3JlZ2lvbiB1c2VkWzZdOworICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHVzZWRbN107
CiB9IGJ0cmZzX2hlYWQgPSB7CiAgIC5hdmFpbGFibGUgPSB7MCwgR1JVQl9ESVNLX0tpQl9UT19T
RUNUT1JTICgxMDI0KX0sIC8qIFRoZSBmaXJzdCAxIE1pQi4gKi8KICAgLnVzZWQgPSB7CkBAIC0y
MzQ5LDYgKzIzNDksNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgICB7R1JVQl9ESVNLX0tp
Ql9UT19TRUNUT1JTICg2NCkgLSAxLCAxfSwgICAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVy
ZmxvdyBndWFyZC4gKi8KICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2NCksIEdSVUJf
RElTS19LaUJfVE9fU0VDVE9SUyAoNCl9LCAvKiA0IEtpQiBzdXBlcmJsb2NrLiAqLwogICAgIHtH
UlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDY4KSwgMX0sICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLworICAgIHsoRU5WX0JUUkZTX09GRlNFVCA+PiBHUlVC
X0RJU0tfU0VDVE9SX0JJVFMpIC0gMSwgM30sICAgICAgICAgIC8qIEVudmlyb25tZW50IEJsb2Nr
LiAqLwogICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDEwMjQpIC0gMSwgMX0sICAgICAg
ICAgICAgICAgICAgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLwogICAgIHswLCAwfSAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8qIEFycmF5
IHRlcm1pbmF0b3IuICovCiAgIH0KLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
