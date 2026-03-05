Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 6E4A1EFCE56
	for <grub-devel@archiver.kernel.org>; Thu,  5 Mar 2026 01:53:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vxxtM-0003cw-L8; Wed, 04 Mar 2026 20:52:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxxtK-0003cf-Q4
 for grub-devel@gnu.org; Wed, 04 Mar 2026 20:52:42 -0500
Received: from mail-qv1-xf2d.google.com ([2607:f8b0:4864:20::f2d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vxxtJ-0002ek-6O
 for grub-devel@gnu.org; Wed, 04 Mar 2026 20:52:42 -0500
Received: by mail-qv1-xf2d.google.com with SMTP id
 6a1803df08f44-899fb2b94c1so57295456d6.3
 for <grub-devel@gnu.org>; Wed, 04 Mar 2026 17:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1772675560; x=1773280360; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to;
 bh=DeAzTrLSBtT49dsbs0RrjkG0+ezZsVfKc/M4ICYBf9Y=;
 b=HnddmkEyIbXEBzpM/60xAQlJvZb1wVBIo+FGJY9TM896m7s4Nqye46/2gJPqxaO4qa
 HkS1ByuwcJQl/RjbPI7Q1gX5KsMZZQtdfMwdR1rVnCPGQ1mwUGmstLm4J2xN0xOUh0dE
 k16JGzFTORwdbXlW7yzjj2TciTlVo2fjkT3G4AHlSZNnBkdXR47dgwFojO9WKVSIDUnC
 MaFFUpOrVwodIFriI9Zd33OSzoBqGcS9FfcBKcC7aYi+yRBqAHw5rsNZHlgq8YDcfy95
 80m5R7nY9WCoAOIMulfsjxTC6gUOukO98hm3YZKHW5atfhDDwku7bCFtF3MhjxcFyh0R
 fDQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772675560; x=1773280360;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:cc:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=DeAzTrLSBtT49dsbs0RrjkG0+ezZsVfKc/M4ICYBf9Y=;
 b=OaTbGshuXx0PIX6l5MHNJ41Yb2eRWt/zKFGvAGsYRXK5mupP9RXrQ6OlDHAVlYlW2K
 fhvDItHkuVFh+wYL0nubwRVahkaQkpfN3tZTTxmfWa/OMopDvh+63UA+1W+9RExvI5T/
 akrgDwToGQ35zLFoTuXwC0Lizxfj7XT0M7d5F/ry+cWz03uxqUOrbcwEC5H22dSeSXlj
 64QAmA1U23/UDNmRseZKUC/eMhqf8zipq4NsEFCed1KjTB5EHpr4LBfsO28aydJT4xsh
 /72mKnZEssNMim8nSoiy08r6E0vDCT2sbO5wgx32iXSme8f0C/uxqSdky/PLsQvcmB+t
 FaFg==
X-Gm-Message-State: AOJu0Yw31ZSWO0z9jNu7L0mDCAyand5T10QHMetGBCAOgUoVy9671X9E
 f5kF5Rg3ESg/rjyEJzLysvjwpVuw+WEapyLkd8MwydiJUO8VPuN0E1uQn+h8Fw==
X-Gm-Gg: ATEYQzxW9QV7Ow1FOGQrUhdXi652iLPgy3GhuYX5Qh2CtKXWp5T6/qIqA66BNdMbNw8
 8QpwDeAZ6P9aNUBc47dlONxdk/FMU9nK35l1QZBD8XKi/bXMwekHu2X01+Bbr4iPwAKUoOLXBUT
 LbUZ7Q70I/kRmloW5m+YusTnqVlZ1GDnWKKsKxS9XwE+Yj2yEQ0KL9Mt5lAAxujJ8a67DLR56ci
 G88eKR56L4Jg/RUm5GpEUflFJNkYFAorDADmbNSc7f5otA10DecCqU/YGTtHP7JiQVT8VZHRi8N
 PqEFkb2cmx3PIVhwpSjLsPl/0rAnO+nTe/i8JdkCuuvPxl9nRoewDg6iZWmfZIe3y5509JzSYke
 2kgehm1+m4xBD96WR6sOuTPqzd0Ipz/MGZfftxmVdNtMtO46yAFOkESBkJzfmnX+s9o1hT2iWMD
 hLaAwHQDBLZlsStZ3Qmrv5yDO8FXQLhFpw/+V7d4YgSD31lCbX4uWrJtYnoXHRD0HsQBDV
X-Received: by 2002:a05:6214:2b06:b0:899:fad1:64e7 with SMTP id
 6a1803df08f44-89a19d02056mr51543386d6.47.1772675559896; 
 Wed, 04 Mar 2026 17:52:39 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:5e38:3d99:ad4e:756b?
 ([2602:47:d950:ab00:5e38:3d99:ad4e:756b])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-899e53a16c0sm114289926d6.35.2026.03.04.17.52.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 04 Mar 2026 17:52:39 -0800 (PST)
Message-ID: <333e7bd8-7af2-4de0-9825-a334a77be9c6@gmail.com>
Date: Wed, 4 Mar 2026 20:52:37 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/9] Improve ld.lld-21+ compatibility when building
 i386-pc target
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, floppym@gentoo.org
References: <cover.1772591795.git.nvinson234@gmail.com>
 <20260304202501.nrrnbvkazq5bf4vu@tomti.i.net-space.pl>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <20260304202501.nrrnbvkazq5bf4vu@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2d;
 envelope-from=nvinson234@gmail.com; helo=mail-qv1-xf2d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

CgpPbiAzLzQvMjYgMTU6MjUsIERhbmllbCBLaXBlciB3cm90ZToKPiBPbiBUdWUsIE1hciAwMywg
MjAyNiBhdCAwOTo0MToxMlBNIC0wNTAwLCBOaWNob2xhcyBWaW5zb24gd3JvdGU6Cj4+IFN0YXJ0
aW5nIHdpdGggbGQubGx2bS0yMSwgYW55IGF0dGVtcHQgY3JlYXRlIGEgbm9uLXJlbG9jYXRhYmxl
IGJpbmFyeSBhbmQgc2V0Cj4+IG9uZSBtb3JlIHNlY3RvbiBhZGRyZXNzZXMgYmVsb3cgMHg0MDAw
MDAgcmVzdWx0cyBpbiBhIGxpbmtlciBlcnJvci4gRnVydGhlcm1vcmUsCj4+IHRoZSBkaWZmZXJl
bmNlcyBiZXR3ZWVuIGxkLmJmZCBhbmQgbGQubGxkIG1hZGUgZmluZGluZyBhIHByb3BlciBzZXQg
b2YKPj4gY29tbWFuZC1saW5lIGZsYWdzIHRodCB3b3JrZWQgd2l0aCBib3RoIGxpbmtlcnMgYW5k
IGJ5cGFzcyB0aGUgaW1hZ2UgYmFzZQo+PiBhZGRyZXNzIHJlc3RyaWN0aW9uIGRpZmZpY3VsdC4g
VGhlcmVmb3JlLCB0aGUgYXBwcm9hY2ggb2YgdXNpbmcgYSBjdXN0b20gbGlua2VyCj4+IHNjcmlw
dCB3YXMgYWRvcHRlZCB0byBzb2x2ZSB0aGUgaXNzdWUuCj4+Cj4+IFRoaXMgYXBwcm9hY2ggd2Fz
IHRlc3RlZCB1c2luZzoKPj4KPj4gLi4vY29uZmlndXJlIENDPWNsYW5nIENYWD1jbGFuZysrIExE
RkxBR1M9Ii1mdXNlLWxkPWxsZCIgVEFSR0VUX0xERkxBR1M9Ii1mdXNlLWxkPWxsZCIgLS13aXRo
LXBsYXRmb3JtPXBjCj4+IC4uL2NvbmZpZ3VyZSBDQz1jbGFuZyBDWFg9Y2xhbmcrKyAtLXdpdGgt
cGxhdGZvcm09cGMgKGJvdGggd2l0aCBsZC5sbGQgYXMgdGhlIGRlZmF1bHQgYW5kIGxkLmJmZCBh
cyB0aGUgZGVmYXVsdCkKPj4gLi4vY29uZmlndXJlIENDPWdjYyBDWFg9ZysrIC0td2l0aC1wbGF0
Zm9ybT1wYwo+Pgo+PiBhbmQgYSBWTSB3YXMgdXNlZCBmb3IgdGVzdGluZy4gVG8gYnVpbGQgdGhl
IGRpc2sgaW1hZ2VzIHRoZSBWTSB3YXMgYm9vdGVkIHdpdGgsCj4+IHRoZSBmb2xsb3dpbmcgc2Ny
aXB0cyB3ZXJlIHVzZWQ6Cj4+Cj4+IEVGSSBkaXNrOgo+PiAtLS0gL2Rldi9udWxsCTIwMjYtMDEt
MTggMTM6MjQ6NDQuMjYyMzMyNzA0IC0wNTAwCj4+ICsrKyBlZmlfZGlza19pbWFnZS5zaAkyMDI2
LTAxLTI1IDExOjE3OjMzLjU1NDQyMDMyNCAtMDUwMAo+PiBAQCAtMCwwICsxLDIzIEBACj4+ICsj
IS9iaW4vc2gKPj4gKwo+PiArc2V0IC14ZQo+PiArCj4+ICtkZCBpZj0vZGV2L3plcm8gb2Y9Z3J1
Yi5pbWcgYnM9MU0gY291bnQ9MTAwIHN0YXR1cz1wcm9ncmVzcwo+PiArCj4+ICtzZmRpc2sgLS1m
b3JjZSAtLW5vLXJlcmVhZCAtLW5vLXRlbGwta2VybmVsIGdydWIuaW1nIDw8RU9GCj4+ICtsYWJl
bDogZ3B0Cj4+ICtsYWJlbC1pZDogQUJFQjY3NzItNjVDNy00MzkxLUJGMjEtQjYxNjkxNjI4NkI5
Cj4+ICtzaXplPTFNLCB0eXBlPTIxNjg2MTQ4LTY0NDktNkU2Ri03NDRFLTY1NjU2NDQ1NDY0OSwg
dXVpZD05ODkyQTYwNC00MzlFLTQ0MDEtQTM3Mi1BQUQ1RTk5RUFEQkIKPj4gK3R5cGU9MEZDNjNE
QUYtODQ4My00NzcyLThFNzktM0Q2OUQ4NDc3REU0LCB1dWlkPUZDRTVFQkIzLUM4ODctNEZERS05
M0M1LTc2NzBDQzM5MTRCRgo+PiArRU9GCj4+ICsKPj4gK0xPT1BfREVWPSQobG9zZXR1cCAtLXNo
b3cgLWZQIGdydWIuaW1nKQo+PiArc2xlZXAgMQo+PiArCj4+ICtta2ZzLmV4dDQgLUYgIiR7TE9P
UF9ERVZ9cDIiCj4+ICsKPj4gK21vdW50ICIke0xPT1BfREVWfXAyIiAvbW50L2dlbnRvbwo+PiAr
Li9ncnViLWluc3RhbGwgLXYgLS1kaXJlY3RvcnkgLi9ncnViLWNvcmUgLS1sb2NhbGUtZGlyZWN0
b3J5IC91c3Ivc2hhcmUvbG9jYWxlIC0tYm9vdC1kaXJlY3Rvcnk9L21udC9nZW50b28gIiR7TE9P
UF9ERVZ9Igo+PiArCj4+ICt1bW91bnQgIiR7TE9PUF9ERVZ9cDIiCj4+ICtsb3NldHVwIC1kICIk
e0xPT1BfREVWfSIKPj4gLS0KPj4KPj4gTUJSIGltYWdlOgo+PiAtLS0gL2Rldi9udWxsCTIwMjYt
MDEtMTggMTM6MjQ6NDQuMjYyMzMyNzA0IC0wNTAwCj4+ICsrKyBtYnJfZGlza19pbWFnZS5zaAky
MDI2LTAxLTI1IDExOjE3OjI0LjEyOTIwODU5MSAtMDUwMAo+PiBAQCAtMCwwICsxLDIyIEBACj4+
ICsjIS9iaW4vc2gKPj4gKwo+PiArc2V0IC14ZQo+PiArCj4+ICtkZCBpZj0vZGV2L3plcm8gb2Y9
Z3J1Yi5pbWcgYnM9MU0gY291bnQ9MTAwIHN0YXR1cz1wcm9ncmVzcwo+PiArCj4+ICtzZmRpc2sg
LS1mb3JjZSAtLW5vLXJlcmVhZCAtLW5vLXRlbGwta2VybmVsIGdydWIuaW1nIDw8RU9GCj4+ICts
YWJlbDogZG9zCj4+ICtsYWJlbC1pZDogMHgxMjM0NTY3OAo+PiArdHlwZT04MywgYm9vdGFibGUK
Pj4gK0VPRgo+PiArCj4+ICtMT09QX0RFVj0kKGxvc2V0dXAgLS1zaG93IC1mUCBncnViLmltZykK
Pj4gK3NsZWVwIDEKPj4gKwo+PiArbWtmcy5leHQ0IC1GIC1PIF5oYXNfam91cm5hbCAiJHtMT09Q
X0RFVn1wMSIKPj4gKwo+PiArbW91bnQgIiR7TE9PUF9ERVZ9cDEiIC9tbnQvZ2VudG9vCj4+ICsu
L2dydWItaW5zdGFsbCAtdiAtLWRpcmVjdG9yeSAuL2dydWItY29yZSAtLWxvY2FsZS1kaXJlY3Rv
cnkgL3Vzci9zaGFyZS9sb2NhbGUgLS1ib290LWRpcmVjdG9yeT0vbW50L2dlbnRvbyAiJHtMT09Q
X0RFVn0iCj4+ICsKPj4gK3Vtb3VudCAiJHtMT09QX0RFVn1wMSIKPj4gK2xvc2V0dXAgLWQgIiR7
TE9PUF9ERVZ9Igo+PiAtLQo+Pgo+PiBJbiBhbGwgY2FzZXMsIHRoZSBWTSBzdWNjZXNzZnVsbHkg
Ym9vdGVkIHRvIHRoZSBzdGFuZGFyZCBHUlVCIHByb21wdC4KPj4KPj4gTmljaG9sYXMgVmluc29u
ICg5KToKPj4gICAgaTM4Ni9wYy9pbnQuaDogbW92ZSBHUlVCX01BQ0hJTkVfUENCSU9TIGlmZGVm
Cj4+ICAgIGdydWItY29yZTogVXBkYXRlIGtlcm5lbCBpbWFnZSBnZW5lcmF0aW9uCj4+ICAgIFJl
dmVydCAiY29uZmlndXJlOiBQcmludCBhIG1vcmUgaGVscGZ1bCBlcnJvciBpZiBhdXRvY29uZi1h
cmNoaXZlIGlzCj4+ICAgICAgbm90IGluc3RhbGxlZCIKPj4gICAgUmV2ZXJ0ICJjb25maWd1cmU6
IENoZWNrIGxpbmtlciBmb3IgLS1pbWFnZS1iYXNlIHN1cHBvcnQiCj4+ICAgIFJldmVydCAiSU5T
VEFMTDogQWRkIG5vdGUgdGhhdCB0aGUgR05VIEF1dG9jb25mIEFyY2hpdmUgbWF5IGJlIG5lZWRl
ZCIKPj4gICAgY29uZmlndXJlOiBkcm9wIC1UdGV4dCBjaGVja3MgZm9yIGkzODYtcGMKPj4gICAg
Y29uZmlndXJlLmFjOiBBZGQgLS1pbWFnZS1iYXNlIGNoZWNrIGZvciBub24taTM4Ngo+PiAgICBp
Mzg2LWN5Z3dpbi1pbWctbGQuc2MgLT4gaTM4Ni1jeWd3aW4taW1nLmxkcwo+PiAgICBjb25mL2kz
ODYtY3lnd2luLWltZy5sZHM6IFVwZGF0ZSB0byB1c2UgX2dydWJfdGV4dF9iYXNlIHN5bWJvbAo+
IAo+IEluIGdlbmVyYWwgUmV2aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9y
YWNsZS5jb20+IGJ1dC4uLgo+IAo+IGRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1
cmUuYWMKPiBpbmRleCA1NjBjOGEzMjAuLmQxOWZiNjI1ZCAxMDA2NDQKPiAtLS0gYS9jb25maWd1
cmUuYWMKPiArKysgYi9jb25maWd1cmUuYWMKPiBAQCAtMTQ2Miw4ICsxNDYyLDggQEAgZWxpZiB0
ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfY2NfbGlua19mb3JtYXQgPSB4LW1pMzg2cGUgfHwgdGVzdCB4
JGdydWJfY3ZfdGFyZ2V0X2MKPiAgICAgVEFSR0VUX0lNR19MRFNDUklQVD0nJCh0b3Bfc3JjZGly
KSciL2NvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyIKPiAgICAgVEFSR0VUX0lNR19MREZMQUdTPSIt
V2wsLVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9Igo+ICAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9
Ii1XbCwtVCR7c3JjZGlyfS9jb25mL2kzODYtY3lnd2luLWltZy5sZHMiCj4gLSAgVEFSR0VUX0lN
R19CQVNFX0xET1BUPSItV2wsLS1kZWZzeW0sX2dydWJfdGV4dF9iYXNlIgo+IC0gIFRBUkdFVF9J
TUdfQkFTRV9MRE9QVF9BUkdfU0VQPSIsIgo+ICsgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVD0iLVds
LC0tZGVmc3ltPV9ncnViX3RleHRfYmFzZSIKPiArICBUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJH
X1NFUD0iPSIKPiAgICAgVEFSR0VUX0lNR19DRkxBR1M9Cj4gICBlbHNlCj4gICAgIFRBUkdFVF9B
UFBMRV9MSU5LRVI9MAo+IEBAIC0xNDg2LDcgKzE0ODYsNyBAQCBlbHNlCj4gICAgICAgICAgIF0p
XSkKPiAgICAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUD0iLCIKPiAgICAgZWxzZQo+
IC0gICAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1kZWZzeW0sX2dydWJfdGV4dF9iYXNl
Igo+ICsgICAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLS1kZWZzeW09X2dydWJfdGV4dF9i
YXNlIgo+ICAgICAgIFRBUkdFVF9JTUdfQkFTRV9MRE9QVF9BUkdfU0VQPSI9Igo+ICAgICAgIFRB
UkdFVF9JTUdfTERTQ1JJUFQ9JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYtcGMta2VybmVsLmxk
cyIKPiAgICAgICBUQVJHRVRfSU1HX0xERkxBR1M9IiR7VEFSR0VUX0lNR19MREZMQUdTfSAtV2ws
LVQke1RBUkdFVF9JTUdfTERTQ1JJUFR9Igo+IAo+IFRoZSBsZCBtYW4gaXMgY2xlYXI6IC0tZGVm
c3ltPXN5bWJvbD1leHByZXNzaW9uCj4gCj4gSWYgeW91IGFyZSBPSyB3aXRoIHByb3Bvc2VkIGNo
YW5nZXMgSSB3aWxsIG1ha2UgdGhlbSBmb3IgeW91LgoKSSBhbSBPSyB3aXRoIHRob3NlIGNoYW5n
ZXMuCgpUaGFuayB5b3UhCk5pY2hvbGFzIFZpbnNvbgoKPiAKPiBEYW5pZWwKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
