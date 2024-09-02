Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7809ACD13CF
	for <grub-devel@archiver.kernel.org>; Mon,  2 Sep 2024 16:27:15 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sl9tH-00024e-5g; Mon, 02 Sep 2024 12:26:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sl9tC-00023T-BN
 for grub-devel@gnu.org; Mon, 02 Sep 2024 12:26:50 -0400
Received: from dibed.net-space.pl ([84.10.22.86])
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1sl9tA-00012u-Rs
 for grub-devel@gnu.org; Mon, 02 Sep 2024 12:26:50 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:52282 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S2100124AbkIBQ0p (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 2 Sep 2024 18:26:45 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 2 Sep 2024 18:26:43 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] date_unit_test: test dates outside of 32-bit unix
 range
Message-ID: <20240902162643.k5oka3spt5kayxsr@tomti.i.net-space.pl>
References: <20240817173023.3819-1-phcoder@gmail.com>
 <20240817173023.3819-2-phcoder@gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20240817173023.3819-2-phcoder@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gU2F0LCBBdWcgMTcsIDIwMjQgYXQgMDg6MzA6MjNQTSArMDMwMCwgVmxhZGltaXIgU2VyYmlu
ZW5rbyB3cm90ZToKPiBTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KPiAtLS0KPiAgdGVzdHMvZGF0ZV91bml0X3Rlc3QuYyB8IDM1ICsrKysrKysr
KysrKysrKysrKysrKysrKysrLS0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCAyNiBpbnNlcnRp
b25zKCspLCA5IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL3Rlc3RzL2RhdGVfdW5pdF90
ZXN0LmMgYi90ZXN0cy9kYXRlX3VuaXRfdGVzdC5jCj4gaW5kZXggOTk3NzRmMTk5Li5hNDg5ZmMz
ZDggMTAwNjQ0Cj4gLS0tIGEvdGVzdHMvZGF0ZV91bml0X3Rlc3QuYwo+ICsrKyBiL3Rlc3RzL2Rh
dGVfdW5pdF90ZXN0LmMKPiBAQCAtMjUsMTIgKzI1LDEzIEBACj4gICNpbmNsdWRlIDxncnViL3Rl
c3QuaD4KPgo+ICBzdGF0aWMgdm9pZAo+IC1kYXRlX3Rlc3QgKGdydWJfaW50MzJfdCB2KQo+ICtk
YXRlX3Rlc3QgKGdydWJfaW50NjRfdCB2KQo+ICB7Cj4gICAgc3RydWN0IGdydWJfZGF0ZXRpbWUg
ZHQ7Cj4gICAgdGltZV90IHQgPSB2Owo+ICAgIHN0cnVjdCB0bSAqZzsKPiAgICBpbnQgdzsKPiAr
ICBncnViX2ludDY0X3QgYmFjayA9IDA7Cj4KPiAgICBnID0gZ210aW1lICgmdCk7Cj4KPiBAQCAt
MzgsMjggKzM5LDMzIEBAIGRhdGVfdGVzdCAoZ3J1Yl9pbnQzMl90IHYpCj4KPiAgICB3ID0gZ3J1
Yl9nZXRfd2Vla2RheSAoJmR0KTsKPgo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX3NlYyA9
PSBkdC5zZWNvbmQsICJ0aW1lICVkIGJhZCBzZWNvbmQ6ICVkIHZzICVkIiwgdiwKPiArICBncnVi
X2RhdGV0aW1lMnVuaXh0aW1lICgmZHQsICZiYWNrKTsKPiArCj4gKyAgZ3J1Yl90ZXN0X2Fzc2Vy
dCAoZy0+dG1fc2VjID09IGR0LnNlY29uZCwgInRpbWUgJWxsZCBiYWQgc2Vjb25kOiAlZCB2cyAl
ZCIsIChsb25nIGxvbmcpdiwKPiAgCQkgICAgZy0+dG1fc2VjLCBkdC5zZWNvbmQpOwo+IC0gIGdy
dWJfdGVzdF9hc3NlcnQgKGctPnRtX21pbiA9PSBkdC5taW51dGUsICJ0aW1lICVkIGJhZCBtaW51
dGU6ICVkIHZzICVkIiwgdiwKPiArICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV9taW4gPT0gZHQu
bWludXRlLCAidGltZSAlbGxkIGJhZCBtaW51dGU6ICVkIHZzICVkIiwgKGxvbmcgbG9uZyl2LAo+
ICAJCSAgICBnLT50bV9taW4sIGR0Lm1pbnV0ZSk7Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+
dG1faG91ciA9PSBkdC5ob3VyLCAidGltZSAlZCBiYWQgaG91cjogJWQgdnMgJWQiLCB2LAo+ICsg
IGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX2hvdXIgPT0gZHQuaG91ciwgInRpbWUgJWxsZCBiYWQg
aG91cjogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYsCj4gIAkJICAgIGctPnRtX2hvdXIsIGR0Lmhv
dXIpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQgKGctPnRtX21kYXkgPT0gZHQuZGF5LCAidGltZSAl
ZCBiYWQgZGF5OiAlZCB2cyAlZCIsIHYsCj4gKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fbWRh
eSA9PSBkdC5kYXksICJ0aW1lICVsbGQgYmFkIGRheTogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYs
Cj4gIAkJICAgIGctPnRtX21kYXksIGR0LmRheSk7Cj4gLSAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+
dG1fbW9uICsgMSA9PSBkdC5tb250aCwgInRpbWUgJWQgYmFkIG1vbnRoOiAlZCB2cyAlZCIsIHYs
Cj4gKyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fbW9uICsgMSA9PSBkdC5tb250aCwgInRpbWUg
JWxsZCBiYWQgbW9udGg6ICVkIHZzICVkIiwobG9uZyBsb25nKXYsCj4gIAkJICAgIGctPnRtX21v
biArIDEsIGR0Lm1vbnRoKTsKPiAgICBncnViX3Rlc3RfYXNzZXJ0IChnLT50bV95ZWFyICsgMTkw
MCA9PSBkdC55ZWFyLAo+IC0JCSAgICAidGltZSAlZCBiYWQgeWVhcjogJWQgdnMgJWQiLCB2LAo+
ICsJCSAgICAidGltZSAlbGxkIGJhZCB5ZWFyOiAlZCB2cyAlZCIsIChsb25nIGxvbmcpdiwKPiAg
CQkgICAgZy0+dG1feWVhciArIDE5MDAsIGR0LnllYXIpOwo+IC0gIGdydWJfdGVzdF9hc3NlcnQg
KGctPnRtX3dkYXkgPT0gdywgInRpbWUgJWQgYmFkIHdlZWsgZGF5OiAlZCB2cyAlZCIsIHYsCj4g
KyAgZ3J1Yl90ZXN0X2Fzc2VydCAoZy0+dG1fd2RheSA9PSB3LCAidGltZSAlbGxkIGJhZCB3ZWVr
IGRheTogJWQgdnMgJWQiLCAobG9uZyBsb25nKXYsCj4gIAkJICAgIGctPnRtX3dkYXksIHcpOwo+
ICsgIGdydWJfdGVzdF9hc3NlcnQgKGJhY2sgPT0gdiwgInRpbWUgJWxsZCBiYWQgYmFjayB0cmFu
c2Zvcm06ICVsbGQiLCAobG9uZyBsb25nKXYsCj4gKwkJICAgIChsb25nIGxvbmcpYmFjayk7Cj4g
IH0KPgo+ICBzdGF0aWMgdm9pZAo+ICBkYXRlX3Rlc3RfaXRlciAodm9pZCkKPiAgewo+IC0gIGdy
dWJfaW50MzJfdCB0ZXN0c1tdID0geyAtMSwgMCwgKzEsIC0yMTMzMTU2MjU1LCBHUlVCX0lOVDMy
X01JTiwKPiArICBncnViX2ludDMyX3QgdGVzdHNbXSA9IHsgLTEsIDAsICsxLCA5NzgyMjQ1NTIs
IC0yMTMzMTU2MjU1LCAtMjExMDA5NDMyMSwgR1JVQl9JTlQzMl9NSU4sCj4gIAkJCSAgIEdSVUJf
SU5UMzJfTUFYIH07Cj4gKyAgZ3J1Yl9pbnQ2NF90IHRlc3RzNjRbXSA9IHsgNTc3NDk2NTIwMExM
LCA0MTA4NzAwNzI1TEwsIC01MDI5MTc5NzkyTEwgfTsKCldoZXJlIGRvIHRoZXNlIG51bWJlcnMg
Y29tZSBmcm9tPwoKPiAgICB1bnNpZ25lZCBpOwo+Cj4gICAgZm9yIChpID0gMDsgaSA8IEFSUkFZ
X1NJWkUgKHRlc3RzKTsgaSsrKQo+IEBAIC03MSw2ICs3NywxNyBAQCBkYXRlX3Rlc3RfaXRlciAo
dm9pZCkKPiAgICAgICAgZGF0ZV90ZXN0ICh4KTsKPiAgICAgICAgZGF0ZV90ZXN0ICgteCk7Cj4g
ICAgICB9Cj4gKyAgaWYgKHNpemVvZiAodGltZV90KSA+IDQpCj4gKyAgICB7Cj4gKyAgICAgIGZv
ciAoaSA9IDA7IGkgPCBBUlJBWV9TSVpFICh0ZXN0czY0KTsgaSsrKQo+ICsgICAgICAgIGRhdGVf
dGVzdCAodGVzdHM2NFtpXSk7Cj4gKyAgICAgIGZvciAoaSA9IDA7IGkgPCAxMDAwMDAwMDsgaSsr
KQo+ICsgICAgICAgIHsKPiArICAgICAgICAgIC8qIFJhbmdlcyBmcm9tIDAwNjQgdG8gNjg2OS4g
ICovCgpXaHk/Cgo+ICsgICAgICAgICAgZ3J1Yl9pbnQ2NF90IHggPSByYW5kICgpICsgKHJhbmQg
KCkgJSAxMDAgLSAyOCkgKiAoZ3J1Yl91aW50NjRfdClHUlVCX0lOVDMyX01BWDsKCk5pdCwgd3Jv
bmcgY29kaW5nIHN0eWxlIGZvciBjYXN0LiBJIGNhbiBzZWUgc2ltaWxhciBwcm9ibGVtcyBpbiBv
dGhlcgpwbGFjZXMgdG9vLi4uCgpEYW5pZWwKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
