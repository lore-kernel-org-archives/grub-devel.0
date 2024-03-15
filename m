Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 495BBC54E67
	for <grub-devel@archiver.kernel.org>; Fri, 15 Mar 2024 19:59:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rlDi5-0000Wg-NR; Fri, 15 Mar 2024 15:59:21 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlDi3-0000W6-Qk
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:59:19 -0400
Received: from mail-lf1-x129.google.com ([2a00:1450:4864:20::129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1rlDi2-0006bd-CH
 for grub-devel@gnu.org; Fri, 15 Mar 2024 15:59:19 -0400
Received: by mail-lf1-x129.google.com with SMTP id
 2adb3069b0e04-512bde3d197so2475918e87.0
 for <grub-devel@gnu.org>; Fri, 15 Mar 2024 12:59:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1710532756; x=1711137556; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=fPckHfpvOuI3Jub9U6PU27zKRvZdL7s9C3aOti7vKwM=;
 b=m4A2wIqWA5P64Vm3pGmR6UzwDDNC05GqQbLbUqBMqqvhPKBI/sxIyvDkHVX8q/lwzl
 BVqBgKs6KoyWg1PAheslpOsB6XegjG3qqhimufGzilyF6NgGhLYEH86GTvKzu1rvQD10
 rTfUw/9OPSxYkVYNs50252nUXcwGP31pGqukYTvon4soGp2RSgl9UGDaW2JseRTZ0p1d
 rxxD4spk7yic9m2w/cz6d1XaAz7e//U38/8tNxPn7DGk1D4q9qpfuNsl+yjBE8W3WoXD
 hOllMMC+aLFpib/ZRKSbGBiN7gfbWh1Eizqp5ywJAc0joj122+YhSAb+0i6jp/xRE8qt
 59tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1710532756; x=1711137556;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=fPckHfpvOuI3Jub9U6PU27zKRvZdL7s9C3aOti7vKwM=;
 b=IucAP3pDlVFwilYEZSG0rZmxkMoH91SMO1Ny9DzMHPFuMZUtGlEoDMFEWF/UtusdJo
 DLD56s8Ze4zXTku64cZ1SqEQ5QqECk0abeRdQ+f1cs8fx+S6OMovNCXdk3t7GcvwJGxM
 wexRtNFbGGSJGcyNHrPaSQncdVFUo2yv9CBt2mjIlWzsLRbnk1o71w4D1wZ4caDE3cWE
 mz0kbfG08qnCcV9aQyxAdT198XV3OJkNiqiJPNTlskIoPfm01If6QOeeSbFZmeZxqkjF
 PnI6Luivz+sPRSoYgrOEnZ0xHY9Hi51sRJMchWsIdJlBhNHG8y4xkiweE+MVax+47Fdz
 wBRg==
X-Gm-Message-State: AOJu0YwS+XRo9avROKyOwwOJOSviDDlAD3wRa9F8Ki2dgIyBEgZkfO9k
 BEOMfLhXdZDZzuMMwjD3RiXTJggPQkst/v5bxSGKJ/s1odzo5Lz2mUDbYr9n9sHemi801YwvZU7
 eGI3icuBqCyaBhKgEN+Zv+iZIFVKUwGzGNT1/lYDP
X-Google-Smtp-Source: AGHT+IGV4DQJEJJBphj/+Od9VW2wMvO81URAx7OWRw8kMdtraX6e8wFvdAyN1V65AUe7DZ8JlCRqRBZYiVyeiFAsM74=
X-Received: by 2002:a2e:b8c9:0:b0:2d2:a3c4:53 with SMTP id
 s9-20020a2eb8c9000000b002d2a3c40053mr5150790ljp.23.1710532756086; 
 Fri, 15 Mar 2024 12:59:16 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 15 Mar 2024 22:59:04 +0300
Message-ID: <CAEaD8JOZc3GHEYrfFRtHPvruJMkj+_cHqi=WhVi7RfMGfT01bA@mail.gmail.com>
Subject: [PATCH] grub-fstest: Add a new command zfs-bootfs.
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000004dbc050613b871c8"
Received-SPF: pass client-ip=2a00:1450:4864:20::129;
 envelope-from=phcoder@gmail.com; helo=mail-lf1-x129.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--0000000000004dbc050613b871c8
Content-Type: text/plain; charset="UTF-8"

This is useful to check zfs-bootfs command.

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000004dbc050613b871c8
Content-Type: application/octet-stream; 
	name="0001-grub-fstest-Add-a-new-command-zfs-bootfs.patch"
Content-Disposition: attachment; 
	filename="0001-grub-fstest-Add-a-new-command-zfs-bootfs.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_ltt30yuf0>
X-Attachment-Id: f_ltt30yuf0

RnJvbSA1NDllOWUyYTFmNGQ2NTVjZjE4NmUxMjA2ZWU5Mjk4ZTBhYmE2ODU0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAxNSBKdWwgMjAyMyAyMzoxMDoxMiArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IGdydWItZnN0ZXN0OiBBZGQgYSBuZXcgY29tbWFuZCB6ZnMtYm9vdGZzLgoKVGhpcyBpcyB1c2Vm
dWwgdG8gY2hlY2sgemZzLWJvb3RmcyBjb21tYW5kLgoKU2lnbmVkLW9mZi1ieTogVmxhZGltaXIg
U2VyYmluZW5rbyA8cGhjb2RlckBnbWFpbC5jb20+Ci0tLQogdXRpbC9ncnViLWZzdGVzdC5jIHwg
MTIgKysrKysrKysrKystCiAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQoKZGlmZiAtLWdpdCBhL3V0aWwvZ3J1Yi1mc3Rlc3QuYyBiL3V0aWwvZ3J1Yi1mc3Rl
c3QuYwppbmRleCAyNWFlNTJhYjYuLjA2Y2E2YTRjZiAxMDA2NDQKLS0tIGEvdXRpbC9ncnViLWZz
dGVzdC5jCisrKyBiL3V0aWwvZ3J1Yi1mc3Rlc3QuYwpAQCAtNjksNyArNjksOCBAQCBlbnVtIHsK
ICAgQ01EX0JMT0NLTElTVCwKICAgQ01EX1RFU1RMT0FELAogICBDTURfWkZTSU5GTywKLSAgQ01E
X1hOVV9VVUlECisgIENNRF9YTlVfVVVJRCwKKyAgQ01EX1pGU19CT09URlMKIH07CiAjZGVmaW5l
IEJVRl9TSVpFICAzMjI1NgogCkBAIC00NDEsNiArNDQyLDkgQEAgZnN0ZXN0IChpbnQgbikKICAg
ICBjYXNlIENNRF9aRlNJTkZPOgogICAgICAgZXhlY3V0ZV9jb21tYW5kICgiemZzaW5mbyIsIG4s
IGFyZ3MpOwogICAgICAgYnJlYWs7CisgICAgY2FzZSBDTURfWkZTX0JPT1RGUzoKKyAgICAgIGV4
ZWN1dGVfY29tbWFuZCAoInpmcy1ib290ZnMiLCBuLCBhcmdzKTsKKyAgICAgIGJyZWFrOwogICAg
IGNhc2UgQ01EX0NQOgogICAgICAgY21kX2NwIChhcmdzWzBdLCBhcmdzWzFdKTsKICAgICAgIGJy
ZWFrOwpAQCAtNTE4LDYgKzUyMiw3IEBAIHN0YXRpYyBzdHJ1Y3QgYXJncF9vcHRpb24gb3B0aW9u
c1tdID0gewogICB7Tl8oImNyYyBGSUxFIiksIDAsIDAgICAgICwgT1BUSU9OX0RPQywgTl8oIkdl
dCBjcmMzMiBjaGVja3N1bSBvZiBGSUxFLiIpLCAxfSwKICAge05fKCJibG9ja2xpc3QgRklMRSIp
LCAwLCAwLCBPUFRJT05fRE9DLCBOXygiRGlzcGxheSBibG9ja2xpc3Qgb2YgRklMRS4iKSwgMX0s
CiAgIHtOXygieG51X3V1aWQgREVWSUNFIiksIDAsIDAsIE9QVElPTl9ET0MsIE5fKCJDb21wdXRl
IFhOVSBVVUlEIG9mIHRoZSBkZXZpY2UuIiksIDF9LAorICB7Tl8oInpmcy1ib290ZnMgWkZTX0RB
VEFTRVQiKSwgMCwgMCwgT1BUSU9OX0RPQywgTl8oIkNvbXB1dGUgemZzIGRhdGFzZXQgYm9vdHBh
dGguIiksIDF9LAogCiAgIHsicm9vdCIsICAgICAgJ3InLCBOXygiREVWSUNFX05BTUUiKSwgMCwg
Tl8oIlNldCByb290IGRldmljZS4iKSwgICAgICAgICAgICAgICAgIDJ9LAogICB7InNraXAiLCAg
ICAgICdzJywgTl8oIk5VTSIpLCAgICAgICAgICAgMCwgTl8oIlNraXAgTiBieXRlcyBmcm9tIG91
dHB1dCBmaWxlLiIpLCAgIDJ9LApAQCAtNzEyLDYgKzcxNywxMSBAQCBhcmdwX3BhcnNlciAoaW50
IGtleSwgY2hhciAqYXJnLCBzdHJ1Y3QgYXJncF9zdGF0ZSAqc3RhdGUpCiAJICBjbWQgPSBDTURf
WE5VX1VVSUQ7CiAJICBucGFybSA9IDA7CiAJfQorICAgICAgZWxzZSBpZiAoZ3J1Yl9zdHJjbXAg
KGFyZywgInpmcy1ib290ZnMiKSA9PSAwKQorCXsKKwkgIGNtZCA9IENNRF9aRlNfQk9PVEZTOwor
CSAgbnBhcm0gPSAwOworCX0KICAgICAgIGVsc2UKIAl7CiAJICBmcHJpbnRmIChzdGRlcnIsIF8o
IkludmFsaWQgY29tbWFuZCAlcy5cbiIpLCBhcmcpOwotLSAKMi4zOS4yCgo=
--0000000000004dbc050613b871c8
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--0000000000004dbc050613b871c8--

