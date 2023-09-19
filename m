Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 96681CD5BCD
	for <grub-devel@archiver.kernel.org>; Tue, 19 Sep 2023 14:31:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qibkV-00026n-4a; Tue, 19 Sep 2023 10:30:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <oagvozd@gmail.com>) id 1qiZJB-0007hu-9W
 for grub-devel@gnu.org; Tue, 19 Sep 2023 07:54:25 -0400
Received: from mail-oa1-x30.google.com ([2001:4860:4864:20::30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <oagvozd@gmail.com>) id 1qiZJ9-0006yx-Km
 for grub-devel@gnu.org; Tue, 19 Sep 2023 07:54:25 -0400
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-1d6b4735158so1479764fac.0
 for <grub-devel@gnu.org>; Tue, 19 Sep 2023 04:54:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1695124461; x=1695729261; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Z7T0yBlbI652ZfYpIeN05t3nus1BRV4d/8w7ZU+zLUw=;
 b=iELIpt0VPJKodiym3GDjE+zigUMKF0ENKRFdWi2WF7AQRN/cjDfbfDyP43ZmZJUMIQ
 ze/K1PUYcZkeCYBqQSPPWfERmFWwCyslzz7GHcWOKXqoPsdTTBrUdlCNJCnHzX80zADU
 wvR+Ev+u5O5uR9XoegVAJqa+OL+C3JUz0POCnsTp7nvZ6r7r2TENmJwuzVWT8tIi87rL
 hzPd79ae38w6NIb+fthyl7n4ytZoYbS7p4CjpcpnO+eCLXgLkJ04AJn8GG3C4FatHpuk
 UGccKWipboATMV9Nx+5NHqMmYqRTQ0mCyxDx2HU9FKakXprP4yol/vRCd1kt6L6+Gl0A
 dptQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1695124461; x=1695729261;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Z7T0yBlbI652ZfYpIeN05t3nus1BRV4d/8w7ZU+zLUw=;
 b=H2AfEaBBBr5ce85G4bsz+NRs52trJ78IskRME5KuAPpXP5zZBQGy1L5DPuqclzmjFy
 Ae2y0SDCTGeEKUO9QIdXWMCeJ5yGyT0fksC8iRKMJG/KDfXF2ecFe8ukV4ZsKiN5tMFV
 uH1LgihGhW2/RIHE8uuu8y1FOyF4JznRWicW4Jq37rnVyQYWFEHL1L18S2iiSY0837WD
 EnMOPzORIU9Gsy3rkVV/8K6YCiQBLSXnAn9gdyCZZfcL5UxeoXDWttWhTY+CKh+cFVJU
 U/j5psKHhwIVwECGbBaeZYX30PXDcpW50MAJL6c6dgWBguEnS4w8yZlBOPtG+2CCcrJi
 8jEg==
X-Gm-Message-State: AOJu0YxMWS6Z0Yfq7N18labE3PWvfi6OlgxtorCC7Jk/3zY3cAAI3AeE
 Z2R6/oZUIqG9LKZNPdovOP4O4HW/+n5a+kh21Gxc7cZ2Ojk=
X-Google-Smtp-Source: AGHT+IGOygrITUkOSTDMziFc/HTASUzuRWUdgxfA9Qwb2on5V48ie5C58jA1Cdq1HF8F4PbZaMARJuiF6u3idmYeOvU=
X-Received: by 2002:a05:6871:282:b0:1bf:42a8:2cd2 with SMTP id
 i2-20020a056871028200b001bf42a82cd2mr1513164oae.25.1695124461298; Tue, 19 Sep
 2023 04:54:21 -0700 (PDT)
MIME-Version: 1.0
From: Meridoff <oagvozd@gmail.com>
Date: Tue, 19 Sep 2023 14:54:10 +0300
Message-ID: <CAFfuDwzx_Mbzy75G-U35_bMr6FXgnMPMCKcS8ra4dq6eKUarqw@mail.gmail.com>
Subject: Load_env in EFI and Bios modes
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2001:4860:4864:20::30;
 envelope-from=oagvozd@gmail.com; helo=mail-oa1-x30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 19 Sep 2023 10:30:45 -0400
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
Content-Type: multipart/mixed; boundary="===============5386458518417448271=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5386458518417448271==
Content-Type: multipart/alternative; boundary="0000000000005da9970605b4eb9e"

--0000000000005da9970605b4eb9e
Content-Type: text/plain; charset="UTF-8"

hi, grubbies
if load_env is used without arg with root set to VFAT partition I have
different logic of this command:

1.For EFI VirtualBox machine: fat detected ok and load_env uses its grub
vars
2.For BIOS VirtualBox machine: when load_env is exceuted I see message "fat
detection FAILED" and load_env dontwork

Problem solved when used arg "--file /boot/grubenv" (here my grubenv lies)

FIX this AS SOON AS POSSIBLE!!!!

PS: What a bullshit software are you writing???  For more of 10 years of
writing such a stupid bugs it your code...Shameful..

--0000000000005da9970605b4eb9e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>hi, grubbies <br></div><div>if load_env is used witho=
ut arg with root set to VFAT partition I have different logic of this comma=
nd:</div><div><br></div><div>1.For EFI VirtualBox machine: fat detected ok =
and load_env uses its grub vars</div><div>2.For BIOS VirtualBox machine: wh=
en load_env is exceuted I see message &quot;fat detection FAILED&quot; and =
load_env dontwork <br><br></div><div>Problem solved when used arg &quot;--f=
ile /boot/grubenv&quot; (here my grubenv lies)<br></div><div><br></div><div=
>FIX this AS SOON AS POSSIBLE!!!! <br></div><div><br></div><div>PS: What a =
bullshit software are you writing???=C2=A0 For more of 10 years of writing =
such a stupid bugs it your code...Shameful..<br></div></div>

--0000000000005da9970605b4eb9e--


--===============5386458518417448271==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5386458518417448271==--

