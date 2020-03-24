Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGmnZ-0005fd-Aq
	for mharc-grub-devel@gnu.org; Tue, 24 Mar 2020 12:53:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52131)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pgnet.dev@gmail.com>) id 1jGmnW-0005fJ-LR
 for grub-devel@gnu.org; Tue, 24 Mar 2020 12:53:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pgnet.dev@gmail.com>) id 1jGmnV-0002N6-HM
 for grub-devel@gnu.org; Tue, 24 Mar 2020 12:53:02 -0400
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434]:38260)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pgnet.dev@gmail.com>) id 1jGmnV-0002Mj-81
 for grub-devel@gnu.org; Tue, 24 Mar 2020 12:53:01 -0400
Received: by mail-pf1-x434.google.com with SMTP id z25so5234656pfa.5
 for <grub-devel@gnu.org>; Tue, 24 Mar 2020 09:53:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=reply-to:subject:to:cc:references:from:message-id:date:user-agent
 :mime-version:in-reply-to:content-language:content-transfer-encoding;
 bh=yH5rc3ijQqyTZFJBdPfoLXXK8SNxXWgkANBWlpklqFM=;
 b=PwvvkgoLh/FwIWJRs21FmIt3xBjs3J4Wu+UHmbHtgXqiuvxVZVJ6oSnliQhqzFc8la
 U9ERylwKmZyYD2j0ML7Sjrpy0Wz3SpZKP3Grhm3VhRAOTklOAwKA6C1bqSdazssObbt/
 c37JVWDcYeqobbH3kcgFZgzx5vE2/0KBkvnfHt8SZzFVKJMlB8mZDE409TiqnN+XelSb
 M2odOQEH1kB6Y5OLFvC3CRLxtlLPs4QmXiOlJKpmPPIkCatjnelWh3t2o6ZJs+rN4EjE
 YQam8F2aAXLqsfF5g0q0+X50RcPGw6cjVFQaCv1oyeEmf3cM1h1xoRPtymF9Tt1sauXA
 2Vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:reply-to:subject:to:cc:references:from
 :message-id:date:user-agent:mime-version:in-reply-to
 :content-language:content-transfer-encoding;
 bh=yH5rc3ijQqyTZFJBdPfoLXXK8SNxXWgkANBWlpklqFM=;
 b=mkeFiZIm673V8GDSVpqTMrH0UBZ0W/3ar12OxslCvdMeAPHbtZEvjDxxw1Pt4MiJbZ
 K99+rz7E9y9a5gVvNIrrIfPk0tUdq+CPI/jUIGUKid8AE4Ogn0ugiAiwIIz0jXAUk1UZ
 arUhjxqA7sJ8CHHC3pCyybGSzHpOTixD6PnNcQjvKf1mMzDO8dLXqwBn/WgNUbmK0lMs
 CzENZ87XP1CtnLNvvP2oNJOnC6MajsGbJRA92TXSSjm3RnaE8HosrCpI+1Qz4NNr/2sH
 12vt0pgDiYGwP/EAhul5Asp+7Ot1XbU+wPTQyVMvqieKHr/zwRb/7g6+U2nQKoxFW0aV
 c5tQ==
X-Gm-Message-State: ANhLgQ0LO1DG2U9ci2gW2DqdSQLXEzva5miqDcPgaoQJBlLkMQJQBNBV
 ZrduhA+lxZrFkqELrzVwYwA=
X-Google-Smtp-Source: ADFU+vsChtV6Tj6km5l6kprHmidi5fV2bwWNmQP7UzLgxvxAXb3kOkgfnP0ezY5/A0GR1U3fG28ujw==
X-Received: by 2002:a63:2fc1:: with SMTP id v184mr27020581pgv.97.1585068779755; 
 Tue, 24 Mar 2020 09:52:59 -0700 (PDT)
Received: from mua.localhost (99-7-172-215.lightspeed.snmtca.sbcglobal.net.
 [99.7.172.215])
 by smtp.gmail.com with ESMTPSA id v38sm2804811pjb.1.2020.03.24.09.52.59
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 24 Mar 2020 09:52:59 -0700 (PDT)
Reply-To: pgnet.dev@gmail.com
Subject: Re: grub/head build with pre-release GCC10 ; fail @
 "grub-core/disk/mdraid1x_linux.c:181:15: error: ..."
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>, scdbackup@gmx.net
References: <8eb2f510-0ec6-bb91-4833-1ecce54d7701@gmail.com>
 <cab14b20-17bb-fbb0-1cd7-aef9c101155f@molgen.mpg.de>
From: PGNet Dev <pgnet.dev@gmail.com>
Message-ID: <c9220057-3f5d-ae09-6c86-7d5c17356e86@gmail.com>
Date: Tue, 24 Mar 2020 09:52:58 -0700
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.6.0
MIME-Version: 1.0
In-Reply-To: <cab14b20-17bb-fbb0-1cd7-aef9c101155f@molgen.mpg.de>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: base64
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::434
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
X-List-Received-Date: Tue, 24 Mar 2020 16:53:04 -0000

VGhvbWFzLA0KDQoNCk9uIDMvMjQvMjAgNzo1MSBBTSwgUGF1bCBNZW56ZWwgd3JvdGU6DQo+
IERlYXIgUEdOZXQgRGV2LA0KPiANCj4gDQo+IEFscmVhZHkgcmVwb3J0ZWQgYW5kIGFuYWx5
emVkIFsxXS4gSXTigJlkIGJlIG5pY2UsIGlmIHlvdSBjb3VsZCB2ZXJpZnkgVGhvbWFz4oCZ
IGFuYWx5c2lzLg0KDQpub3Qgc3VyZSBJJ20gcmVhZGluZyB5b3VyIGludGVudCBmcm9tIHlv
dXIgcG9zdCwNCg0KPgkuLi4NCj4JSSB0aGluayB0aGF0IHRoZSBmb2xsb3dpbmcgZXhwcmVz
c2lvbiBwcm9kdWNlcyB0aGUgc2FtZSBudW1iZXIgd2l0aG91dA0KPgl2aXJ0dWFsIGFjY2Vz
cyB0byBhIHZpcnR1YWwgYXJyYXkgbWVtYmVyOg0KPg0KPgkgICAgICAgICAoY2hhciAqKSAm
c2IuZGV2X3JvbGVzIC0gKGNoYXIgKikgc2INCj4JICAgICAgICAgKyBncnViX2xlX3RvX2Nw
dTMyIChzYi5kZXZfbnVtYmVyKSAqIHNpemVvZihncnViX3VpbnQxNl90KQ0KPgkuLi4NCg0K
d2l0aCB0aGlzLA0KDQoJZGlmZiAtdXIgZ3J1Yi5PUklHL2dydWItY29yZS9kaXNrL21kcmFp
ZDF4X2xpbnV4LmMgZ3J1Yi9ncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jDQoJLS0t
IGdydWIuT1JJRy9ncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5jCTIwMjAtMDMtMjQg
MDk6MjQ6MDguNjU2NjQwMjY1IC0wNzAwDQoJKysrIGdydWIvZ3J1Yi1jb3JlL2Rpc2svbWRy
YWlkMXhfbGludXguYwkyMDIwLTAzLTI0IDA5OjI1OjIwLjYxNTg3MTY5MyAtMDcwMA0KCUBA
IC0xNzgsOCArMTc4LDkgQEANCgkJcmV0dXJuIE5VTEw7DQoJIA0KCSAgICAgICBpZiAoZ3J1
Yl9kaXNrX3JlYWQgKGRpc2ssIHNlY3RvciwgDQoJLQkJCSAgKGNoYXIgKikgJnNiLmRldl9y
b2xlc1tncnViX2xlX3RvX2NwdTMyIChzYi5kZXZfbnVtYmVyKV0NCgktCQkJICAtIChjaGFy
ICopICZzYiwNCgkrCQkJICAoY2hhciAqKSAmc2IuZGV2X3JvbGVzDQoJKwkJCSAgLSAoY2hh
ciAqKSBzYg0KCSsJCQkgICsgZ3J1Yl9sZV90b19jcHUzMiAoc2IuZGV2X251bWJlcikgKiBz
aXplb2YoZ3J1Yl91aW50MTZfdCksDQoJCQkJICBzaXplb2YgKHJvbGUpLCAmcm9sZSkpDQoJ
CXJldHVybiBOVUxMOw0KIA0KDQpJJ20gc2VlaW5nLA0KDQoJLi4uDQoJZ2NjIC1ESEFWRV9D
T05GSUdfSCAtSS4gIC1XYWxsIC1XIC1ER1JVQl9VVElMPTEgLURfRklMRV9PRkZTRVRfQklU
Uz02NCAtSS4vaW5jbHVkZSAtREdSVUJfRklMRT1cImdydWItY29yZS9kaXNrL21kcmFpZDF4
X2xpbnV4LmNcIiAtSS4gLUkuIC1JLiAtSS4gLUkuL2luY2x1ZGUgLUkuL2luY2x1ZGUgLUku
L2dydWItY29yZS9saWIvbGliZ2NyeXB0LWdydWIvc3JjLyAgLUkuL2dydWItY29yZS9saWIv
bWluaWx6byAtSS4vZ3J1Yi1jb3JlL2xpYi94emVtYmVkIC1JLi9ncnViLWNvcmUvbGliL3pz
dGQgLURNSU5JTFpPX0hBVkVfQ09ORklHX0ggLU8zIC1XYWxsIC1mc3RhY2stcHJvdGVjdG9y
LXN0cm9uZyAtZnVud2luZC10YWJsZXMgLWZhc3luY2hyb25vdXMtdW53aW5kLXRhYmxlcyAt
Zm1lc3NhZ2UtbGVuZ3RoPTAgLWdyZWNvcmQtZ2NjLXN3aXRjaGVzIC1tYXJjaD1uYXRpdmUg
LW10dW5lPW5hdGl2ZSAtRF9GT1JUSUZZX1NPVVJDRT0yIC1EX0ZJTEVfT0ZGU0VUX0JJVFM9
NjQgLVdhbGwgLVcgLVdzaGFkb3cgLVdwb2ludGVyLWFyaXRoIC1XdW5kZWYgLVdjaGFyLXN1
YnNjcmlwdHMgLVdjb21tZW50IC1XZGVwcmVjYXRlZC1kZWNsYXJhdGlvbnMgLVdkaXNhYmxl
ZC1vcHRpbWl6YXRpb24gLVdkaXYtYnktemVybyAtV2Zsb2F0LWVxdWFsIC1XZm9ybWF0LWV4
dHJhLWFyZ3MgLVdmb3JtYXQtc2VjdXJpdHkgLVdmb3JtYXQteTJrIC1XaW1wbGljaXQgLVdp
bXBsaWNpdC1mdW5jdGlvbi1kZWNsYXJhdGlvbiAtV2ltcGxpY2l0LWludCAtV21haW4gLVdt
aXNzaW5nLWJyYWNlcyAtV21pc3NpbmctZm9ybWF0LWF0dHJpYnV0ZSAtV211bHRpY2hhciAt
V3BhcmVudGhlc2VzIC1XcmV0dXJuLXR5cGUgLVdzZXF1ZW5jZS1wb2ludCAtV3NoYWRvdyAt
V3NpZ24tY29tcGFyZSAtV3N3aXRjaCAtV3RyaWdyYXBocyAtV3Vua25vd24tcHJhZ21hcyAt
V3VudXNlZCAtV3VudXNlZC1mdW5jdGlvbiAtV3VudXNlZC1sYWJlbCAtV3VudXNlZC1wYXJh
bWV0ZXIgLVd1bnVzZWQtdmFsdWUgIC1XdW51c2VkLXZhcmlhYmxlIC1Xd3JpdGUtc3RyaW5n
cyAtV25lc3RlZC1leHRlcm5zIC1Xc3RyaWN0LXByb3RvdHlwZXMgLVdjYXN0LWFsaWduICAt
V2V4dHJhIC1XYXR0cmlidXRlcyAtV2VuZGlmLWxhYmVscyAtV2luaXQtc2VsZiAtV2ludC10
by1wb2ludGVyLWNhc3QgLVdpbnZhbGlkLXBjaCAtV21pc3NpbmctZmllbGQtaW5pdGlhbGl6
ZXJzIC1Xbm9ubnVsbCAtV292ZXJmbG93IC1XdmxhIC1XcG9pbnRlci10by1pbnQtY2FzdCAt
V3N0cmljdC1hbGlhc2luZyAtV3ZhcmlhZGljLW1hY3JvcyAtV3ZvbGF0aWxlLXJlZ2lzdGVy
LXZhciAtV3BvaW50ZXItc2lnbiAtV21pc3NpbmctaW5jbHVkZS1kaXJzIC1XbWlzc2luZy1w
cm90b3R5cGVzIC1XbWlzc2luZy1kZWNsYXJhdGlvbnMgLVdmb3JtYXQ9MiAtV2Vycm9yICAt
Zm5vLWJ1aWx0aW4gLVduby11bmRlZiAtTzMgLVdhbGwgLWZzdGFjay1wcm90ZWN0b3Itc3Ry
b25nIC1mdW53aW5kLXRhYmxlcyAtZmFzeW5jaHJvbm91cy11bndpbmQtdGFibGVzIC1mbWVz
c2FnZS1sZW5ndGg9MCAtZ3JlY29yZC1nY2Mtc3dpdGNoZXMgLW1hcmNoPW5hdGl2ZSAtbXR1
bmU9bmF0aXZlIC1NVCBncnViLWNvcmUvZGlzay9saWJncnVibW9kc19hLW1kcmFpZDF4X2xp
bnV4Lm8gLU1EIC1NUCAtTUYgZ3J1Yi1jb3JlL2Rpc2svLmRlcHMtdXRpbC9saWJncnVibW9k
c19hLW1kcmFpZDF4X2xpbnV4LlRwbyAtYyAtbyBncnViLWNvcmUvZGlzay9saWJncnVibW9k
c19hLW1kcmFpZDF4X2xpbnV4Lm8gYHRlc3QgLWYgJ2dydWItY29yZS9kaXNrL21kcmFpZDF4
X2xpbnV4LmMnIHx8IGVjaG8gJy4vJ2BncnViLWNvcmUvZGlzay9tZHJhaWQxeF9saW51eC5j
DQoJZ3J1Yi1jb3JlL2Rpc2svbWRyYWlkMXhfbGludXguYzogSW4gZnVuY3Rpb24g4oCYZ3J1
Yl9tZHJhaWRfZGV0ZWN04oCZOg0KCWdydWItY29yZS9kaXNrL21kcmFpZDF4X2xpbnV4LmM6
MTgzOjY6IGVycm9yOiBjYW5ub3QgY29udmVydCB0byBhIHBvaW50ZXIgdHlwZQ0KCSAgMTgz
IHwgICAgICArIGdydWJfbGVfdG9fY3B1MzIgKHNiLmRldl9udW1iZXIpICogc2l6ZW9mKGdy
dWJfdWludDE2X3QpLA0KCSAgICAgIHwgICAgICBeDQoJbWFrZVsyXTogKioqIFtNYWtlZmls
ZTo3MDU5OiBncnViLWNvcmUvZGlzay9saWJncnVibW9kc19hLW1kcmFpZDF4X2xpbnV4Lm9d
IEVycm9yIDENCg0KbXkgcGF0Y2ggYXR0ZW1wdCB3cm9uZz8gb3Igc3RpbGwgbmVlZHMgdHdl
YWtzPw0KDQo=

