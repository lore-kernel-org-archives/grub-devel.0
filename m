Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8C107D46C1C
	for <grub-devel@archiver.kernel.org>; Fri, 30 Jan 2026 06:33:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vli46-0004Hp-V8; Fri, 30 Jan 2026 01:33:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jinkangkang1@gmail.com>)
 id 1vli42-0004H9-BG
 for grub-devel@gnu.org; Fri, 30 Jan 2026 01:33:09 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <jinkangkang1@gmail.com>)
 id 1vli40-0005xD-TL
 for grub-devel@gnu.org; Fri, 30 Jan 2026 01:33:06 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-81dab89f286so896782b3a.2
 for <grub-devel@gnu.org>; Thu, 29 Jan 2026 22:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1769754782; x=1770359582; darn=gnu.org;
 h=mime-version:msip_labels:content-language:accept-language
 :message-id:date:thread-index:thread-topic:subject:to:from:from:to
 :cc:subject:date:message-id:reply-to;
 bh=sp6mckWu8O25RHjJDySabtGxmBXlFmoJ1soefz8KSfE=;
 b=ib/ooDcNdX14q8IqkUHk22ZT4vsxUFdJ7NPMw363P08Swirc6IqW4m3EbrrlygxzEN
 uJifpUMz7JSa4WWVZQOH9B3JUTJT2X4k+K4r7un/BCIi29GEaNlfNNpbRhIHDbQXWybn
 nP56iCZ247t+2taeatTfzNwM7aONi7ilUZB9UJ7AhqHU6lLK9bKWmXLopsJBYKEs9FPm
 h29+NVKXYQ6yoff5pJeYBQhEU9/tLhrHyY9ZrvvBnL32Ljq766IcZLebGRO4ZIxVNu2S
 HZIZNa2Dq28URtlUzwS1hKOBtJGbvIAXnC+LwFsktXix/Q9OwhXqu8Wvi3FihievVkI5
 GHOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1769754782; x=1770359582;
 h=mime-version:msip_labels:content-language:accept-language
 :message-id:date:thread-index:thread-topic:subject:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=sp6mckWu8O25RHjJDySabtGxmBXlFmoJ1soefz8KSfE=;
 b=ZoAcPgHVdOMy+VsmMHmfPUQfIklgmPvuUqOw78bUlxU18COHG7w3FEGEP9aAZUojTU
 BNHm+AyoLPxwgefWufGk6lv32WrHffMCUeXvYXO7x6hcHuvGVyYbkm+SPl2dIh5Nk5Tl
 Xn/8vmUP0F4wAx3Xjp66uclU+XXKn8OSMb3P6Cve6LQWO9g6rQgnXiBnkMGi/8puQ1nz
 SaLgYuQk9QmcwqHG6ITFqFdR2ZMUTWNMeYOjXMthkq4PJ61IxFPTD1q9adTmgsg8PtBB
 G9ooXrRHtYFfQsQT0hzeVkaNUsPkyUju8M9xzQdDc98IMgvI9/0wkSWmRDcJNQw+/o6h
 GUzg==
X-Gm-Message-State: AOJu0Yy/m7RTepFntGL5Ygg+TZ3oPWq8j8yp9PaOKczdOGmhkWwoUCpd
 hTXvgLlz+E6V3zmi5YLgwYvfuH1sH6iu4hUSOju7OJL5xDt5cTFgxogleEBZqXCaIxg=
X-Gm-Gg: AZuq6aK3jJbfCbIwaC1q22jdGJ+6LIv460lgARn4ZFmrj9c0wIvoHL2naxwr0AfQI5L
 oO4AYFZEXSvAK43vhkpSdxVCpYBfcsQVCXsyXkKD5ae8XPhLM7ls6QwwGdjZmRfnEVtZgBG73yL
 Bcnfpc8u63nAtJ8vnCgSng3HHRCdVSHYJBm9wbqRSmIfLBfWM/gIF9Ib91Sw9yk2QPPuMvEiHUK
 43U5uWrKM+k/zum7V9MW90XG8VzztfYR+1YGeaNjwSkUGcriEFck5euj6ReOgqzG703lYmJA4pX
 wXSUQbQz8MwSnc59hs+oov2dxxesPoi1/TLaB+8rlEmA47e0MA6NiIUofUwZ58NXJnFY+MbdSy5
 Kw15swEaDs5FjobjSxxzzx6lzN6p3JwEUicQfBiSJqjOxnpcj1GgyuydWMYMsA/2rFMcLOajRCU
 v7d/mFClDeg101likiRzROeIo/6R1AZRhjgeXyRMtsUDobAViKblruNf1S5VylMdOMjD3X/mONF
 KO/YA==
X-Received: by 2002:a05:6a00:1584:b0:821:8ebc:2899 with SMTP id
 d2e1a72fcca58-823aa3fd932mr1438117b3a.7.1769754782362; 
 Thu, 29 Jan 2026 22:33:02 -0800 (PST)
Received: from SEWP216MB3096.KORP216.PROD.OUTLOOK.COM ([2603:1046:c07:100d::5])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-82379c22672sm7105002b3a.51.2026.01.29.22.33.01
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Jan 2026 22:33:01 -0800 (PST)
From: kangkang jin <jinkangkang1@gmail.com>
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: [PATCH] commands/linux: verify kernel file size
Thread-Topic: [PATCH] commands/linux: verify kernel file size
Thread-Index: AQHcka9XNV2h5BW3zkSqdzxr2IuE2g==
X-MS-Exchange-MessageSentRepresentingType: 1
Date: Fri, 30 Jan 2026 06:32:59 +0000
Message-ID: <SEWP216MB3096BAD0CF713035153CAC18A19FA@SEWP216MB3096.KORP216.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-Exchange-Organization-SCL: -1
X-MS-TNEF-Correlator: 
X-MS-Exchange-Organization-RecordReviewCfmType: 0
msip_labels: 
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=jinkangkang1@gmail.com; helo=mail-pf1-x435.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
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
Content-Type: multipart/mixed; boundary="===============2639698692581360524=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============2639698692581360524==
Content-Language: en-US
Content-Type: multipart/alternative;
	boundary="_000_SEWP216MB3096BAD0CF713035153CAC18A19FASEWP216MB3096KORP_"

--_000_SEWP216MB3096BAD0CF713035153CAC18A19FASEWP216MB3096KORP_
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

An incorrect patch, please ignore it



--_000_SEWP216MB3096BAD0CF713035153CAC18A19FASEWP216MB3096KORP_
Content-Type: text/html; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

<html>
<head>
<meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3Diso-8859-=
1">
<style type=3D"text/css" style=3D"display:none;"> P {margin-top:0;margin-bo=
ttom:0;} </style>
</head>
<body dir=3D"ltr">
<div style=3D"margin: 0px; padding-bottom: 20px; min-width: 0px;">
<div style=3D"margin: 8px 0px 0px;" id=3D":tt">
<div id=3D":ts">
<div id=3D"avWBGd-17">
<div style=3D"direction: ltr; text-align: left; text-indent: 0px; line-heig=
ht: 1.5; font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, Calib=
ri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
An incorrect patch, please ignore it</div>
</div>
</div>
</div>
<div id=3D"avWBGd-18"></div>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
<div style=3D"font-family: Aptos, Aptos_EmbeddedFont, Aptos_MSFontService, =
Calibri, Helvetica, sans-serif; font-size: 12pt; color: rgb(0, 0, 0);">
<br>
</div>
</body>
</html>

--_000_SEWP216MB3096BAD0CF713035153CAC18A19FASEWP216MB3096KORP_--


--===============2639698692581360524==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============2639698692581360524==--

