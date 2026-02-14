Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A672BEF99EA
	for <grub-devel@archiver.kernel.org>; Sat, 14 Feb 2026 01:15:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vr4G4-0002cM-AJ; Fri, 13 Feb 2026 20:15:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr4G2-0002c5-7X
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:15:38 -0500
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nvinson234@gmail.com>)
 id 1vr4Fz-0007vf-9r
 for grub-devel@gnu.org; Fri, 13 Feb 2026 20:15:37 -0500
Received: by mail-qk1-x731.google.com with SMTP id
 af79cd13be357-8c7199e7f79so199599585a.0
 for <grub-devel@gnu.org>; Fri, 13 Feb 2026 17:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1771031733; x=1771636533; darn=gnu.org;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id:from
 :to:cc:subject:date:message-id:reply-to;
 bh=orrEP2Hfg+PH6/CgRnWhSZ6IzGLNrL9GEJUj0oXkwCQ=;
 b=HnoNBoAOEe+8PnJYmJ196yG/saKpdM1PEdMt8+d0iOJmRyF2yeG5VIGaYb7WoUIdp2
 /A2purrH2fEVPcKQSAMw8oiDNMRYUCLYmhqVWE6fpOxgi1NwZmLp3fUMAa+jj5iFyZlW
 bENVisuLI2uk/44eMGeCreZgtty1H2MB23qNFWjG2LrOlQan9iOQd1YJtjuD3CK3mL1z
 9SS0Q8VXyaumAqTMKdxGqJxZSCoQ4jp4yPVLWrdt8Qz9ZZH0L0Td/mLSH5s+NNm2eHCD
 ZcP/EdszL2H8xtXzhA7lb91+JaCSPtsg50zO03OYDoR24IdQlPKym0nYBQcSKxcRXwGk
 zVvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1771031733; x=1771636533;
 h=content-transfer-encoding:in-reply-to:from:content-language
 :references:to:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=orrEP2Hfg+PH6/CgRnWhSZ6IzGLNrL9GEJUj0oXkwCQ=;
 b=hd5os+F9sp5CTdagqwrFUWXFSbW7TiBvw6HEwgUm/MnzMdlMgCdZeIW5l03ftRU5mY
 wwHmnZCtAJyM/4HuHUkqxAw0VrpnLRo4uJIgXuOhQTkOhfbbx2OvaHDxbHP0cdsL+ZZO
 xyLQ/OyfXL/Ww/tn4xyJ+7dfZaFJ8Nu2ZomldI5UOFM8WvHaMEXAmTP2kPsPME+QCPRp
 GmO4Pzn9arxKD3CGsjTZgGz/Uklei4V8PDVTzOOoaKdaRQPmRBqJhCmvQsd7CrtK7oxR
 fGvlMHepTafVMBgOCXUd/arpPxGXxFMRx5aud+CIfmPo30pUlLCWabPt3wkVkBWdBadh
 fPSA==
X-Gm-Message-State: AOJu0YyeKpSBVurhF/ebdNO8vP3K/99XSO2Rt1kxiDYeMAOqnOe1ejKU
 CIZArvyF1kgxnTgblDzUJn/qruhOsJXH0QDb619JGtep4JGxzNjLihR0vEshYg==
X-Gm-Gg: AZuq6aJwkt7gVZFP0saun774GttI36TBiJj4iFGi6C94/Wl2zj7FzlVvswMfPztobDD
 iHJqdIFxmR+Sy6cwbRGatupWHndi8Ui3Ywj8mCExsu79SnujM6tNvb5EVfx1msySL6BbilwqAu1
 oakbojigsoY6jEDV+J0BljVpw5hTw73nSr4zyaQ+at3azxo4/BNFE5NBg17C7lkwWeDD95Clo/A
 EWHabuWUPHTqgOiteF9iNZC210ZJ/w5BBDWLl+YOhFrBjtmXI+aaqXcT+pS6cMYA+DZQf/tzGQ1
 Omx91mVPMsZ+bi/QZbOgrGROYVHhI+uofcmjZgUCNaWHAvgtyBraYuqNzp+SMZyV8Zz+dwuzrq5
 a+LO+cAYJOGbHuVbi5OcqjPi8O7u30oIyPWrAiGQxIshVcKZV2PpiWruZ476+QmYobQTbBMC9/l
 P5LnNJgoUYNQ5gwEJv62MpqLKoeGTbVOEunIGhhAK5J99V5mBe3Y+OhpQmOoCO5dbLafk=
X-Received: by 2002:a05:620a:1925:b0:8c6:b14b:8a71 with SMTP id
 af79cd13be357-8cb4bf69fe0mr186662485a.14.1771031733360; 
 Fri, 13 Feb 2026 17:15:33 -0800 (PST)
Received: from ?IPV6:2602:47:d950:ab00:c2c6:f2ce:bd4f:905b?
 ([2602:47:d950:ab00:c2c6:f2ce:bd4f:905b])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-8cb2b0e16dfsm740700685a.16.2026.02.13.17.15.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 13 Feb 2026 17:15:33 -0800 (PST)
Message-ID: <0f4e073b-5fdc-43af-ab0a-4545610615d9@gmail.com>
Date: Fri, 13 Feb 2026 20:15:32 -0500
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 7/9] configure: drop -Ttext checks for i386-pc
To: grub-devel@gnu.org, dkiper@net-space.pl, floppym@gentoo.org
References: <cover.1771028573.git.nvinson234@gmail.com>
 <ec924c9e768d0b23ac1efe733ea3a91b5be8cf33.1771028573.git.nvinson234@gmail.com>
Content-Language: en-US
From: Nicholas Vinson <nvinson234@gmail.com>
In-Reply-To: <ec924c9e768d0b23ac1efe733ea3a91b5be8cf33.1771028573.git.nvinson234@gmail.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=nvinson234@gmail.com; helo=mail-qk1-x731.google.com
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

SSByZXdvcmtlZCB0aGlzIHBhdGNoIHdpdGggdGhlIGhvcGUgdGhhdCB0aGVzZSBjaGFuZ2VzIHdp
bGwgd29yayB3aXRoIAp0aGUgY3lnd2luIHRhcmdldC4gVW5mb3J0dW5hdGVseSwgSSBkb24ndCBo
YXZlIGEgd2F5IHRvIHRlc3QgdGhlc2UgCmNoYW5nZXMgdXNpbmcgY3lnd2luLgoKT24gMi8xMy8y
NiAyMDowNSwgTmljaG9sYXMgVmluc29uIHdyb3RlOgo+IFRoZSBpMzg2LXBjIHRhcmdldCBub3cg
dXNlcyBhIGxpbmtlciBzY3JpcHQsIHNvIC1UdGV4dCBpcyBubyBsb25nZXIKPiByZXF1aXJlZC4K
PiAKPiBTaWduZWQtb2ZmLWJ5OiBOaWNob2xhcyBWaW5zb24gPG52aW5zb24yMzRAZ21haWwuY29t
Pgo+IC0tLQo+ICAgYWNpbmNsdWRlLm00IHwgMTMgKysrKysrKysrKysrLQo+ICAgY29uZmlndXJl
LmFjIHwgMjkgKysrKysrKysrKysrKysrKysrKysrKysrKystLS0KPiAgIDIgZmlsZXMgY2hhbmdl
ZCwgMzggaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKPiAKPiBkaWZmIC0tZ2l0IGEvYWNp
bmNsdWRlLm00IGIvYWNpbmNsdWRlLm00Cj4gaW5kZXggZmE3ODQwZjA5Li40NzhhYWI2ZDMgMTAw
NjQ0Cj4gLS0tIGEvYWNpbmNsdWRlLm00Cj4gKysrIGIvYWNpbmNsdWRlLm00Cj4gQEAgLTkzLDcg
KzkzLDE4IEBAIGVsc2UKPiAgIGZpCj4gICBncnViX2N2X3Byb2dfb2JqY29weV9hYnNvbHV0ZT15
ZXMKPiAgIGZvciBsaW5rX2FkZHIgaW4gMHgyMDAwIDB4ODAwMCAweDdDMDA7IGRvCj4gLSAgaWYg
QUNfVFJZX0NPTU1BTkQoWyR7Q0MtY2N9ICR7VEFSR0VUX0NGTEFHU30gJHtUQVJHRVRfTERGTEFH
U30gLW5vc3RkbGliICR7VEFSR0VUX0lNR19MREZMQUdTX0FDfSAke1RBUkdFVF9JTUdfQkFTRV9M
RE9QVH0sJGxpbmtfYWRkciBjb25mdGVzdC5vIC1vIGNvbmZ0ZXN0LmV4ZWNdKTsgdGhlbiA6Cj4g
Kwo+ICsgIHRhcmdldF9pbWdfYmFzZV9sZD0iJHtUQVJHRVRfSU1HX0JBU0VfTERPUFR9Igo+ICsg
IGNhc2UgIiR0YXJnZXRfaW1nX2Jhc2VfbGQiIGluCj4gKyAgICAqX2dydWJfdGV4dF9iYXNlKQo+
ICsgICAgICB0YXJnZXRfaW1nX2Jhc2VfbGQ9IiR7dGFyZ2V0X2ltZ19iYXNlX2xkfT0kbGlua19h
ZGRyIgo+ICsgICAgOzsKPiArICAgICopCj4gKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iJHt0
YXJnZXRfaW1nX2Jhc2VfbGR9LCRsaW5rX2FkZHIiCj4gKyAgICA7Owo+ICsgIGVzYWMKPiArCj4g
KyAgaWYgQUNfVFJZX0NPTU1BTkQoWyR7Q0MtY2N9ICR7VEFSR0VUX0NGTEFHU30gJHtUQVJHRVRf
TERGTEFHU30gLW5vc3RkbGliICR7VEFSR0VUX0lNR19MREZMQUdTX0FDfSAke3RhcmdldF9pbWdf
YmFzZV9sZH0gY29uZnRlc3QubyAtbyBjb25mdGVzdC5leGVjXSk7IHRoZW4gOgo+ICAgICBlbHNl
Cj4gICAgICAgQUNfTVNHX0VSUk9SKFske0NDLWNjfSBjYW5ub3QgbGluayBhdCBhZGRyZXNzICRs
aW5rX2FkZHJdKQo+ICAgICBmaQo+IGRpZmYgLS1naXQgYS9jb25maWd1cmUuYWMgYi9jb25maWd1
cmUuYWMKPiBpbmRleCAzMTA2YmIxMWQuLjRmZWJkMDg0ZCAxMDA2NDQKPiAtLS0gYS9jb25maWd1
cmUuYWMKPiArKysgYi9jb25maWd1cmUuYWMKPiBAQCAtMTQ1NCw2ICsxNDU0LDcgQEAgaWYgdGVz
dCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0geC1hcmNoLGkzODYgfHwgdGVzdCB4
JGdydWJfY3ZfdGFyZ2V0X2MKPiAgICAgIFRBUkdFVF9JTUdfTERGTEFHUz0nLW5vc3RkbGliIC1z
dGF0aWMgLVdsLC1wcmVsb2FkIC1XbCwtc2VnYWxpZ24sMjAnCj4gICAgICBUQVJHRVRfSU1HX0xE
RkxBR1NfQUM9Jy1ub3N0ZGxpYiAtc3RhdGljIC1XbCwtcHJlbG9hZCAtV2wsLXNlZ2FsaWduLDIw
Jwo+ICAgICAgVEFSR0VUX0lNR19CQVNFX0xET1BUPSItV2wsLWltYWdlX2Jhc2UiCj4gKyAgIFRB
UkdFVF9JTUdfQkFTRV9MRE9QVF9BUkdfU0VQPSIsIgo+ICAgICAgVEFSR0VUX0xERkxBR1NfT0xE
TUFHSUM9IiIKPiAgIGVsaWYgdGVzdCB4JGdydWJfY3ZfdGFyZ2V0X2NjX2xpbmtfZm9ybWF0ID0g
eC1taTM4NnBlIHx8IHRlc3QgeCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkz
ODZwZXAgOyB0aGVuCj4gICAgIFRBUkdFVF9BUFBMRV9MSU5LRVI9MAo+IEBAIC0xNDYxLDcgKzE0
NjIsOCBAQCBlbGlmIHRlc3QgeCRncnViX2N2X3RhcmdldF9jY19saW5rX2Zvcm1hdCA9IHgtbWkz
ODZwZSB8fCB0ZXN0IHgkZ3J1Yl9jdl90YXJnZXRfYwo+ICAgICBUQVJHRVRfSU1HX0xEU0NSSVBU
PSckKHRvcF9zcmNkaXIpJyIvY29uZi9pMzg2LWN5Z3dpbi1pbWcubGRzIgo+ICAgICBUQVJHRVRf
SU1HX0xERkxBR1M9Ii1XbCwtVCR7VEFSR0VUX0lNR19MRFNDUklQVH0iCj4gICAgIFRBUkdFVF9J
TUdfTERGTEFHU19BQz0iLVdsLC1UJHtzcmNkaXJ9L2NvbmYvaTM4Ni1jeWd3aW4taW1nLmxkcyIK
PiAtICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtVHRleHQiCj4gKyAgVEFSR0VUX0lNR19C
QVNFX0xET1BUPQoKVGhpcyBjaGFuZ2UgaXMgYSBtaXN0YWtlLiBJJ2xsIGZpeCBhbmQgcmVzZW5k
IHRoaXMgcGF0Y2guCgpSZWdhcmRzLApOaWNob2xhcyBWaW5zb24KCj4gKyAgVEFSR0VUX0lNR19C
QVNFX0xET1BUX0FSR19TRVA9IiwiCj4gICAgIFRBUkdFVF9JTUdfQ0ZMQUdTPQo+ICAgZWxzZQo+
ICAgICBUQVJHRVRfQVBQTEVfTElOS0VSPTAKPiBAQCAtMTQ2OSw3ICsxNDcxLDE2IEBAIGVsc2UK
PiAgICAgVEFSR0VUX0lNR19MRFNDUklQVD0KPiAgICAgVEFSR0VUX0lNR19MREZMQUdTPSctV2ws
LU4nCj4gICAgIFRBUkdFVF9JTUdfTERGTEFHU19BQz0nLVdsLC1OJwo+IC0gIFRBUkdFVF9JTUdf
QkFTRV9MRE9QVD0iLVdsLC1UdGV4dCIKPiArICBpZiB0ZXN0ICJ4JHRhcmdldF9jcHUtJHBsYXRm
b3JtIiAhPSAieGkzODYtcGMiOyB0aGVuCj4gKyAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1X
bCwtVHRleHQiCj4gKyAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUD0iLCIKPiArICBl
bHNlCj4gKyAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFQ9Ii1XbCwtLWRlZnN5bSxfZ3J1Yl90ZXh0
X2Jhc2UiCj4gKyAgICBUQVJHRVRfSU1HX0JBU0VfTERPUFRfQVJHX1NFUD0iPSIKPiArICAgIFRB
UkdFVF9JTUdfTERTQ1JJUFQ9JyQodG9wX3NyY2RpciknIi9jb25mL2kzODYtcGMta2VybmVsLmxk
cyIKPiArICAgIFRBUkdFVF9JTUdfTERGTEFHUz0iJHtUQVJHRVRfSU1HX0xERkxBR1N9IC1XbCwt
VCR7VEFSR0VUX0lNR19MRFNDUklQVH0iCj4gKyAgICBUQVJHRVRfSU1HX0xERkxBR1NfQUM9Ii1X
bCwtVCR7c3JjZGlyfS9jb25mL2kzODYtcGMta2VybmVsLmxkcyIKPiArICBmaQo+ICAgICBUQVJH
RVRfSU1HX0NGTEFHUz0KPiAgIGZpCj4gICAKPiBAQCAtMTgwMiw3ICsxODEzLDE4IEBAIGlmIHRl
c3QgIngkdGFyZ2V0X2NwdSIgPSB4aTM4NjsgdGhlbgo+ICAgICBpZiB0ZXN0ICIkcGxhdGZvcm0i
ICE9IGVtdSAmJiB0ZXN0ICJ4JFRBUkdFVF9BUFBMRV9MSU5LRVIiICE9IHgxIDsgdGhlbgo+ICAg
ICAgIGlmIHRlc3QgISAteiAiJFRBUkdFVF9JTUdfTERTQ1JJUFQiOyB0aGVuCj4gICAgICAgICAj
IENoZWNrIHN5bWJvbHMgcHJvdmlkZWQgYnkgbGlua2VyIHNjcmlwdC4KPiAtICAgICAgQ0ZMQUdT
PSIkVEFSR0VUX0NGTEFHUyAtbm9zdGRsaWIgJHtUQVJHRVRfSU1HX0xERkxBR1NfQUN9ICR7VEFS
R0VUX0lNR19CQVNFX0xET1BUfSwweDgwMDAiCj4gKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0i
JHtUQVJHRVRfSU1HX0JBU0VfTERPUFR9Igo+ICsgICAgICBjYXNlICIkdGFyZ2V0X2ltZ19iYXNl
X2xkIiBpbgo+ICsgICAgICAgICpfZ3J1Yl90ZXh0X2Jhc2UpCj4gKyAgICAgICAgICB0YXJnZXRf
aW1nX2Jhc2VfbGQ9IiR7dGFyZ2V0X2ltZ19iYXNlX2xkfT0iCj4gKyAgICAgICAgOzsKPiArICAg
ICAgICAqKQo+ICsgICAgICAgICAgdGFyZ2V0X2ltZ19iYXNlX2xkPSIke3RhcmdldF9pbWdfYmFz
ZV9sZH0sIgo+ICsgICAgICAgIDs7Cj4gKyAgICAgIGVzYWMKPiArICAgICAgdGFyZ2V0X2ltZ19i
YXNlX2xkPSIke3RhcmdldF9pbWdfYmFzZV9sZH0weDgwMDAiCj4gKyAgICAgIENGTEFHUz0iJFRB
UkdFVF9DRkxBR1MgLW5vc3RkbGliICR7VEFSR0VUX0lNR19MREZMQUdTX0FDfSAke3RhcmdldF9p
bWdfYmFzZV9sZH0iCj4gKyAgICAgIHRhcmdldF9pbWdfYmFzZV9sZD0iIgo+ICAgICAgIGZpCj4g
ICAgICAgZ3J1Yl9DSEVDS19CU1NfU1RBUlRfU1lNQk9MCj4gICAgICAgZ3J1Yl9DSEVDS19FTkRf
U1lNQk9MCj4gQEAgLTI0MDQsNiArMjQyNiw3IEBAIEFDX1NVQlNUKFRBUkdFVF9DQ0FTRkxBR1Mp
Cj4gICBBQ19TVUJTVChUQVJHRVRfSU1HX0xERkxBR1MpCj4gICBBQ19TVUJTVChUQVJHRVRfSU1H
X0NGTEFHUykKPiAgIEFDX1NVQlNUKFRBUkdFVF9JTUdfQkFTRV9MRE9QVCkKPiArQUNfU1VCU1Qo
VEFSR0VUX0lNR19CQVNFX0xET1BUX0FSR19TRVApCj4gICBBQ19TVUJTVChUQVJHRVRfQVBQTEVf
TElOS0VSKQo+ICAgCj4gICBBQ19TVUJTVChIT1NUX0NGTEFHUykKCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
