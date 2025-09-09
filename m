Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A441ACAC589
	for <grub-devel@archiver.kernel.org>; Tue,  9 Sep 2025 08:11:10 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uvtR1-0007bS-99; Tue, 09 Sep 2025 04:10:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQy-0007Zy-6C
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:36 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uvtQr-0007mQ-77
 for grub-devel@gnu.org; Tue, 09 Sep 2025 04:10:34 -0400
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-620724883e6so8876709a12.2
 for <grub-devel@gnu.org>; Tue, 09 Sep 2025 01:10:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1757405424; x=1758010224; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sHg0hOuseBRnuv8ouAH6cfkNOr4777NC11ibnz7ngTs=;
 b=KsuuIZQvOj1oktZ4tLgwmXXqz8jXggW4JAZf53heMpdBXJMC7bssvyVQq1KeTmIXun
 DVb1DzW76hPMQODG0Y3smvHHJG16h2j1vd8cS3lIaRWz8xcG3KclFJ4KZsfD5bntWrS/
 1jRnUdlnZqF8WrPjrVFb594JKYyPxS8GVDhtMUuTjuYhFJhE5vW7QkXEGVuxGqzwoeD4
 2n0C/J23jTCc+dUEgtcgjBUcuthdo/ximFFxeHFRD2Odb7y+T3mWbRQuJF45CIgo/agX
 qKt5M0OL3MYc3WhVDsp3FNrOfRyT1Tzr4TUlaQmMyYxRLGP3fraP9aYZD4/dF76YFJ2y
 55rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1757405424; x=1758010224;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sHg0hOuseBRnuv8ouAH6cfkNOr4777NC11ibnz7ngTs=;
 b=DPeQQgBQiSMVnzdlK0UdK2tKHgerjcGyjdcHFOY4YO5FVCHWLFJZT6bAmGqHED4NG9
 YIZrk9BwbfCHY3WFZQZXhe4jOfnGpC3eGsnx1J/edDWn1eDXYYa1o/doz+MZhiFIHyUX
 cdNnRQo1u0fvXNaEjIhB3ny6d5XzLhqFeoQkCm7DCYvNbxrDUb2jb+s6yTptuCHNGd0/
 NXICkggyYQxYFIxo+DWT1yTJv3vdkcuA9nybshjl/3jYA9lWfd/B9nzKUFtme7rm9AYL
 6Gu+8rtE1eyLBJyxWSL39utogR34Pb/P34BKh2lBbn6h11OrSr4nn9Tvg1Y1Mp38gyjU
 /0Jg==
X-Gm-Message-State: AOJu0YzjxtMOjfKplrosg8yU7YsU2IQ8gRQTWnpVicsEAKQwhHQnZbch
 eUWYPfEJPZ/ormEHtw2kls9oY4c5quxt8j7Zo2xn7Blj+n37sK3y0T+pgGHMUeXAbrN73Gs8fx7
 kAOpn
X-Gm-Gg: ASbGncvZAWgdetPV1/RSPcpwDu3S4W15SUgl/0hBWZa7gCcZkA2BlGRfMy3pjU33SbY
 6h4cGLye9w3Y93t8Gujf/Z45Fz2ZKta3aGFdynUuyG3mGL2AV8p6QXj1tyZ3X2GHVvnYqpL+iNr
 q1Qnit3WQ/oaEUabhMVdrslpqvCJChBm6fyAx8XAoV8BCTFiXhkuMdyoPdMo+8VLV3zS5YL0tkD
 yKZukbiEpaAhw3TMMB6o7JKZZpPQtCKmGORJsFDzrDwm8xby3S4ml4oYF195RnKrlTGbojxLLqD
 HGiT3TLWMW7Ktmn5TxD4smsFhMZe7u4v9Mdf4TTUsahKU7bsb9Re+yRW3zaSymBsaUaJ5Mn2yVx
 68/Jm6Lw5VKZXTZoSo2KRfD8015XExEa0LXhLXh0FVPt1WW9MmsDc4a9s+lCSpvY=
X-Google-Smtp-Source: AGHT+IGyQ+ALJLEqLHa0s3GtSrkkdW3Nvyd+tNay/g4fCaFdIhvDOXYyPLEo/wW/hhaUUubvkU9OtQ==
X-Received: by 2002:a17:906:eec3:b0:b04:7514:f9c4 with SMTP id
 a640c23a62f3a-b04b167d1cemr1021949766b.43.1757405423775; 
 Tue, 09 Sep 2025 01:10:23 -0700 (PDT)
Received: from localhost (111-240-135-247.dynamic-ip.hinet.net.
 [111.240.135.247]) by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b03ab857474sm2363071066b.89.2025.09.09.01.10.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 09 Sep 2025 01:10:23 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 07/10] libgcrypt: Declare the sha256 shaext function
Date: Tue,  9 Sep 2025 16:09:41 +0800
Message-ID: <20250909080944.30501-8-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20250909080944.30501-1-glin@suse.com>
References: <20250909080944.30501-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=glin@suse.com; helo=mail-ed1-x52b.google.com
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
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>, Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhlcmUgaXMgbm8gcHJvdG90eXBlIG9mIF9nY3J5X3NoYTI1Nl90cmFuc2Zvcm1faW50ZWxfc2hh
ZXh0KCkgZGVmaW5lZAppbiB0aGUgaGVhZGVyIG9yIGxpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEy
NTYuYywgYW5kIGdjYyBtYXkgY29tcGxhaW4KdGhlIG1pc3NpbmctcHJvdG90eXBlcyBlcnJvciB3
aGVuIGNvbXBpbGluZyBzaGEyNTYtaW50ZWwtc2hhZXh0LmMuCgpEZWNsYXJlIHRoZSBwcm90b3R5
cGUgaW4gc2hhMjU2LWludGVsLXNoYWV4dC5jIHRvIGF2b2lkIHRoZSBlcnJvci4KClNpZ25lZC1v
ZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGNvbmYvTWFrZWZpbGUuZXh0cmEt
ZGlzdCAgICAgICAgICAgICAgICAgICAgICB8ICAxICsKIC4uLi8xNF9maXhfYnVpbGRfc2hhZXh0
LnBhdGNoICAgICAgICAgICAgICAgICB8IDM1ICsrKysrKysrKysrKysrKysrKysKIDIgZmlsZXMg
Y2hhbmdlZCwgMzYgaW5zZXJ0aW9ucygrKQogY3JlYXRlIG1vZGUgMTAwNjQ0IGdydWItY29yZS9s
aWIvbGliZ2NyeXB0LXBhdGNoZXMvMTRfZml4X2J1aWxkX3NoYWV4dC5wYXRjaAoKZGlmZiAtLWdp
dCBhL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdCBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApp
bmRleCAwMTJhZjcyODguLjJjNzhhOTcxMiAxMDA2NDQKLS0tIGEvY29uZi9NYWtlZmlsZS5leHRy
YS1kaXN0CisrKyBiL2NvbmYvTWFrZWZpbGUuZXh0cmEtZGlzdApAQCAtNDgsNiArNDgsNyBAQCBF
WFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0LXBhdGNoZXMvMTAta2RmLXVzZS1H
UEctZXJycy5wYXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRj
aGVzLzExLWtkZi1yZW1vdmUtdW5zdXBwb3J0ZWQta2Rmcy5wYXRjaAogRVhUUkFfRElTVCArPSBn
cnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEyLWtkZi11c2UtZ3J1Yl9kaXZtb2Q2NC5w
YXRjaAogRVhUUkFfRElTVCArPSBncnViLWNvcmUvbGliL2xpYmdjcnlwdC1wYXRjaGVzLzEzX2Fk
ZF9od2ZlYXR1cmVzLnBhdGNoCitFWFRSQV9ESVNUICs9IGdydWItY29yZS9saWIvbGliZ2NyeXB0
LXBhdGNoZXMvMTRfZml4X2J1aWxkX3NoYWV4dC5wYXRjaAogCiBFWFRSQV9ESVNUICs9IGdydWIt
Y29yZS9saWIvbGlidGFzbjEtcGF0Y2hlcy8wMDAxLWxpYnRhc24xLWRpc2FibGUtY29kZS1ub3Qt
bmVlZGVkLWluLWdydWIucGF0Y2gKIEVYVFJBX0RJU1QgKz0gZ3J1Yi1jb3JlL2xpYi9saWJ0YXNu
MS1wYXRjaGVzLzAwMDItbGlidGFzbjEtcmVwbGFjZS1zdHJjYXQtd2l0aC1zdHJjcHktaW4tX2Fz
bjFfc3RyX2NhdC5wYXRjaApkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtcGF0
Y2hlcy8xNF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoIGIvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQt
cGF0Y2hlcy8xNF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoCm5ldyBmaWxlIG1vZGUgMTAwNjQ0Cmlu
ZGV4IDAwMDAwMDAwMC4uYjlkMzExNDY1Ci0tLSAvZGV2L251bGwKKysrIGIvZ3J1Yi1jb3JlL2xp
Yi9saWJnY3J5cHQtcGF0Y2hlcy8xNF9maXhfYnVpbGRfc2hhZXh0LnBhdGNoCkBAIC0wLDAgKzEs
MzUgQEAKK0Zyb20gNTY5OGY3YzUwNTVlYTQ4MWQwMDQwZWE0NDk1ODI5ZTVkMDI3ODFjYyBNb24g
U2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgorRGF0
ZTogRnJpLCAxOCBKdWwgMjAyNSAxNTozNDoyMSArMDgwMAorU3ViamVjdDogW1BBVENIIDIvNF0g
bGliZ2NyeXB0OiBEZWNsYXJlIHRoZSBzaGEyNTYgc2hhZXh0IGZ1bmN0aW9uCisKK1RoZXJlIGlz
IG5vIHByb3RvdHlwZSBvZiBfZ2NyeV9zaGEyNTZfdHJhbnNmb3JtX2ludGVsX3NoYWV4dCgpIGRl
ZmluZWQKK2luIHRoZSBoZWFkZXIgb3IgbGliZ2NyeXB0LWdydWIvY2lwaGVyL3NoYTI1Ni5jLCBh
bmQgZ2NjIG1heSBjb21wbGFpbgordGhlIG1pc3NpbmctcHJvdG90eXBlcyBlcnJvciB3aGVuIGNv
bXBpbGluZyBzaGEyNTYtaW50ZWwtc2hhZXh0LmMuCisKK0RlY2xhcmUgdGhlIHByb3RvdHlwZSBp
biBzaGEyNTYtaW50ZWwtc2hhZXh0LmMgdG8gYXZvaWQgdGhlIGVycm9yLgorCitTaWduZWQtb2Zm
LWJ5OiBHYXJ5IExpbiA8Z2xpbkBzdXNlLmNvbT4KKy0tLQorIGdydWItY29yZS9saWIvbGliZ2Ny
eXB0LWdydWIvY2lwaGVyL3NoYTI1Ni1pbnRlbC1zaGFleHQuYyB8IDUgKysrKysKKyAxIGZpbGUg
Y2hhbmdlZCwgNSBpbnNlcnRpb25zKCspCisKK2RpZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2xp
YmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMgYi9ncnViLWNvcmUvbGli
L2xpYmdjcnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMKK2luZGV4IDQ4YzA5
ZWVmZS4uN2VjNDlmMDVlIDEwMDY0NAorLS0tIGEvZ3J1Yi1jb3JlL2xpYi9saWJnY3J5cHQtZ3J1
Yi9jaXBoZXIvc2hhMjU2LWludGVsLXNoYWV4dC5jCisrKysgYi9ncnViLWNvcmUvbGliL2xpYmdj
cnlwdC1ncnViL2NpcGhlci9zaGEyNTYtaW50ZWwtc2hhZXh0LmMKK0BAIC05NSw2ICs5NSwxMSBA
QCB0eXBlZGVmIHN0cnVjdCB1MTI4X3MKKyAgIHUzMiBhLCBiLCBjLCBkOworIH0gdTEyOF90Owor
IAorKworK3Vuc2lnbmVkIGludCBBU01fRlVOQ19BVFRSCisrX2djcnlfc2hhMjU2X3RyYW5zZm9y
bV9pbnRlbF9zaGFleHQodTMyIHN0YXRlWzhdLCBjb25zdCB1bnNpZ25lZCBjaGFyICpkYXRhLAor
KyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIHNpemVfdCBuYmxrcyk7CisrCisg
LyoKKyAgKiBUcmFuc2Zvcm0gbmJsa3MqNjQgYnl0ZXMgKG5ibGtzKjE2IDMyLWJpdCB3b3Jkcykg
YXQgREFUQS4KKyAgKi8KKy0tIAorMi41MS4wCisKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0
CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCg==
