Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 01EFCCA0EE4
	for <grub-devel@archiver.kernel.org>; Sat, 23 Aug 2025 15:36:16 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1upqHZ-0005tP-Iy; Sat, 23 Aug 2025 11:35:53 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upqHX-0005rx-Na
 for grub-devel@gnu.org; Sat, 23 Aug 2025 11:35:51 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1upqHV-0005Tj-Jt
 for grub-devel@gnu.org; Sat, 23 Aug 2025 11:35:50 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-afcb7a3ee3cso449580666b.2
 for <grub-devel@gnu.org>; Sat, 23 Aug 2025 08:35:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755963347; x=1756568147; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=aIWzjb/1K5lQKxRuJoDgmPxhoBqeTx+b8TbvKxXi+x0=;
 b=P9qaNbA0hEclZRQ3hMtpJSO0W7an8qVZfkraN4akBH+4OoHVO5ypZMh12U/GbnvNYn
 IoOXSwlZFKd26YMNEXuOFmjp+CMqo/A7gUzzBHhA7UhmAZQ2nOzadIgUTCjQ4g9itDSa
 iRRW+yzSxjZMT70lJkO+bXuYwvaqfrj3wzJSAljzue5JAjrtMQHg4WBVFNIMGzB4mdJ9
 WocI1yLlL1RWw3Pd4iGKsdqBBq3KV1xOMy3dAd9vFzilRpwiIz7j4otzHG8b5tYeQofF
 blceTOdMYslQKZLRtWbkguDQ305AYiwQ+FsMLSWTtW9uNGBkFBAOPkmbuKv/uqSnuWH4
 sz2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755963347; x=1756568147;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=aIWzjb/1K5lQKxRuJoDgmPxhoBqeTx+b8TbvKxXi+x0=;
 b=nxK+2iJk4VXGrXoQRK+BLpeRhpluQpVkXciqcB8UbBYTWnLb18P20Ww9kGVCRpjpx9
 zkohTJfiwf69cTauL8MbZeiXjrmSUEUzf5VmJha6+4RN41ZYuwRgHaefMtACuVr6Wvgg
 cKqg2ipN+yyasBgb+Zhc/GwLg1jEuYseee1tlbSuxB3HXXGplNoFw5WHktPSVeQnzrHS
 cqi+0PqxLPFjHS1Jyei62KsE3+VsmatbH+EC46hwxYbyCzwOoBaCl9bwikw+cWC6DNpm
 8cNozj6Y25Vm+m3RJyyEFsg/sz4vi2O6JS4WUcyMwKhMPyZAzEn+r5Y2kjxjf/j2hfd7
 F2/g==
X-Gm-Message-State: AOJu0Yw/xdzDs1lm0OOH3aehcTULfU60StAPYOKWnhiU3iAL3sD5N1JW
 qTHtKpKg+MLrXorDc0wL6huBYIW1MeGml6J90WItfh7CvPorPeQ9VdyYKBFk+yMA0LXQgt5gDIJ
 66gAz0GISyVqblwyNlLkaSOtya2LMdnTifQ==
X-Gm-Gg: ASbGncvO3FqTimhJ1QOf9fVhY1FieNPADeizqrzn0ObpKLF0tq5+58hTFtiNkzdhBYd
 Gy4nTdzRLpQ2VGYt/ZTjcHaqBl0FkskOsTYBNtmV/v7gZbAixFIahO5qkxkaFUBQHv/Co9wr6fc
 5xhJ6w2YkiyhPiRH65ogJSnZw5+nN1gek1FRPNmLsIWuSIwGnrfjUtit8joZVzzTEyMyrYFN+ur
 +MiFmg=
X-Google-Smtp-Source: AGHT+IFYj4qSC/sWCA9o+TuW28gmZWjmlszoZu1UdHuwClR57pNHuTC6aDVZzZRK6bCO9ZK5o88vSnwqSgHyHBpYgFo=
X-Received: by 2002:a17:907:9486:b0:afc:d3f2:6061 with SMTP id
 a640c23a62f3a-afe2901655amr659430466b.14.1755963347422; Sat, 23 Aug 2025
 08:35:47 -0700 (PDT)
MIME-Version: 1.0
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sat, 23 Aug 2025 10:35:36 -0500
X-Gm-Features: Ac12FXwTwBm4_WkiS9Tj6p0cQqk2qcDhGLg-JmHAb9Ilg1GcuxsO20dx_w1CiNg
Message-ID: <CA+04=DYFyHdjOWneu+dqjJsUp6Ho8hkynq=WzORMk5OSGmRU4Q@mail.gmail.com>
Subject: Doc Improvements - GRUB Stack Protector and NX Support?
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============7001751236955828195=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7001751236955828195==
Content-Type: multipart/alternative; boundary="0000000000008fd23e063d0a13c3"

--0000000000008fd23e063d0a13c3
Content-Type: text/plain; charset="UTF-8"

Hello,

I'm taking a pass through updating the GRUB docs prior to the 2.14 and
wanted to make sure the Security section was as complete as possible.

I had some questions I was wondering if anyone knew -
1. I see an option for stack protector during the configure stage, is this
officially supported / known to work?
2. There were some additions to support NX over the last couple years, is
that officially working / supported - and any special things needed to
enable it on a supported platform?
3. Any other new security topics I should try to cover (recent TPM related
improvements already appear to be captured)?


Thanks!
Andrew

--0000000000008fd23e063d0a13c3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br><div><br></div><div>I&#39;m taking a pass throug=
h updating the GRUB docs prior to the 2.14 and wanted to make sure the Secu=
rity section was as complete as possible.</div><div><br></div><div>I had so=
me questions I was wondering if anyone knew -</div><div>1. I see an option =
for stack protector during the configure stage, is this officially supporte=
d / known to work?</div><div>2. There were some additions to support NX ove=
r the last couple years, is that officially working / supported - and any s=
pecial things needed to enable it on a supported platform?</div><div>3. Any=
 other new security topics I should try to cover (recent TPM related improv=
ements already appear to be captured)?</div><div><br></div><div><br></div><=
div>Thanks!</div><div>Andrew</div></div>

--0000000000008fd23e063d0a13c3--


--===============7001751236955828195==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7001751236955828195==--

