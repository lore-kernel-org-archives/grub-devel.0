Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7N3U-0000Dn-2d
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 12:30:04 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42425)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7N3S-0000DV-F9
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:30:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7N3F-0004LG-T4
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:29:50 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:44755)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7N3F-0004EI-ID
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:29:49 -0400
Received: by mail-ed1-x533.google.com with SMTP id x10so2162668edh.11
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 09:29:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=Fo40TMf4lm/kJcJs+qaWjWP7UAv+ELt8W9BAPX0s5L0=;
	b=i5Y67BeWbOBrmfmj7UW2fyA6GV6gsH0XXePr336MK7xnQ7uYcjVqo1n/a9IkBeCeqX
	RyDbOjVLdq/nX/HLOQHyz1wtTbU6RpC/1z/B+Q/98tpHJ9FaScr2AbtAh3Ph3gUi/XKQ
	RyxiIkFm71raLJmYE/2JFNC/02dxnfm5aOZJ3HsIDtCtKqKidH9ncfvWOIXVyc2IdieX
	iOJF8iBfpB34kd5a+SrBonPitwpeKE/5m55/Ujf846Y4zsJxADpCQTSXcABNAB7fb+Ss
	PmY5FKSkXtMQvceIBeNGLBZ0liy4NQ6RhQqYzBB7k2Z4ehqKoyJsVopz09yVBdxYnms+
	5RSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=Fo40TMf4lm/kJcJs+qaWjWP7UAv+ELt8W9BAPX0s5L0=;
	b=ZDZmjjl2IoAsnRfAGYptgHy8QIuc8Ifh/cJT0ChDwc9lQbhs8eJkS1Ivl3vuKPRI14
	fXKJgMEKCQyhXnWjobVYaz7F2n1Xdujsll44SHdRxPiNf7ODA1twJ+f3xt55X5bkQ/gF
	P09scU3VSgBvtWkrJsdUSKmM5zurYzI4X0UQRq2oBwz91ZAkejzyPnXwNGPzjdlu9I8Q
	aCzm/2CyS4fKRava/BoDWvuzcxrlBbH+SEy5LMebXmcIXMFUS/XLcGwu/ApeldBWpDaQ
	1rOEbYv7g6NBxoq9dwWZdSezVOOGucCBmBZwWhIm48aEUb2RtYmLY22n31g0IzHRpBLS
	uz9Q==
X-Gm-Message-State: APjAAAVNdTw61BuPsXVcAXTbexofaU3pj/1R1yvzVLrGuhCVcUnWC4Fd
	NlDo3q7OlqS4ZrQurWccauA9L6sLp8veD41NLLPXZxxRHMQ=
X-Google-Smtp-Source: APXvYqyLJ5lZ8V1jYMuTRrSNrY+5+LpApiI39bHw99f55t7EROWbYozhb8dnKYTDPueNjZaonNBlHkJttGLDiJoVipc=
X-Received: by 2002:a17:906:6ada:: with SMTP id
	q26mr6074401ejs.138.1553272188041; 
	Fri, 22 Mar 2019 09:29:48 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 17:29:35 +0100
Message-ID: <CAEaD8JMu1BdP1FsE+PBeBr7Ps+0OH5yJ3e_Xoy0bSmXpSdDUyQ@mail.gmail.com>
Subject: [PATCH] grub-mkimagexx: Fix RISCV error message
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000000259fa0584b15d02"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::533
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Mar 2019 16:30:03 -0000

--0000000000000259fa0584b15d02
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000000259fa0584b15d02
Content-Type: application/octet-stream; 
	name="0001-grub-mkimagexx-Fix-RISCV-error-message.patch"
Content-Disposition: attachment; 
	filename="0001-grub-mkimagexx-Fix-RISCV-error-message.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtka5aqn0>
X-Attachment-Id: f_jtka5aqn0

RnJvbSBkNDZkZGE2Zjg4OTA0MDBhMjhlZDc2ODFiOWIyM2MyMzhhYmQxZGNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAxNzoxMToxNCArMDEwMApTdWJqZWN0OiBbUEFUQ0gg
MS8zXSBncnViLW1raW1hZ2V4eDogRml4IFJJU0NWIGVycm9yIG1lc3NhZ2UKCk91dHB1dHRpbmcg
YSByYXcgcG9pbnRlciBkb2Vzbid0IG1hdGNoIHRoZSBmb3JtYXQgYW5kIGlzCmFsc28gdXNlbGVz
cy4gT3V0cHV0IG9mZnNldCBpbnN0ZWFkLgotLS0KIHV0aWwvZ3J1Yi1ta2ltYWdleHguYyB8IDQg
KystLQogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS91dGlsL2dydWItbWtpbWFnZXh4LmMgYi91dGlsL2dydWItbWtpbWFnZXh4LmMK
aW5kZXggYzA0ZjE3ZDRlLi5hNzkwMzRlN2IgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi1ta2ltYWdl
eHguYworKysgYi91dGlsL2dydWItbWtpbWFnZXh4LmMKQEAgLTEyOTgsNyArMTI5OCw3IEBAIFNV
RkZJWCAocmVsb2NhdGVfYWRkcnMpIChFbGZfRWhkciAqZSwgc3RydWN0IHNlY3Rpb25fbWV0YWRh
dGEgKnNtZCwKIAkJICAgICAgIGdydWJfdWludDMyX3QgaGkyMCwgbG8xMjsKIAogCQkgICAgICAg
aWYgKG9mZiAhPSAoZ3J1Yl9pbnQzMl90KW9mZikKLQkJCSBncnViX3V0aWxfZXJyb3IgKCJ0YXJn
ZXQgJWx4IG5vdCByZWFjaGFibGUgZnJvbSBwYz0lbHgiLCAobG9uZylzeW1fYWRkciwgKGxvbmcp
dGFyZ2V0KTsKKwkJCSBncnViX3V0aWxfZXJyb3IgKCJ0YXJnZXQgJWx4IG5vdCByZWFjaGFibGUg
ZnJvbSBwYz0lbHgiLCAobG9uZylzeW1fYWRkciwgKGxvbmcpKChjaGFyICopdGFyZ2V0IC0gKGNo
YXIgKillKSk7CiAKIAkJICAgICAgIGhpMjAgPSAob2ZmICsgMHg4MDApICYgMHhmZmZmZjAwMDsK
IAkJICAgICAgIGxvMTIgPSAob2ZmIC0gaGkyMCkgJiAweGZmZjsKQEAgLTEzMzcsNyArMTMzNyw3
IEBAIFNVRkZJWCAocmVsb2NhdGVfYWRkcnMpIChFbGZfRWhkciAqZSwgc3RydWN0IHNlY3Rpb25f
bWV0YWRhdGEgKnNtZCwKIAkJICAgICAgIGdydWJfaW50MzJfdCBoaTIwOwogCiAJCSAgICAgICBp
ZiAob2ZmICE9IChncnViX2ludDMyX3Qpb2ZmKQotCQkJIGdydWJfdXRpbF9lcnJvciAoInRhcmdl
dCAlbHggbm90IHJlYWNoYWJsZSBmcm9tIHBjPSVseCIsIChsb25nKXN5bV9hZGRyLCAobG9uZyl0
YXJnZXQpOworCQkJIGdydWJfdXRpbF9lcnJvciAoInRhcmdldCAlbHggbm90IHJlYWNoYWJsZSBm
cm9tIHBjPSVseCIsIChsb25nKXN5bV9hZGRyLCAobG9uZykoKGNoYXIgKil0YXJnZXQgLSAoY2hh
ciAqKWUpKTsKIAogCQkgICAgICAgaGkyMCA9IChvZmYgKyAweDgwMCkgJiAweGZmZmZmMDAwOwog
CQkgICAgICAgKnQzMiA9IGdydWJfaG9zdF90b190YXJnZXQzMiAoKGdydWJfdGFyZ2V0X3RvX2hv
c3QzMiAoKnQzMikgJiAweGZmZikgfCBoaTIwKTsKLS0gCjIuMTEuMAoK
--0000000000000259fa0584b15d02--

