Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 67196C369C2
	for <grub-devel@archiver.kernel.org>; Thu, 24 Apr 2025 13:42:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u7wqP-00077f-Bl; Thu, 24 Apr 2025 09:42:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1u7wqN-00076p-M1
 for grub-devel@gnu.org; Thu, 24 Apr 2025 09:42:23 -0400
Received: from smtp-relay-internal-1.canonical.com ([185.125.188.123])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1u7wqK-0005FG-Ro
 for grub-devel@gnu.org; Thu, 24 Apr 2025 09:42:23 -0400
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id D9861419FE
 for <grub-devel@gnu.org>; Thu, 24 Apr 2025 13:42:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1745502125;
 bh=03fqxotQI2wKg6wy+HjoPDic1Nngm6L8+oPvT9EVblQ=;
 h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
 To:Content-Type;
 b=f7XlzovmWnRj6YKMDWLlosgVFTDZywO/zb4qnyYRZbqmUWVuchaeFNbszwLoies9C
 x8Q6rfRnkLDFPbD1m3iHYBVyw8lo3xXmlrK85p1G6uIiQRkCGE8l76PvlEeORDNTpA
 tquL3BbhY30i/9j3rOhdF5BVVx3MDOkq4WvvEuUGc9rNrddKoXkKq5OEE3c/bHHTG2
 tZwSM9woeWDnfEB4cyRCTd/zmfoSVjr2/DXWZm0Juhj89Bpeopok5EXld2PFZ84FuH
 OiVCrbDYvd2ZX2IQGobleNwYSOcqKo9DMrJ97lbbSye2erGMmAzNm7Q13DfC+zgMul
 cTzD05os2gpXg==
Received: by mail-ej1-f69.google.com with SMTP id
 a640c23a62f3a-ac3e0c1336dso92953066b.3
 for <grub-devel@gnu.org>; Thu, 24 Apr 2025 06:42:04 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745502113; x=1746106913;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=03fqxotQI2wKg6wy+HjoPDic1Nngm6L8+oPvT9EVblQ=;
 b=jwFvFmNuGT0mnmhfNQKleVJHc47eCFh0KVry3YVxjsFHTcf9Js2fmKzW+bH7RbCvBS
 jDto2aa9XB656r6X5rGQUnrb/x2iCIGNhvI4AbyUVaRJVPu75jvamrqKYGmyYvyVBSW4
 ao3MQA+7WyfS3IjhIhkEkEMXyKeIRmfRrCuf6KOnS9Iv0dnhE2HtbcO+3ZXTQppuKYJM
 iMzYQdBXPX8kJHMD5DM6IUvq9/oh29ttHtiMHX9LSvIppRQZeHg99gO8/JdrE81l3Ix0
 2Cf88MtT/ceq9FXnZNIxTNFKkC8F+ALOXHuxyv7115EoLaCylCFEm3Se3QLGuj358hCt
 V5mg==
X-Gm-Message-State: AOJu0YwnSlByCsqWNSyybPNzd7nkZcOsvYmtavsCx0zjSlvvmhPc1hKJ
 kKgsUqR5aIydSS9dD0TqyfYY7VpJmmkPiATpg+spoeBIgcBzIuYenqdy7BbZTGPh3bEABgCboON
 2XV59OIRtkdjlOxd4b/D2MoY8BdNKqV8pZWF7nzDWQmxQPgb9FCMMKn8eIIazek1wZopo2vAaQ/
 2VOx8/Cpp17Ioxtv7qYoTQhhVkqFXbvhvBxdx83XFnfKUMXWo=
X-Gm-Gg: ASbGncsR0N8PX6qOvSZV0KyVE1S0I0/B7c+bjFwCSRFsccUVUubbQkeeG/OjEUc23CW
 Nn27tNP1d1bbydV7HtsnBOzgWR70LsJeFBnDT9He7Wqas556TFuIKcve5YT1/xu/uK9r+ouxtZL
 gu
X-Received: by 2002:a17:906:3e03:b0:ace:63b0:6f70 with SMTP id
 a640c23a62f3a-ace63b06fcemr71948966b.61.1745502113285; 
 Thu, 24 Apr 2025 06:41:53 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFM2dO1nsnmyQF8dr1bDSyMLnNXmVRMgK8shy3oIO5cS3UDxgSG/RuRDC2cEKjRclkKm8gpXYksSTqtnZaqdy8=
X-Received: by 2002:a17:906:3e03:b0:ace:63b0:6f70 with SMTP id
 a640c23a62f3a-ace63b06fcemr71947966b.61.1745502112921; Thu, 24 Apr 2025
 06:41:52 -0700 (PDT)
MIME-Version: 1.0
References: <20250408151425.3302110-2-phcoder@gmail.com>
In-Reply-To: <20250408151425.3302110-2-phcoder@gmail.com>
From: Mate Kukri <mate.kukri@canonical.com>
Date: Thu, 24 Apr 2025 14:41:40 +0100
X-Gm-Features: ATxdqUENr-xq-eHFVP4QhnpOQMnE9s8diGJE1LrKGYiMTZh6P_Ry8YOUwh0WmMo
Message-ID: <CAAfJHtogjeL4ryamf_eGY8U-TzKZHzPkYMDf+FzMSWPzkXJYDA@mail.gmail.com>
Subject: Re: [PATCH 0/3] Use -shared compilation instead of -Wl,-r
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=185.125.188.123;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-1.canonical.com
X-Spam_score_int: -51
X-Spam_score: -5.2
X-Spam_bar: -----
X-Spam_report: (-5.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.84,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

aWEzMi1lZmkgYnVpbGQgYnJlYWtzIHdpdGggdGhlc2UgcGF0Y2hlcywgZ3J1Yi1ta2ltYWdlIHNl
ZW1zIHRvIGJlCm1pc3NpbmcgcmVsb2NhdGlvbiB0eXBlIDgKCk9uIFR1ZSwgQXByIDgsIDIwMjUg
YXQgNDoxNuKAr1BNIFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPiB3cm90
ZToKPgo+IC1XbCwtciBpcyBhIHBhcnRpYWwgbGlua2luZyBhbmQgdGhpcyBmaWxlIGlzIG9ubHkg
aW50ZW5kZWQgYXMgaW50ZXJtZWRpYXRlCj4gcmVzdWx0IGZvciBsaW5rZXIsIG5vdCByZWFsbHkg
aW50ZW5kZWQgZm9yIGFueSBvdGhlciB1c2UuIFRvIG1ha2UgdGhlbQo+IHVzYWJsZSB3ZSBlbmQg
dXAgZG9pbmcgYWxsIHRoZSBsaW5rZXIgam9iIHR3aWNlIG92ZXI6IGluIG1raW1hZ2UgYW5kCj4g
aW4gcnVudGltZS4gLXNoYXJlZCBvbiB0aGUgb3RoZXIgaGFuZCBpcyBtZWFudCB0byBiZSBsb2Fk
ZWQgYW5kIHJlbG9jYXRlZAo+IGFuZCBoZW5jZSBpdCdzIHNpbXBsZXIgdG8gdXNlLgo+Cj4gVGVz
dGVkIG9uCj4gaTM4Ni1wYywgeDg2XzY0LWVmaSwgcG93ZXJwYy1pZWVlMTI3NSwgYXJtLWVmaSwg
cmlzY3Y2NC1lZmksCj4gYXJtNjQtZWZpLCBzcGFyYzY0LWllZWUxMjc1LCBtaXBzZWwtbG9vbmdz
b24sIG1pcHMtbWFsdGEgYW5kCj4gbG9vbmdhcmNoNjQtZWZpIHVzaW5nIHFlbXUKPgo+IFRlc3Rl
ZCBvbiBpYTY0LWVmaSB1c2luZyBza2kKPiBUZXN0ZWQgb24gZW11Cj4KPiBDb3VsZG4ndCB0ZXN0
IG9uIHJpc2N2MzIgYXMgSSBjb3VsZG4ndCBmaW5kIHJpc2N2MzItZWZpIGZvciBxZW11LCBvciBh
bnkKPiBib2FyZCBmb3IgdGhpcyBtYXR0ZXIuCj4KPgo+IF9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBHcnVi
LWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9n
cnViLWRldmVsCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
XwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0
cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
