Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8BE46CA101E
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 00:27:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skuuD-0002sv-0v; Sun, 01 Sep 2024 20:26:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuuB-0002sR-8S
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:26:51 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1skuu9-00065L-SA
 for grub-devel@gnu.org; Sun, 01 Sep 2024 20:26:51 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2f3fea6a0a9so32551931fa.0
 for <grub-devel@gnu.org>; Sun, 01 Sep 2024 17:26:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725236808; x=1725841608; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=YOb3fUJ/WEGACemH5yg7zTqCMfEpVTQTFY+sVFUqnOg=;
 b=I2e5PB0cFLF7/qcDsIfFRhzm4N9Y3yFGtA15plS2IBi4bXCuQ6jPeqKM5bsECpa9Hl
 2QZ6YERnFmq/SY7sZuUIOBnq92Guim5xCD6Y5l5wesLweE0eHldcLkLNkVMSnw/3D94f
 nrpDSP0dnTv0m70PHde70Vdhe+JPeThK0W2JivVwhLclyZmgXeM9oQRr9hrRyV2SPRTP
 Y2AQAkXQjnIpRTwtHi7yppT1lGZhwel3ime5KfKPzZIycYN5oC/E+SkDouHD4/GHo7gT
 A2nKssgArqcHiVKD2Co95RstTijjiWRS7K0bYzl8flj6ahaKqddzT4E7lXdB/cVPvBNI
 lMAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725236808; x=1725841608;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=YOb3fUJ/WEGACemH5yg7zTqCMfEpVTQTFY+sVFUqnOg=;
 b=FudHkPJDl/zQJab3W5G2RU7KhU96uAwfOFSzVXNJywbNxWmftJO6OTUrhRpDqaTt7V
 5dt5GvpBsfLRZV/q/DgCtPJgYA5XPNsFmUbl9P7Tlt3Ocud1q/urgUamiG1yURhJVLb9
 g4c0Nc4hwQ1eFre6xXSZ+dB1fmd+TUe0NTEHfwx877kiGO8fGVoKM45bCJ4OD8GAPCtc
 RUNneNRhmNt4DR+kBOkIUI4jJJRidyNobPZmPUtiLy+1oKFe3Z8/r/XsQJIEVAU+36Bw
 TtminGjiBFEDp68jeKSbtrGsxoTmHZAI7I3+czoQ5aClT8QLiq2jI1jdWkdnjCCw1Jxt
 e7Gw==
X-Gm-Message-State: AOJu0Yxhw6blrpp9SRMJuRf30JBkN3ojjGISnNrZiMYrQ6iV9Jn5SKG1
 6lweRhqMQI2WYeWRdzx02FXD7xczSmFdbIVZl/YOOPbf+mRoD2tjamA0lsMTS0yzLzpD5sRoH3z
 le0+nJ1dVbv499L3QN81iL2c7AkmVUQ==
X-Google-Smtp-Source: AGHT+IFcPgh8TP59kM/C320CZIWtHKnUxZuhVTC8IBQ0uObKvjsb9bWjDXGGN7dY8IE5Dr3mdz2+/+5tTSncI/8O1Hw=
X-Received: by 2002:a2e:851:0:b0:2f3:f287:17df with SMTP id
 38308e7fff4ca-2f61e0cc157mr24152071fa.20.1725236807349; Sun, 01 Sep 2024
 17:26:47 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 2 Sep 2024 03:26:35 +0300
Message-ID: <CAEaD8JNYc4BrfB_7sNUpDJkdRV01TK29H3QtLRBDjZyXuH_nFw@mail.gmail.com>
Subject: [PATCH 0/6] Fix Yeeloong 2F support
To: The development of GRUB 2 <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::235;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x235.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBzZXJpZXMgb2YgcGF0Y2hlcyBmaXhlcyBjb21waWxhdGlvbiBhbmQgcnVubmluZyBvbiBZ
ZWVsb29uZyAyRgp3aXRoIG5ldyBHQ0MuCkNsYW5nIGlzIG5vdCBzdXBwb3J0ZWQgYXMgaXQgZmFp
bHMgdG8gY29tcGlsZSBmb3IgbWlwczMgYXJjaGl0ZWN0dXJlCgotLSAKUmVnYXJkcwpWbGFkaW1p
ciAncGhjb2RlcicgU2VyYmluZW5rbwoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3Jn
Cmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
