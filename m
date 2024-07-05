Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 68EBDC30658
	for <grub-devel@archiver.kernel.org>; Fri,  5 Jul 2024 13:16:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sPina-00052f-BB; Fri, 05 Jul 2024 09:16:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <yyuankun@126.com>) id 1sPcoS-0005YE-5A
 for grub-devel@gnu.org; Fri, 05 Jul 2024 02:52:57 -0400
Received: from m15.mail.126.com ([45.254.50.224])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <yyuankun@126.com>) id 1sPcoP-0006RU-FD
 for grub-devel@gnu.org; Fri, 05 Jul 2024 02:52:55 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
 s=s110527; h=Date:From:Subject:Content-Type:MIME-Version:
 Message-ID; bh=AcwdwUS8PXJcaIqn48D1gISonrN2dtx+DULsM5YX290=; b=F
 ANZDiVIbWbKEO82oQpx3ppHQla6vjB6xjgApZX77gtcaeG/mf1SWPz+qtcoboyV1
 aSsY1S7vdB253/2YOLjzPvd1a5YuArVC9ldcUOOLg2JBzGaQfq+Fun9tbceQONrH
 k4KYjcPLMCfI9t8/eY+7Ot5j+WOaww4iHl1gHHGanM=
Received: from yyuankun$126.com ( [39.156.73.13] ) by
 ajax-webmail-wmsvr-41-114 (Coremail) ; Fri, 5 Jul 2024 14:52:32 +0800 (CST)
X-Originating-IP: [39.156.73.13]
Date: Fri, 5 Jul 2024 14:52:32 +0800 (CST)
From: =?GBK?B?1MDUtsCl?= <yyuankun@126.com>
To: Grub-devel@gnu.org
Subject: =?GBK?Q?=A1=BEBUG=A1=BFgrub2_serial_module_coredump?=
X-Priority: 3
X-Mailer: Coremail Webmail Server Version XT5.0.14 build 20230109(dcb5de15)
 Copyright (c) 2002-2024 www.mailtech.cn 126com
X-NTES-SC: AL_Qu2ZAv2dvUsu5CWaZekfm0cVgec+XMu2uPsg24RePJ94jAvjwQMYeEVaMUvn1fmJLjCOnAGOcR1t29h/ZKNyTaMt/RtvdsGKtTXsgXFtYW5qYQ==
Content-Type: multipart/mixed; 
 boundary="----=_Part_84362_1106720310.1720162352524"
MIME-Version: 1.0
Message-ID: <78187126.59d2.19081aa7d8d.Coremail.yyuankun@126.com>
X-Coremail-Locale: zh_CN
X-CM-TRANSID: _____wD3n5UwmIdm_MIjAA--.45541W
X-CM-SenderInfo: p11xt0xnxqqiyswou0bp/1tbiEAoTdWVLcQCmLQABsp
X-Coremail-Antispam: 1U5529EdanIXcx71UUUUU7vcSsGvfC2KfnxnUU==
Received-SPF: pass client-ip=45.254.50.224; envelope-from=yyuankun@126.com;
 helo=m15.mail.126.com
X-Spam_score_int: 36
X-Spam_score: 3.6
X-Spam_bar: +++
X-Spam_report: (3.6 / 5.0 requ) BAYES_00=-1.9, CHARSET_FARAWAY_HEADER=3.2,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001, MIME_CHARSET_FARAWAY=2.45,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 05 Jul 2024 09:16:23 -0400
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

------=_Part_84362_1106720310.1720162352524
Content-Type: multipart/alternative; 
	boundary="----=_Part_84364_811870720.1720162352524"

------=_Part_84364_811870720.1720162352524
Content-Type: text/plain; charset=GBK
Content-Transfer-Encoding: base64

SGVsbG8sIEkgcmVjZW50bHkgZGlzY292ZXJlZCBhIGJ1Zy4KCldoZW4gdXNpbmcgdGhlIHNlcmlh
bCBtb2R1bGUgaW4gdGhlIGdydWIgc2hlbGwsIHRoZXJlIHdhcyBubyByZXNwb25zZSBmcm9tIHRo
ZSBncnViIHNoZWxsLCBhbmQgaXQgaXMgaW5pdGlhbGx5IHN1c3BlY3RlZCB0byBiZSBhIGNvcmUg
ZHVtcC4KCgoKClRocm91Z2ggZGVidWdnaW5nIGFuYWx5c2lzIG9mIGdydWItY29yZS9rZXJuL2Fj
cGkuYywgZ3J1YjIgY3Jhc2hlZCBhZnRlciBncnViX21lbWNtcCAodGJsIC0+c2lnbmF0dXJlLCBz
aWcsIDQpIGluIGdydWItYWNwaV94c2R0X2ZpbmRfdGFibGUoKS4KCnRibCAtPlNpZ25hdHVyZSBv
YnRhaW5lZCBhbiBhZGRyZXNzIHRoYXQgZXhjZWVkZWQgZXhwZWN0YXRpb25zLgoKCgpJbiA2NCBi
aXQgWFNEVCwgcGVyaGFwcyB0aGUgbG9vcCB2YXJpYWJsZSBzIHNob3VsZCBiZSBtb3JlIGFwcHJv
cHJpYXRlIGJ5IGRpdmlkaW5nIGJ5IGdydWJfdWluaXQ2NF90PwoKRm9yIGV4YW1wbGUsCgoKCmdy
dWItY29yZS9rZXJuL2FjcGkuYyB8IDIgKy0KCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24o
KyksIDEgZGVsZXRpb24oLSkKCgoKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9hY3BpLmMg
Yi9ncnViLWNvcmUva2Vybi9hY3BpLmMKCmluZGV4IDQ4ZGVkNGUyZS4uOGZmMDgzNWQ1IDEwMDY0
NAoKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jCgorKysgYi9ncnViLWNvcmUva2Vybi9hY3Bp
LmMKCkBAIC03NSw3ICs3NSw3IEBAIGdydWJfYWNwaV94c2R0X2ZpbmRfdGFibGUgKHN0cnVjdCBn
cnViX2FjcGlfdGFibGVfaGVhZGVyICp4c2R0LCBjb25zdCBjaGFyICpzaWcpCgogICAgIHJldHVy
biAwOwoKICAgcHRyID0gKGdydWJfdW5hbGlnbmVkX3VpbnQ2NF90ICopICh4c2R0ICsgMSk7Cgot
ICBzID0gKHhzZHQtPmxlbmd0aCAtIHNpemVvZiAoKnhzZHQpKSAvIHNpemVvZiAoZ3J1Yl91aW50
MzJfdCk7CgorICBzID0gKHhzZHQtPmxlbmd0aCAtIHNpemVvZiAoKnhzZHQpKSAvIHNpemVvZiAo
Z3J1Yl91aW50NjRfdCk7CgogICBmb3IgKDsgczsgcy0tLCBwdHIrKykKCiAgICAgewoKICAgICAg
IHN0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp0Ymw7CgotLSAKCgoKCgoKCkhhcmR3YXJl
IHBsYXRmb3JtIHdoZXJlIHRoZSBwcm9ibGVtIG9jY3VycmVkOiB4ODZfNjQgVUVGSSBwbGF0Zm9y
bSwgQ1BVOiBIYWlndWFuZ6GiWmhhb1hpbgoKRG8geW91IGhhdmUgYW55IGJldHRlciBzdWdnZXN0
aW9ucyB0byBzb2x2ZSB0aGUgY3VycmVudCBwcm9ibGVtPwoKCgoKVGhhbmtzIQoK
------=_Part_84364_811870720.1720162352524
Content-Type: text/html; charset=GBK
Content-Transfer-Encoding: base64

PGRpdiBzdHlsZT0ibGluZS1oZWlnaHQ6MS43O2NvbG9yOiMwMDAwMDA7Zm9udC1zaXplOjE0cHg7
Zm9udC1mYW1pbHk6QXJpYWwiPjxwIHN0eWxlPSJtYXJnaW46MDsiPkhlbGxvLCBJIHJlY2VudGx5
IGRpc2NvdmVyZWQgYSBidWcuPC9wPjxwIHN0eWxlPSJtYXJnaW46MDsiPldoZW4gdXNpbmcgdGhl
IHNlcmlhbCBtb2R1bGUgaW4gdGhlIGdydWIgc2hlbGwsIHRoZXJlIHdhcyBubyByZXNwb25zZSBm
cm9tIHRoZSBncnViIHNoZWxsLCBhbmQgaXQgaXMgaW5pdGlhbGx5IHN1c3BlY3RlZCB0byBiZSBh
IGNvcmUgZHVtcC48L3A+PHAgc3R5bGU9Im1hcmdpbjowOyI+PGJyPjwvcD48cCBzdHlsZT0ibWFy
Z2luOjA7Ij5UaHJvdWdoIGRlYnVnZ2luZyBhbmFseXNpcyBvZiBncnViLWNvcmUva2Vybi9hY3Bp
LmMsIGdydWIyIGNyYXNoZWQgYWZ0ZXIgZ3J1Yl9tZW1jbXAgKHRibCAtJmd0O3NpZ25hdHVyZSwg
c2lnLCA0KSBpbiBncnViLWFjcGlfeHNkdF9maW5kX3RhYmxlKCkuPC9wPjxkaXYgc3R5bGU9Im1h
cmdpbjowOyI+dGJsIC0mZ3Q7U2lnbmF0dXJlIG9idGFpbmVkIGFuIGFkZHJlc3MgdGhhdCBleGNl
ZWRlZCBleHBlY3RhdGlvbnMuPC9kaXY+PGRpdiBzdHlsZT0ibWFyZ2luOjA7Ij48YnI+PC9kaXY+
PHAgc3R5bGU9Im1hcmdpbjowOyI+SW4gNjQgYml0IFhTRFQsIHBlcmhhcHMgdGhlIGxvb3AgdmFy
aWFibGUgcyBzaG91bGQgYmUgbW9yZSBhcHByb3ByaWF0ZSBieSBkaXZpZGluZyBieSBncnViX3Vp
bml0NjRfdD88L3A+PGRpdiBzdHlsZT0ibWFyZ2luOjA7Ij5Gb3IgZXhhbXBsZSw8L2Rpdj48ZGl2
IHN0eWxlPSJtYXJnaW46MDsiPjxicj48L2Rpdj48ZGl2IHN0eWxlPSJtYXJnaW46MDsiPjxwIHN0
eWxlPSJtYXJnaW46IDBweDsiPiBncnViLWNvcmUva2Vybi9hY3BpLmMgfCAyICstPC9wPjxwIHN0
eWxlPSJtYXJnaW46IDBweDsiPiZuYnNwOzEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwg
MSBkZWxldGlvbigtKTwvcD48cCBzdHlsZT0ibWFyZ2luOiAwcHg7Ij48YnI+PC9wPjxwIHN0eWxl
PSJtYXJnaW46IDBweDsiPmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9hY3BpLmMgYi9ncnVi
LWNvcmUva2Vybi9hY3BpLmM8L3A+PHAgc3R5bGU9Im1hcmdpbjogMHB4OyI+aW5kZXggNDhkZWQ0
ZTJlLi44ZmYwODM1ZDUgMTAwNjQ0PC9wPjxwIHN0eWxlPSJtYXJnaW46IDBweDsiPi0tLSBhL2dy
dWItY29yZS9rZXJuL2FjcGkuYzwvcD48cCBzdHlsZT0ibWFyZ2luOiAwcHg7Ij4rKysgYi9ncnVi
LWNvcmUva2Vybi9hY3BpLmM8L3A+PHAgc3R5bGU9Im1hcmdpbjogMHB4OyI+QEAgLTc1LDcgKzc1
LDcgQEAgZ3J1Yl9hY3BpX3hzZHRfZmluZF90YWJsZSAoc3RydWN0IGdydWJfYWNwaV90YWJsZV9o
ZWFkZXIgKnhzZHQsIGNvbnN0IGNoYXIgKnNpZyk8L3A+PHAgc3R5bGU9Im1hcmdpbjogMHB4OyI+
Jm5ic3A7ICZuYnNwOyAmbmJzcDtyZXR1cm4gMDs8L3A+PHAgc3R5bGU9Im1hcmdpbjogMHB4OyI+
Jm5ic3A7ICZuYnNwO3B0ciA9IChncnViX3VuYWxpZ25lZF91aW50NjRfdCAqKSAoeHNkdCArIDEp
OzwvcD48cCBzdHlsZT0ibWFyZ2luOiAwcHg7Ij4tJm5ic3A7IHMgPSAoeHNkdC0mZ3Q7bGVuZ3Ro
IC0gc2l6ZW9mICgqeHNkdCkpIC8gc2l6ZW9mIChncnViX3VpbnQzMl90KTs8L3A+PHAgc3R5bGU9
Im1hcmdpbjogMHB4OyI+KyZuYnNwOyBzID0gKHhzZHQtJmd0O2xlbmd0aCAtIHNpemVvZiAoKnhz
ZHQpKSAvIHNpemVvZiAoZ3J1Yl91aW50NjRfdCk7PC9wPjxwIHN0eWxlPSJtYXJnaW46IDBweDsi
PiZuYnNwOyAmbmJzcDtmb3IgKDsgczsgcy0tLCBwdHIrKyk8L3A+PHAgc3R5bGU9Im1hcmdpbjog
MHB4OyI+Jm5ic3A7ICZuYnNwOyAmbmJzcDt7PC9wPjxwIHN0eWxlPSJtYXJnaW46IDBweDsiPiZu
YnNwOyAmbmJzcDsgJm5ic3A7ICZuYnNwO3N0cnVjdCBncnViX2FjcGlfdGFibGVfaGVhZGVyICp0
Ymw7PC9wPjxwIHN0eWxlPSJtYXJnaW46IDBweDsiPi0tJm5ic3A7PC9wPjxkaXY+PGJyPjwvZGl2
PjwvZGl2PjxwIHN0eWxlPSJtYXJnaW46MDsiPjxicj48L3A+PHAgc3R5bGU9Im1hcmdpbjowOyI+
SGFyZHdhcmUgcGxhdGZvcm0gd2hlcmUgdGhlIHByb2JsZW0gb2NjdXJyZWQ6IHg4Nl82NCBVRUZJ
IHBsYXRmb3JtLCBDUFU6IEhhaWd1YW5noaJaaGFvWGluPC9wPjxwIHN0eWxlPSJtYXJnaW46MDsi
PkRvIHlvdSBoYXZlIGFueSBiZXR0ZXIgc3VnZ2VzdGlvbnMgdG8gc29sdmUgdGhlIGN1cnJlbnQg
cHJvYmxlbT88L3A+PHAgc3R5bGU9Im1hcmdpbjowOyI+PGJyPjwvcD48ZGl2IHN0eWxlPSJtYXJn
aW46MDsiPlRoYW5rcyE8L2Rpdj48ZGl2IHN0eWxlPSJtYXJnaW46MDsiPjxicj48L2Rpdj48L2Rp
dj4=
------=_Part_84364_811870720.1720162352524--

------=_Part_84362_1106720310.1720162352524
Content-Type: application/octet-stream; 
	name=0001-Fix-tbl-signature-taking-address-beyond-expected-on-.patch
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-Fix-tbl-signature-taking-address-beyond-expected-on-.patch"

RnJvbSA3ODkyNWY5YjQ0NzhmODE4ZjBlYWZiOGQyOTQyZTlhMzRlZjYzNjBjIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiB5dWV5dWFua3VuIDx5dWV5dWFua3VuQGt5bGlub3MuY24+CkRh
dGU6IEZyaSwgNSBKdWwgMjAyNCAxNDo0MzowNiArMDgwMApTdWJqZWN0OiBbUEFUQ0hdIEZpeCB0
YmwgLT5zaWduYXR1cmUgdGFraW5nIGFkZHJlc3MgYmV5b25kIGV4cGVjdGVkIG9uIHg4Nl82NAog
VUVGSSBYU0RUIHBsYXRmb3JtCgotLS0KIGdydWItY29yZS9rZXJuL2FjcGkuYyB8IDIgKy0KIDEg
ZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9rZXJuL2FjcGkuYyBiL2dydWItY29yZS9rZXJuL2FjcGkuYwppbmRleCA0OGRl
ZDRlMmUuLjhmZjA4MzVkNSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vYWNwaS5jCisrKyBi
L2dydWItY29yZS9rZXJuL2FjcGkuYwpAQCAtNzUsNyArNzUsNyBAQCBncnViX2FjcGlfeHNkdF9m
aW5kX3RhYmxlIChzdHJ1Y3QgZ3J1Yl9hY3BpX3RhYmxlX2hlYWRlciAqeHNkdCwgY29uc3QgY2hh
ciAqc2lnKQogICAgIHJldHVybiAwOwogCiAgIHB0ciA9IChncnViX3VuYWxpZ25lZF91aW50NjRf
dCAqKSAoeHNkdCArIDEpOwotICBzID0gKHhzZHQtPmxlbmd0aCAtIHNpemVvZiAoKnhzZHQpKSAv
IHNpemVvZiAoZ3J1Yl91aW50MzJfdCk7CisgIHMgPSAoeHNkdC0+bGVuZ3RoIC0gc2l6ZW9mICgq
eHNkdCkpIC8gc2l6ZW9mIChncnViX3VpbnQ2NF90KTsKICAgZm9yICg7IHM7IHMtLSwgcHRyKysp
CiAgICAgewogICAgICAgc3RydWN0IGdydWJfYWNwaV90YWJsZV9oZWFkZXIgKnRibDsKLS0gCjIu
NDMuMAoK
------=_Part_84362_1106720310.1720162352524
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

------=_Part_84362_1106720310.1720162352524--


