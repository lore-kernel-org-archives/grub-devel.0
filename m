Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 380EFC4707C
	for <grub-devel@archiver.kernel.org>; Fri, 12 Jan 2024 21:42:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rOPHn-00056B-8Z; Fri, 12 Jan 2024 16:41:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <itxakaserrano@gmail.com>)
 id 1rOKrK-0007DR-7R
 for grub-devel@gnu.org; Fri, 12 Jan 2024 11:58:18 -0500
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <itxakaserrano@gmail.com>)
 id 1rOKrI-00088V-Il
 for grub-devel@gnu.org; Fri, 12 Jan 2024 11:58:17 -0500
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2cd1a1c5addso77268891fa.1
 for <grub-devel@gnu.org>; Fri, 12 Jan 2024 08:58:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1705078694; x=1705683494; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=VgTs+QqBZfG8hpM3JxV2Qo8NA/I8RtcXzTHE37lbiA4=;
 b=Z0gkw4ZSBGka8GM7Lik9kz8tbwG6qOiHbjuO1bniZRvFvoA/3niz3W3KuLPZLLC6/k
 OFyrawCg1YtFK+JaF+yCJSQK/UYqwUpW3nszz3DRdm9knlVzIUxfeZIgcTGTeGcdEFQC
 jNEADdNBqclLFCsxBCiybocceEKEyv2YwLRjZYN44sTtGqMoP0RbG4IcNiwmau9wzuVR
 3NIjknTHir6jaVJ3dqhtsiWgB7WauTbwkdVhFa9vsAXWRzXIy6qgvv8AzBbZPOK1EdrA
 B4yj86j6mlALqTBthF3Fg1+5jgWEgge1y4794nKIzlEQ4MNSRK9VDOl+PA/yd07bJBjk
 PSoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705078694; x=1705683494;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=VgTs+QqBZfG8hpM3JxV2Qo8NA/I8RtcXzTHE37lbiA4=;
 b=mu4wK9ALYVaVgS4u9jAnTpwkt1/tP1bmTSFT7XW/TdFFWYPZ5elixgWd6Ds/ub1Ih1
 NHU7WTNp3t6jV3/m10I5kg/+MbXUPaNU4u/m5eGwafE2A4Baa7t3inTcDyBDgJZ8NpTe
 LyoPLh2LtE9laGGd6/Ze+kJUyOmyTn4H9A984HfM9ILGUmcR4/Dx1m6n+v+NmY36GXdk
 W8bS78YSOxQxziEHy3sPJMPszwJs2teUUChSPCpX8oLh8eDwOWAEjsGUdYWlEaFdf+XA
 p8/7FkgsijysRygiV+yBvNN29B+dd6XZb3HFc5auMi0GE7X3TKuZghFXEW94IwULTNJN
 +vPw==
X-Gm-Message-State: AOJu0YzT3FLdWqs6iY4zvoYEewnJp709i1dY56WwnE+9PYWlVtPHIDSW
 GPKGHP9i+OcDNrj+opphB+vVkndKPFaIicE//AU4BG4HtSs=
X-Google-Smtp-Source: AGHT+IFQrcf8WXB5nvcQVhhvs6mD3yuuTvbVezYrVjA1ySUslJ/24gV9SD1jClEDjCVugiuF3Xr5WraervBuGE822ec=
X-Received: by 2002:a2e:b751:0:b0:2cc:5c93:7f66 with SMTP id
 k17-20020a2eb751000000b002cc5c937f66mr785061ljo.64.1705078693540; Fri, 12 Jan
 2024 08:58:13 -0800 (PST)
MIME-Version: 1.0
From: Itxaka serrano <itxakaserrano@gmail.com>
Date: Fri, 12 Jan 2024 17:58:02 +0100
Message-ID: <CALzkbDDTz5JayD+OE3gNznQchdckN6QFVrtHWaXaLGanVi4aoA@mail.gmail.com>
Subject: grub shell: unkown commands alwasy exit with zero code
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::233;
 envelope-from=itxakaserrano@gmail.com; helo=mail-lj1-x233.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 12 Jan 2024 16:41:52 -0500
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
Content-Type: multipart/mixed; boundary="===============7814405489985461604=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7814405489985461604==
Content-Type: multipart/alternative; boundary="000000000000d7b870060ec29172"

--000000000000d7b870060ec29172
Content-Type: text/plain; charset="UTF-8"

Hey all,

I opened a bug because this behaviour doesnt seem correct to me:

https://savannah.gnu.org/bugs/?65154


Example:

grub> hello
error: ../../grub-core/script/function.c:119:can't find command `hello'.
grub> echo $?
0


Kind of weird because on the code it seems like its returning a
GRUB_ERR_UNKNOWN_COMMAND which should not be zero. I had a quick look and
maybe its becuase on line 1018 of grub-core/script/execute.c we print the
error but always return 0
https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/script/execute.c#n1018

Is this expected behaviour or is it a mistake and we should not only print
the error but return the actual error?

Cheers,
Itxaka

--000000000000d7b870060ec29172
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hey all,</div><div><br></div><div>I opened a bug beca=
use this behaviour doesnt seem correct to me:</div><div><br></div><div><a h=
ref=3D"https://savannah.gnu.org/bugs/?65154">https://savannah.gnu.org/bugs/=
?65154</a></div><div><br></div><div><br></div><div>Example:
<br>

<br>
grub&gt; hello
<br>
error: ../../grub-core/script/function.c:119:can&#39;t find command `hello&=
#39;.
<br>
grub&gt; echo $?
<br>
0 <br></div><div><br></div><div><br></div><div>Kind of weird because on the=
 code it seems like its returning a=20
GRUB_ERR_UNKNOWN_COMMAND which should not be zero. I had a quick look=20
and maybe its becuase on line 1018 of grub-core/script/execute.c we=20
print the error but always return 0 <a href=3D"https://git.savannah.gnu.org=
/cgit/grub.git/tree/grub-core/script/execute.c#n1018">https://git.savannah.=
gnu.org/cgit/grub.git/tree/grub-core/script/execute.c#n1018</a></div><div><=
br></div><div>Is this expected behaviour or is it a mistake and we should n=
ot only print the error but return the actual error?</div><div><br></div><d=
iv>Cheers,</div><div>Itxaka<br></div></div>

--000000000000d7b870060ec29172--


--===============7814405489985461604==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7814405489985461604==--

