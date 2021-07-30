Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1m9dJN-0001C7-Dc
	for mharc-grub-devel@gnu.org; Fri, 30 Jul 2021 20:57:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32936)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlmgr@proulx.com>) id 1m9XQO-0003fP-11
 for grub-devel@gnu.org; Fri, 30 Jul 2021 14:40:00 -0400
Received: from havoc.proulx.com ([96.88.95.61]:51754)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlmgr@proulx.com>) id 1m9XQM-0001RO-N2
 for grub-devel@gnu.org; Fri, 30 Jul 2021 14:39:59 -0400
Received: by havoc.proulx.com (Postfix, from userid 1027)
 id 977A74D6; Fri, 30 Jul 2021 12:39:57 -0600 (MDT)
Authentication-Results: havoc.proulx.com;
 dkim=fail reason="signature verification failed" (2048-bit key;
 unprotected) header.d=gmail.com header.i=@gmail.com header.b="VMvLfb4J"; 
 dkim-atps=neutral
Resent-From: Mailing List Manager <mlmgr@proulx.com>
Resent-Date: Fri, 30 Jul 2021 12:39:57 -0600
Resent-Message-ID: <20210730183957.GA6274@havoc.proulx.com>
Resent-To: grub-devel@gnu.org
Received: from eggs.gnu.org ([2001:470:142:3::10]:43698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <movsestovmasyan10@gmail.com>)
 id 1m9Vn6-00075f-1H
 for grub-devel@gnu.org; Fri, 30 Jul 2021 12:55:20 -0400
Received: from mail-io1-xd36.google.com ([2607:f8b0:4864:20::d36]:40853)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <movsestovmasyan10@gmail.com>)
 id 1m9Vn4-0007dO-JS
 for grub-devel@gnu.org; Fri, 30 Jul 2021 12:55:19 -0400
Received: by mail-io1-xd36.google.com with SMTP id m13so12203288iol.7
 for <grub-devel@gnu.org>; Fri, 30 Jul 2021 09:55:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=Sm7OgLUWZyAiRckf7+DKu2d+SU3XVnPJO/GTG3SCMhc=;
 b=VMvLfb4J7i4MPJBoDxRik4pivcpZpRufJtwuotUl4ue/UkgeIPrAyRt9K/j9dYCEz9
 FNDw/ZJwH+93iS3wsd1ZLc3wBAUfde8393xmfqElpxfKV1g+x+osV7dKh9ac9ddC+JOr
 TqisBqLjuf+LHBySq1tAdx1Oqn+fSS/zXFujcj3thhoZihPQA7eEklo2DGxdTnWRKZXc
 +CMf9uBeoTSrmmg+xNEV6nu32Z5qkxuPHDDmb0pxQyXIyeySZZ13wsTuY5c8X1jkwS8V
 MKIvBKnVw2/a6YGWDWE3G0EAbuzOJTQdFa+REcOHn83l64OTK3KPCfBlCIjqmggUlRlg
 FYAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=Sm7OgLUWZyAiRckf7+DKu2d+SU3XVnPJO/GTG3SCMhc=;
 b=Tv1c1ZOPkBOrUcNMncE3ePpScYDVQOzBPGGxzlr5sHGfBap/AvoG5lk1kCwYy3S94G
 a7MhIG7KcfRqGc/KBSuSIzpan+35qMVP/CAPJpL7XJisqv2+2folJGo39FrCXB1fDnMV
 WLkUgeQvy8vA/O5TYFXynJA9b0svyZ4H5H8lsbQGU9l6I4o19X2iHQHHw6BnfpVDUsen
 zoYGNk3mzKTzTdEcObBlLEslrYAuR9dTEnDg+5crleqGBH47Obln3CMUNqNlY8bnskv0
 6sI3t32lBfiCqIyJT0HEvsNHFPFnvphrrQi364EXvHkyvKIjuDMVpJnAt4n/MQBNp5dH
 0JPA==
X-Gm-Message-State: AOAM533wKH8moNIVj9I1/oO57K737p9yZK1kH9hH6K+KxJcT2wstNvUf
 NipG6srtXXYdyccmcbFbs1ctyVUSEhYOKcJZSfQQbc60U7QZDA==
X-Google-Smtp-Source: ABdhPJwlnIhAvPsoZvrikkOm2O3NCx6U9tTPTu6niaBNZvMk1rA8sB1QhNbnQ65f2KFhy3a2IyOMzYDQEjR3atn6RjU=
X-Received: by 2002:a6b:c9d3:: with SMTP id z202mr3047428iof.44.1627664116965; 
 Fri, 30 Jul 2021 09:55:16 -0700 (PDT)
MIME-Version: 1.0
From: Movses Tovmasyan <movsestovmasyan10@gmail.com>
Date: Fri, 30 Jul 2021 20:55:06 +0400
Message-ID: <CAHgYUEkCe=xf1y6KaMwZa7bWP5DRevMEwLgf6icwk03O8kChUg@mail.gmail.com>
Subject: Bug#991691: Possible CVE-2014-5461 in grub2
To: grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="00000000000081c84e05c85a153d"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d36;
 envelope-from=movsestovmasyan10@gmail.com; helo=mail-io1-xd36.google.com
X-Spam_action: no action
X-Bogosity: Spam, tests=bogofilter, spamicity=1.000000, version=1.2.4
X-CRM114-Status: SPAM  (  -5.07  )
Received-SPF: pass client-ip=96.88.95.61; envelope-from=mlmgr@proulx.com;
 helo=havoc.proulx.com
X-Spam_score_int: 31
X-Spam_score: 3.1
X-Spam_bar: +++
X-Spam_report: (3.1 / 5.0 requ) BAYES_50=0.8, DKIM_ADSP_CUSTOM_MED=0.001,
 DKIM_INVALID=0.1, DKIM_SIGNED=0.1, HEADER_FROM_DIFFERENT_DOMAINS=0.248,
 HK_RANDOM_ENVFROM=0.998, HTML_MESSAGE=0.001, NML_ADSP_CUSTOM_MED=0.9,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 30 Jul 2021 20:57:08 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 30 Jul 2021 18:40:00 -0000

--00000000000081c84e05c85a153d
Content-Type: multipart/alternative; boundary="00000000000081c84b05c85a153b"

--00000000000081c84b05c85a153b
Content-Type: text/plain; charset="UTF-8"

Package: grub2
Version: 2.02~beta3-5+deb9u2
Tags: patch

grub2 uses the obsolete version of minilua
(single-file port of Lua) which has CVE-2014-5461
Patch attached below.

--00000000000081c84b05c85a153b
Content-Type: text/html; charset="UTF-8"

<div dir="ltr">Package: grub2<br>Version: 2.02~beta3-5+deb9u2<br>Tags: patch<br><br>grub2 uses the obsolete version of minilua<br>(single-file port of Lua) which has CVE-2014-5461<br>Patch attached below.<br></div>

--00000000000081c84b05c85a153b--

--00000000000081c84e05c85a153d
Content-Type: application/octet-stream; name=patch
Content-Disposition: attachment; filename=patch
Content-Transfer-Encoding: base64
Content-ID: <f_krql58ii0>
X-Attachment-Id: f_krql58ii0

Y29tbWl0IGQ3NWFkNzc0YTkyYmQ3ZGUwYjk0NDhiZTNkNjIyZDdhMTNiN2FmMjcKQXV0aG9yOiBZ
b3NzaSBHb3R0bGllYiA8eW9zc2lnb0BnbWFpbC5jb20+CkRhdGU6IE1vbiwgMzEgQXVnIDIwMjAg
MTc6NDI6NDYgR01UCgpCYWNrcG9ydCBMdWEgNS4yLjIgc3RhY2sgb3ZlcmZsb3cgZml4LiAoIzc3
MzMpCgpUaGlzIGZpeGVzIHRoZSBpc3N1ZSBkZXNjcmliZWQgaW4gQ1ZFLTIwMTQtNTQ2MS4gQXQg
dGhpcyB0aW1lIHdlIGNhbm5vdA0KY29uZmlybSB0aGF0IHRoZSBvcmlnaW5hbCBpc3N1ZSBoYXMg
YSByZWFsIGltcGFjdCBvbiBSZWRpcywgYnV0IGl0IGlzDQppbmNsdWRlZCBhcyBhbiBleHRyYSBz
YWZldHkgbWVhc3VyZS4KCgpkaWZmIC0tZ2l0IGEvZGVwcy9sdWEvc3JjL2xkby5jIGIvZGVwcy9s
dWEvc3JjL2xkby5jCi0tLSBhL2RlcHMvbHVhL3NyYy9sZG8uYworKysgYi9kZXBzL2x1YS9zcmMv
bGRvLmMKQEAgLTI3NCw3ICsyNzQsNyBAQCBpbnQgbHVhRF9wcmVjYWxsIChsdWFfU3RhdGUgKkws
IFN0a0lkIGZ1bmMsIGludCBucmVzdWx0cykgewogICAgIENhbGxJbmZvICpjaTsKICAgICBTdGtJ
ZCBzdCwgYmFzZTsKICAgICBQcm90byAqcCA9IGNsLT5wOwotICAgIGx1YURfY2hlY2tzdGFjayhM
LCBwLT5tYXhzdGFja3NpemUpOworICAgIGx1YURfY2hlY2tzdGFjayhMLCBwLT5tYXhzdGFja3Np
emUgKyBwLT5udW1wYXJhbXMpOwogICAgIGZ1bmMgPSByZXN0b3Jlc3RhY2soTCwgZnVuY3IpOwog
ICAgIGlmICghcC0+aXNfdmFyYXJnKSB7ICAvKiBubyB2YXJhcmdzPyAqLwogICAgICAgYmFzZSA9
IGZ1bmMgKyAxOwo=
--00000000000081c84e05c85a153d--


