Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AEBD7CCA476
	for <grub-devel@archiver.kernel.org>; Mon, 13 Oct 2025 06:53:09 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v8CQ9-0007gD-2b; Mon, 13 Oct 2025 02:52:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8CQ6-0007g4-S4
 for grub-devel@gnu.org; Mon, 13 Oct 2025 02:52:34 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v8CQ4-0001Po-5k
 for grub-devel@gnu.org; Mon, 13 Oct 2025 02:52:34 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3ece1102998so2155482f8f.2
 for <grub-devel@gnu.org>; Sun, 12 Oct 2025 23:52:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760338347; x=1760943147; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=84n6lb0yqEscnLlJSzZIl3z2ZBsQTU7MxSSLHF93bVs=;
 b=NBYmAbb0XcCui1GgNeDlk1SDp3u2h1+4sHI3t0dDGf5N5P25u4C6H78HMbnxNNepAg
 BYZFIRy8/pLNPzwN4AOWPvK+zlYoaXhifZnD4qKUFtqvKgU55O5MexaV3+bVoYbtMdkU
 wehzkNR1TjlOzMLfiiyxG0L7Sl025Zd0gvc1OTIE8Vtjk6J2VNVHqmucS7iSJsJl6E4h
 s+2+5I0NHSXWuFUHUTIJW099ZrpmygMcHBYbeiOrIImRc0/uR6brLBJDrkCr2/pNxlpD
 Yv+MHZJ1EB9BExG4/n3/0uPu7Wsrdiij1GV9dlD4qsArnH9YUSFmVLUkc/VS3hpg31/m
 tExA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760338347; x=1760943147;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=84n6lb0yqEscnLlJSzZIl3z2ZBsQTU7MxSSLHF93bVs=;
 b=g8xqoTm5KAQ3XjGiMHpVntUregv/ljVKiF4bQGZiPOcWkhu4rSAOmku4NHpB6p8fBp
 k+JdDhEk/evF6kwTSINS3KY/0BGcW2JUM1S1KA+hgXq17Gi53kcpzW3zB8cR9znhMmR6
 3M+J2E/X544sDa35k8KUb70GY4gQ7RTzPRQGoAA2ioEDIbAKHB65Sbi+21XVNDhlwKtz
 gZzC/AqjJThOeq0qj2UWryxeWnPWn0Ge3UvqDZRxrmB9Y4XyfRaiXZ0aVHnKCnZaoBrh
 v91t/BKNIz/ozJMPJp8brUquxcfodj+SekOgp/KUXbbNPKoQXxBmCXrc6Yp3SyrToNOw
 rfSg==
X-Gm-Message-State: AOJu0YxDPU3ROrjkpmCSm6w1cN8DWeZNPOjVEGq9bYpHMld65nZSn97e
 vtfjzusY6s1HdpW0apb0uKJ3vsxAcpyX/q9jTsQawIFsoR1swr1o4avkMTFjDuM+T/zP2gmIOqI
 i+cis
X-Gm-Gg: ASbGnctU22wzMLAfHAj5rFhaEAv2AMeWjptlDUj64kGGFYqvgcDQV92mTRrr20zAIVI
 LOswNO9HNszhdvqe0fB2xZQrt7DaLvC9FxrPpdsxa7OcGm/bgF/4mrtF5TAyw2VEPv/oQ53agaJ
 Leufke+8D1i8q3MBy5L/N9XTlxP3PxGmnfoYaN3fzYNMVWYOmSU4gOt9MSzInsN8X2mdDZNd1PQ
 peE3h6igMzAGsF/b/Sr5TWXbvw3w8uTf07DknyoSwvou1/NSFznNEWPFp3gu6IuM/GYUPM8uQV/
 1D6C6D2S2UGzwwvxI2R9jsRD9rhk1pFFw9pwq8X/7xGXU5BwU9gp/+KzP5w5UufIR74IwXuOqtb
 RF+i6T+MwJjVZk7KYp8Bsuu3EIe32irvngdPAYfpWGwoxi6Sho/pI9h4WMukWChYbF1dOcMXlIT
 T4CP/305/GjcWsGvDoyaOTs6UiK5Ke6Vx5v2/lDm1XA2EM9YQxh9p2rw0=
X-Google-Smtp-Source: AGHT+IEa5S53oYpoOhlWDWyfWvXb9Q+tvRlxF2pxHdOTEXfg58IFRgVvMPbYIl+iAKxQ5mF9xMgTvA==
X-Received: by 2002:a05:6000:2010:b0:425:8253:b0e5 with SMTP id
 ffacd0b85a97d-42667083755mr12381865f8f.20.1760338347111; 
 Sun, 12 Oct 2025 23:52:27 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f1c3-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f1c3:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29034e1cc8bsm123586785ad.38.2025.10.12.23.52.26
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 12 Oct 2025 23:52:26 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH] ieee1275: Use net config for boot location instead of
 firmware bootpath
Date: Mon, 13 Oct 2025 14:52:24 +0800
Message-ID: <20251013065224.41388-1-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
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
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gbmV0d29yayBib290cywgZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmlnKCkgaXMgdXNlZCB0byBk
ZXRlcm1pbmUgdGhlCmJvb3QgZGV2aWNlLCBidXQgdGhlIHBhdGggY29udGludWVzIHRvIGJlIHRh
a2VuIGZyb20gdGhlIE9wZW4gRmlybXdhcmUKL2Nob3Nlbi9ib290cGF0aCBwcm9wZXJ0eS4gVGhp
cyBhc3N1bWVzIHRoZSBkZXZpY2Ugbm9kZSBmb2xsb3dzIHRoZQpnZW5lcmljIElFRUUtMTI3NSBz
eW50YXgsIHdoaWNoIGlzIG5vdCBhbHdheXMgdGhlIGNhc2UuIERpZmZlcmVudApkcml2ZXJzIG1h
eSBleHRlbmQgb3IgcmVkZWZpbmUgdGhlIGZvcm1hdCwgYW5kIEdSVUIgbWF5IHRoZW4KbWlzaW50
ZXJwcmV0IHRoZSBhcmd1bWVudCBhcyBhIGZpbGVuYW1lIGFuZCBzZXQgJHByZWZpeCBpbmNvcnJl
Y3RseS4KClRoZSBnZW5lcmljIE9wZW4gRmlybXdhcmUgZGV2aWNlIHBhdGggZm9ybWF0IGlzOgoK
ICBkZXZpY2UtbmFtZVs6ZGV2aWNlLWFyZ3VtZW50XQogIGRldmljZS1hcmd1bWVudCA6PSBbcGFy
dGl0aW9uXVssW2ZpbGVuYW1lXV0KCkZvciBleGFtcGxlLCBhIGJvb3RwYXRoIHN1Y2ggYXM6Cgog
IC92ZGV2aWNlL2wtbGFuQDMwMDAwMDAyOnNwZWVkPWF1dG8sZHVwbGV4PWF1dG8sMS4yLjI0My4z
NDUsLDkuOC43Ni41NDMsMS4yLjM0LjUsNSw1LDI1NS4yNTUuMjU1LjAsNTEyCgpkb2VzIG5vdCBm
b2xsb3cgdGhpcyBmb3JtLiBUaGUgc2VjdGlvbiBhZnRlciB0aGUgY29sb24gKHRoZQpkZXZpY2Ut
YXJndW1lbnQpIGNvbnRhaW5zIGRyaXZlci1zcGVjaWZpYyBvcHRpb25zIGFuZCBuZXR3b3JrCnBh
cmFtZXRlcnMsIG5vdCBhIHZhbGlkIGZpbGVuYW1lLiBHUlVCIGludGVycHJldHMgdGhpcyBzdHJp
bmcgYXMgYQpmaWxlbmFtZSwgd2hpY2ggcmVzdWx0cyBpbiAkcHJlZml4IGJlaW5nIHNldCB0byAi
LyIsIGVmZmVjdGl2ZWx5IGxvc2luZwp0aGUgaW50ZW5kZWQgYm9vdCBkaXJlY3RvcnkuCgpUaGUg
ZmlybXdhcmUgaXMgbm90IGF0IGZhdWx0IGhlcmUsIHNpbmNlIGludGVycHJldGF0aW9uIG9mIGRl
dmljZSBub2RlcwppcyBkcml2ZXItc3BlY2lmaWMuIEluc3RlYWQsIEdSVUIgc2hvdWxkIHVzZSB0
aGUgZmlsZW5hbWUgcHJvdmlkZWQgaW4KdGhlIGNhY2hlZCBESENQIHBhY2tldCwgd2hpY2ggaXMg
Y29uc2lzdGVudCBhbmQgcmVsaWFibGUuIFRoaXMgaXMgYWxzbwp0aGUgc2FtZSBtZWNoYW5pc20g
YWxyZWFkeSB1c2VkIG9uIFVFRkkgYW5kIGxlZ2FjeSBCSU9TIHBsYXRmb3Jtcy4KClRoaXMgcGF0
Y2ggdXBkYXRlcyBncnViX21hY2hpbmVfZ2V0X2Jvb3Rsb2NhdGlvbigpIHRvIHByZWZlciB0aGUg
cmVzdWx0CmZyb20gZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmlnKCkgd2hlbiBjb21wbGV0ZSwgYW5k
IG9ubHkgZmFsbCBiYWNrIHRvIHRoZQpmaXJtd2FyZSBib290cGF0aCBvdGhlcndpc2UuCgpTaWdu
ZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+Ci0tLQogZ3J1Yi1jb3Jl
L2tlcm4vaWVlZTEyNzUvaW5pdC5jIHwgMjggKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLQog
MSBmaWxlIGNoYW5nZWQsIDIxIGluc2VydGlvbnMoKyksIDcgZGVsZXRpb25zKC0pCgpkaWZmIC0t
Z2l0IGEvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUvaW5pdC5jIGIvZ3J1Yi1jb3JlL2tlcm4vaWVl
ZTEyNzUvaW5pdC5jCmluZGV4IGE1NTg2Zjg1Yi4uODg5M2E4ODFkIDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUva2Vybi9pZWVlMTI3NS9pbml0LmMKKysrIGIvZ3J1Yi1jb3JlL2tlcm4vaWVlZTEyNzUv
aW5pdC5jCkBAIC0xNDksOSArMTQ5LDExIEBAIHZvaWQgKCpncnViX2llZWUxMjc1X25ldF9jb25m
aWcpIChjb25zdCBjaGFyICpkZXYsIGNoYXIgKipkZXZpY2UsIGNoYXIgKipwYXRoLAogdm9pZAog
Z3J1Yl9tYWNoaW5lX2dldF9ib290bG9jYXRpb24gKGNoYXIgKipkZXZpY2UsIGNoYXIgKipwYXRo
KQogewotICBjaGFyICpib290cGF0aDsKKyAgY2hhciAqYm9vdHBhdGggPSBOVUxMOwogICBjaGFy
ICpmaWxlbmFtZTsKLSAgY2hhciAqdHlwZTsKKyAgY2hhciAqdHlwZSA9IE5VTEw7CisgIGNoYXIg
KnJldF9kZXZpY2UgPSBOVUxMOworICBjaGFyICpyZXRfcGF0aCA9IE5VTEw7CiAKICAgYm9vdHBh
dGggPSBncnViX2llZWUxMjc1X2dldF9ib290X2RldiAoKTsKICAgaWYgKCEgYm9vdHBhdGgpCkBA
IC0xNjcsNyArMTY5LDcgQEAgZ3J1Yl9tYWNoaW5lX2dldF9ib290bG9jYXRpb24gKGNoYXIgKipk
ZXZpY2UsIGNoYXIgKipwYXRoKQogICAgICAgZGV2ID0gZ3J1Yl9pZWVlMTI3NV9nZXRfYWxpYXNk
ZXZuYW1lIChib290cGF0aCk7CiAgICAgICBjYW5vbiA9IGdydWJfaWVlZTEyNzVfY2Fub25pY2Fs
aXNlX2Rldm5hbWUgKGRldik7CiAgICAgICBpZiAoISBjYW5vbikKLSAgICAgICAgcmV0dXJuOwor
CWdvdG8gZG9uZTsKICAgICAgIHB0ciA9IGNhbm9uICsgZ3J1Yl9zdHJsZW4gKGNhbm9uKSAtIDE7
CiAgICAgICB3aGlsZSAocHRyID4gY2Fub24gJiYgKCpwdHIgPT0gJywnIHx8ICpwdHIgPT0gJzon
KSkKIAlwdHItLTsKQEAgLTE3NSwxMyArMTc3LDE3IEBAIGdydWJfbWFjaGluZV9nZXRfYm9vdGxv
Y2F0aW9uIChjaGFyICoqZGV2aWNlLCBjaGFyICoqcGF0aCkKICAgICAgICpwdHIgPSAwOwogCiAg
ICAgICBpZiAoZ3J1Yl9pZWVlMTI3NV9uZXRfY29uZmlnKQotCWdydWJfaWVlZTEyNzVfbmV0X2Nv
bmZpZyAoY2Fub24sIGRldmljZSwgcGF0aCwgYm9vdHBhdGgpOworCWdydWJfaWVlZTEyNzVfbmV0
X2NvbmZpZyAoY2Fub24sICZyZXRfZGV2aWNlLCAmcmV0X3BhdGgsIGJvb3RwYXRoKTsKICAgICAg
IGdydWJfZnJlZSAoZGV2KTsKICAgICAgIGdydWJfZnJlZSAoY2Fub24pOworCisgICAgICAvKiBV
c2UgcGF0aCBmcm9tIG5ldCBjb25maWcgaWYgaXQgaXMgcHJvdmlkZWQgYnkgY2FjaGVkIERIQ1Ag
aW5mbyAqLworICAgICAgaWYgKHJldF9wYXRoICE9IE5VTEwpCisJZ290byBkb25lOworICAgICAg
LyogRmFsbCB0aHJvdWdoIHRvIHVzZSBmaXJtd2FyZSBib290cGF0aCAqLwogICAgIH0KICAgZWxz
ZQotICAgICpkZXZpY2UgPSBncnViX2llZWUxMjc1X2VuY29kZV9kZXZuYW1lIChib290cGF0aCk7
Ci0gIGdydWJfZnJlZSAodHlwZSk7CisgICAgcmV0X2RldmljZSA9IGdydWJfaWVlZTEyNzVfZW5j
b2RlX2Rldm5hbWUgKGJvb3RwYXRoKTsKIAogICBmaWxlbmFtZSA9IGdydWJfaWVlZTEyNzVfZ2V0
X2ZpbGVuYW1lIChib290cGF0aCk7CiAgIGlmIChmaWxlbmFtZSkKQEAgLTE5NCwxMCArMjAwLDE4
IEBAIGdydWJfbWFjaGluZV9nZXRfYm9vdGxvY2F0aW9uIChjaGFyICoqZGV2aWNlLCBjaGFyICoq
cGF0aCkKIAkgICpsYXN0c2xhc2ggPSAnXDAnOwogCSAgZ3J1Yl90cmFuc2xhdGVfaWVlZTEyNzVf
cGF0aCAoZmlsZW5hbWUpOwogCi0JICAqcGF0aCA9IGZpbGVuYW1lOworCSAgcmV0X3BhdGggPSBm
aWxlbmFtZTsKIAl9CiAgICAgfQorCisgZG9uZToKKyAgZ3J1Yl9mcmVlICh0eXBlKTsKICAgZ3J1
Yl9mcmVlIChib290cGF0aCk7CisKKyAgaWYgKGRldmljZSAhPSBOVUxMKQorICAgICpkZXZpY2Ug
PSByZXRfZGV2aWNlOworICBpZiAocGF0aCAhPSBOVUxMKQorICAgICpwYXRoID0gcmV0X3BhdGg7
CiB9CiAKIC8qIENsYWltIHNvbWUgYXZhaWxhYmxlIG1lbW9yeSBpbiB0aGUgZmlyc3QgL21lbW9y
eSBub2RlLiAqLwotLSAKMi41MS4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
