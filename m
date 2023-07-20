Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qMOWw-0003pz-P2
	for mharc-grub-devel@gnu.org; Thu, 20 Jul 2023 03:56:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qMOWv-0003pq-MP
 for grub-devel@gnu.org; Thu, 20 Jul 2023 03:56:57 -0400
Received: from mail-io1-xd2d.google.com ([2607:f8b0:4864:20::d2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qMOWu-00030H-5k
 for grub-devel@gnu.org; Thu, 20 Jul 2023 03:56:57 -0400
Received: by mail-io1-xd2d.google.com with SMTP id
 ca18e2360f4ac-783546553ddso21559339f.0
 for <grub-devel@gnu.org>; Thu, 20 Jul 2023 00:56:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689839814; x=1690444614;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=RxtjST4okozYBYsYm7XEpJDb7xNed3X5w7eB4N0HFq8=;
 b=MSkuclZt5H7/ihvaCjS3CvgqEb2pwAVDx3xIOeHHcVgd1JMBmRIseK4gt1O4Zz4FD3
 hTHxKSJxu4aq1fhNXh2LVyqsCopgYZiv9aOK70KWR+Xlv/HynVL42CxNHnB2hKbretcx
 3RLwYLbZ8CZ5ZpFRW4WqEsAqUOPRvR79t5Pk1J9qvYOXvyFus2Y0W7kh1Qtv83eVPShW
 0Ji8wkLSqUwlh+YlpJzK9H2S/q0cqwdIwutkRFG/DBRurlezW1Zf2mfw1tGCGTe04iJN
 AonajAgrKrYhM1Q/Bfzt8dSCtPBTS9iJCXJKijoutdSu9tXTNl0VHZ9SMH6unPhPQ+pc
 vdGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689839814; x=1690444614;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=RxtjST4okozYBYsYm7XEpJDb7xNed3X5w7eB4N0HFq8=;
 b=iRAU0NAKB2XC/+XRfVyi6UgYvRnu0ZC8ocjIb4DRWCHxv9Q9zjdleiVX7wVtCGeZp8
 /zITCtPohBpjHYrwHnbWudy4WtnvNO5df6ugwTYJ2NZ82Rrjq8rADqv7UDU97H6V+/Ul
 EderF32BNC0wlVigBL2d56gX/zterY6yicg7s3ZMP70N7CyjEbpfAKhNqSbJc6379krX
 M0yVqc4nDgqtn5xGLP3xKBU5Q8Gl1P1BDqDenbmPPABbvLOmyy2hNG2dURarp3Fs9b+4
 ENtQ0acM6GpNcmADnm9IXQ/FhMTlqgpBeFg7yze97A3A/er8wlx1CLn/lL61OC0NLEVc
 J21A==
X-Gm-Message-State: ABy/qLZov2sqTZD29aBz+i+nKysayUzXWKgg3gDg8xeSR+CKDFv3HS/Y
 UdS4c3jpiqlyfvNsyMBfxD3ot1GXp6LYndfVjw+UHOxpSUGoCw==
X-Google-Smtp-Source: APBJJlEWlBp0x47fTMdwLLWUIK1Ohe6VVVGj/hFwxH+Po6kW0nEuAs2Iu2aj5MFQxYa+W0A6lWaqqHLeKhw33bToUHs=
X-Received: by 2002:a6b:e009:0:b0:788:2eaf:46ce with SMTP id
 z9-20020a6be009000000b007882eaf46cemr7410533iog.9.1689839814343; Thu, 20 Jul
 2023 00:56:54 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 20 Jul 2023 10:56:42 +0300
Message-ID: <CAEaD8JMXVUOrbb_cMt7JQ=8nqc8WJC+DJK3x0=o396dv__CsWA@mail.gmail.com>
Subject: [PATCH 4/4] Add --noescape in 10_illumos.in
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000dc99d90600e67dc8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d2d;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd2d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 20 Jul 2023 07:56:57 -0000

--000000000000dc99d90600e67dc8
Content-Type: multipart/alternative; boundary="000000000000dc99d80600e67dc6"

--000000000000dc99d80600e67dc6
Content-Type: text/plain; charset="UTF-8"



--000000000000dc99d80600e67dc6
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--000000000000dc99d80600e67dc6--

--000000000000dc99d90600e67dc8
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0004-10_illumos-Use-noescape-so-that-ZFS_BOOTFS-is-passed.patch"
Content-Disposition: attachment; 
	filename="0004-10_illumos-Use-noescape-so-that-ZFS_BOOTFS-is-passed.patch"
Content-Transfer-Encoding: base64
Content-ID: <189724d121f251479721>
X-Attachment-Id: 189724d121f251479721

RnJvbSBkOTgwZjQ5OTk4OGE2OGFlNzJiM2I4MGU4MDkyNjdmOWRlNDU4OGVkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAxOSBKdWwgMjAyMyAxNToyNzoyNiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
NC80XSAxMF9pbGx1bW9zOiBVc2UgLS1ub2VzY2FwZSBzbyB0aGF0ICRaRlNfQk9PVEZTIGlzIHBh
c3NlZAogcHJvcGVybHkKCi0tLQogdXRpbC9ncnViLmQvMTBfaWxsdW1vcy5pbiB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L3V0aWwvZ3J1Yi5kLzEwX2lsbHVtb3MuaW4gYi91dGlsL2dydWIuZC8xMF9pbGx1bW9zLmluCmlu
ZGV4IGExMzNlMWIzZi4uNTY0OWU0NDFmIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9pbGx1
bW9zLmluCisrKyBiL3V0aWwvZ3J1Yi5kLzEwX2lsbHVtb3MuaW4KQEAgLTQ3LDcgKzQ3LDcgQEAg
bWVzc2FnZT0iJChnZXR0ZXh0X3ByaW50ZiAiTG9hZGluZyBrZXJuZWwgb2YgSWxsdW1vcyAuLi4i
KSIKIAlmaQogCXpmcy1ib290ZnMgJCgkZ3J1Yl9ta3JlbHBhdGggLykgWkZTX0JPT1RGUwogICAg
ICAgICBlY2hvICckKGVjaG8gIiRtZXNzYWdlIiB8IGdydWJfcXVvdGUpJwotCW11bHRpYm9vdCAk
KCRncnViX21rcmVscGF0aCAvcGxhdGZvcm0vaTg2cGMva2VybmVsKS9cJElTQURJUi91bml4IC9w
bGF0Zm9ybS9pODZwYy9rZXJuZWwvXCRJU0FESVIvdW5peCAtQiBcJFpGU19CT09URlMsY29uc29s
ZT10ZXh0CisJbXVsdGlib290IC0tbm9lc2NhcGUgJCgkZ3J1Yl9ta3JlbHBhdGggL3BsYXRmb3Jt
L2k4NnBjL2tlcm5lbCkvXCRJU0FESVIvdW5peCAvcGxhdGZvcm0vaTg2cGMva2VybmVsL1wkSVNB
RElSL3VuaXggLUIgXCRaRlNfQk9PVEZTLGNvbnNvbGU9dGV4dAogCW1vZHVsZSAkKCRncnViX21r
cmVscGF0aCAvcGxhdGZvcm0vaTg2cGMpL1wkSVNBRElSL2Jvb3RfYXJjaGl2ZSAvcGxhdGZvcm0v
aTg2cGMvXCRJU0FESVIvYm9vdF9hcmNoaXZlCiB9CiBFT0YKLS0gCjIuMzkuMgoK
--000000000000dc99d90600e67dc8--

