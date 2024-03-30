Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7BDD2C47DD9
	for <grub-devel@archiver.kernel.org>; Sat, 30 Mar 2024 06:48:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rqSVm-0007OP-4S; Sat, 30 Mar 2024 02:48:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1rqSVe-0007NT-Hf
 for Grub-devel@gnu.org; Sat, 30 Mar 2024 02:48:12 -0400
Received: from d.mail.sonic.net ([64.142.111.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <forestix@nom.one>) id 1rqSVb-0008Lf-Jn
 for Grub-devel@gnu.org; Sat, 30 Mar 2024 02:48:09 -0400
Received: from 192-184-191-176.static.sonic.net
 (192-184-191-176.static.sonic.net [192.184.191.176])
 (authenticated bits=0)
 by d.mail.sonic.net (8.16.1/8.16.1) with ESMTPA id 42U6m0mZ011332
 for <Grub-devel@gnu.org>; Fri, 29 Mar 2024 23:48:00 -0700
From: Forest <forestix@nom.one>
To: Grub-devel@gnu.org
Subject: [PATCH] cryptodisk: allow the user to retry failed passphrases
Date: Fri, 29 Mar 2024 23:48:00 -0700
Message-ID: <27df0jtgqhlnloor3pm9q89uhnnqlach4n@sonic.net>
MIME-Version: 1.0
X-Sonic-CAuth: UmFuZG9tSVbvuR4XfleCrTD3Ltxv4eElW4yEPje0vW01s3b1Z4Klc6+oum4Gm8YNm9Pc2da/4+HBG2/q4Rd5YF7JOPCdjc9C
X-Sonic-ID: C;nNj/cmHu7hGos8AtNC9zcw== M;Dn0Rc2Hu7hGos8AtNC9zcw==
X-Sonic-Spam-Details: 0.0/5.0 by cerberusd
Received-SPF: pass client-ip=64.142.111.50; envelope-from=forestix@nom.one;
 helo=d.mail.sonic.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_LOW=-0.7,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

SGksIGZvbGtzLgoKSSBoYXZlIGxvbmcgd2lzaGVkIHRoYXQgR1JVQiB3b3VsZCBnaXZlIG1lIGEg
Y2hhbmNlIHRvIHJldHJ5IHdoZW5ldmVyIEkKbWFrZSBhIHR5cG8gaW4gYSBMVUtTIHBhc3NwaHJh
c2UsIHJhdGhlciB0aGFuIGltbWVkaWF0ZWx5IGR1bXBpbmcgbWUgaW50bwp0aGUgcmVzY3VlIHNo
ZWxsLCBzbyBJIGZpbmFsbHkgdG9vayBhIGNyYWNrIGF0IGl0IG15c2VsZi4KCldvdWxkIHRoaXMg
YmUgYSB3ZWxjb21lIGFkZGl0aW9uPwoKVGhlIHBhdGNoIGlzIGEgYml0IGVhc2llciB0byByZWFk
IGluIGEgdmlld2VyIHRoYXQgaWdub3JlcyB3aGl0ZXNwYWNlLApzaW5jZSBhIGdvb2QgY2h1bmsg
b2YgdGhlIGNoYW5nZWQgbGluZXMgYXJlIGZyb20gcmVvcmRlcmluZyBhbmQgaW5kZW50aW5nCmV4
aXN0aW5nIGNvZGUuCgoKU2lnbmVkLW9mZi1ieTogRm9yZXN0IDxmb3Jlc3RpeEBub20ub25lPgot
LS0gYS9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svY3J5
cHRvZGlzay5jCkBAIC0xMDYzLDYgKzEwNjMsNyBAQAogICBncnViX2NyeXB0b2Rpc2tfZGV2X3Qg
Y3I7CiAgIHN0cnVjdCBjcnlwdG9kaXNrX3JlYWRfaG9va19jdHggcmVhZF9ob29rX2RhdGEgPSB7
MH07CiAgIGludCBhc2twYXNzID0gMDsKKyAgaW50IHRyaWVzOwogICBjaGFyICpwYXJ0ID0gTlVM
TDsKIAogICBkZXYgPSBncnViX2NyeXB0b2Rpc2tfZ2V0X2J5X3NvdXJjZV9kaXNrIChzb3VyY2Up
OwpAQCAtMTExNCwzMyArMTExNSw0OCBAQAogICAgIGlmICghZGV2KQogICAgICAgY29udGludWU7
CiAKLSAgICBpZiAoIWNhcmdzLT5rZXlfbGVuKQorICAgIGlmIChjYXJncy0+a2V5X2xlbikKKyAg
ICAgIHsKKwlyZXQgPSBjci0+cmVjb3Zlcl9rZXkgKHNvdXJjZSwgZGV2LCBjYXJncyk7CisJaWYg
KHJldCAhPSBHUlVCX0VSUl9OT05FKQorCSAgZ290byBlcnJvcjsKKyAgICAgIH0KKyAgICBlbHNl
CiAgICAgICB7CiAJLyogR2V0IHRoZSBwYXNzcGhyYXNlIGZyb20gdGhlIHVzZXIsIGlmIG5vIGtl
eSBkYXRhLiAqLwogCWFza3Bhc3MgPSAxOwotCXBhcnQgPSBncnViX3BhcnRpdGlvbl9nZXRfbmFt
ZSAoc291cmNlLT5wYXJ0aXRpb24pOwotCWdydWJfcHJpbnRmXyAoTl8oIkVudGVyIHBhc3NwaHJh
c2UgZm9yICVzJXMlcyAoJXMpOiAiKSwgc291cmNlLT5uYW1lLAotCQkgICAgIHNvdXJjZS0+cGFy
dGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKLQkJICAgICBwYXJ0ICE9IE5VTEwgPyBwYXJ0IDog
Tl8oIlVOS05PV04iKSwKLQkJICAgICBkZXYtPnV1aWQpOwotCWdydWJfZnJlZSAocGFydCk7Ci0K
IAljYXJncy0+a2V5X2RhdGEgPSBncnViX21hbGxvYyAoR1JVQl9DUllQVE9ESVNLX01BWF9QQVNT
UEhSQVNFKTsKIAlpZiAoY2FyZ3MtPmtleV9kYXRhID09IE5VTEwpCiAJICBnb3RvIGVycm9yX25v
X2Nsb3NlOwogCi0JaWYgKCFncnViX3Bhc3N3b3JkX2dldCAoKGNoYXIgKikgY2FyZ3MtPmtleV9k
YXRhLCBHUlVCX0NSWVBUT0RJU0tfTUFYX1BBU1NQSFJBU0UpKQorCWZvciAodHJpZXMgPSBHUlVC
X0NSWVBUT0RJU0tfUEFTU1BIUkFTRV9UUklFUzsgdHJpZXMgPiAwOyB0cmllcy0tKQogCSAgewot
CSAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJwYXNzcGhyYXNlIG5vdCBz
dXBwbGllZCIpOwotCSAgICBnb3RvIGVycm9yOworCSAgICBwYXJ0ID0gZ3J1Yl9wYXJ0aXRpb25f
Z2V0X25hbWUgKHNvdXJjZS0+cGFydGl0aW9uKTsKKwkgICAgZ3J1Yl9wcmludGZfIChOXygiRW50
ZXIgcGFzc3BocmFzZSBmb3IgJXMlcyVzICglcyk6ICIpLCBzb3VyY2UtPm5hbWUsCisJCQkgc291
cmNlLT5wYXJ0aXRpb24gIT0gTlVMTCA/ICIsIiA6ICIiLAorCQkJIHBhcnQgIT0gTlVMTCA/IHBh
cnQgOiBOXygiVU5LTk9XTiIpLAorCQkJIGRldi0+dXVpZCk7CisJICAgIGdydWJfZnJlZSAocGFy
dCk7CisKKwkgICAgaWYgKCFncnViX3Bhc3N3b3JkX2dldCAoKGNoYXIgKikgY2FyZ3MtPmtleV9k
YXRhLCBHUlVCX0NSWVBUT0RJU0tfTUFYX1BBU1NQSFJBU0UpKQorCSAgICAgIHsKKwkgICAgICAg
IGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgInBhc3NwaHJhc2Ugbm90IHN1cHBs
aWVkIik7CisJICAgICAgICBnb3RvIGVycm9yOworCSAgICAgIH0KKwkgICAgY2FyZ3MtPmtleV9s
ZW4gPSBncnViX3N0cmxlbiAoKGNoYXIgKikgY2FyZ3MtPmtleV9kYXRhKTsKKworICAgICAgICAg
ICAgcmV0ID0gY3ItPnJlY292ZXJfa2V5IChzb3VyY2UsIGRldiwgY2FyZ3MpOworCSAgICBpZiAo
cmV0ID09IEdSVUJfRVJSX05PTkUpCisJICAgICAgYnJlYWs7CisJICAgIGlmIChyZXQgIT0gR1JV
Ql9FUlJfQUNDRVNTX0RFTklFRCB8fCB0cmllcyA9PSAxKQorCSAgICAgIGdvdG8gZXJyb3I7CisJ
ICAgIGdydWJfcHV0c18gKE5fKCJJbnZhbGlkIHBhc3NwaHJhc2UuIikpOworCisJICAgIC8qIENs
ZWFyIHRoZSBsYXN0IGVycm9yIHRvIGF2b2lkIHJlY292ZXJfa2V5KCkgcmV0cnkgZmFpbHVyZS4g
Ki8KKwkgICAgZ3J1Yl9lcnJubyA9IEdSVUJfRVJSX05PTkU7CiAJICB9Ci0JY2FyZ3MtPmtleV9s
ZW4gPSBncnViX3N0cmxlbiAoKGNoYXIgKikgY2FyZ3MtPmtleV9kYXRhKTsKICAgICAgIH0KIAot
ICAgIHJldCA9IGNyLT5yZWNvdmVyX2tleSAoc291cmNlLCBkZXYsIGNhcmdzKTsKLSAgICBpZiAo
cmV0ICE9IEdSVUJfRVJSX05PTkUpCi0gICAgICBnb3RvIGVycm9yOwotCiAgICAgcmV0ID0gZ3J1
Yl9jcnlwdG9kaXNrX2luc2VydCAoZGV2LCBuYW1lLCBzb3VyY2UpOwogICAgIGlmIChyZXQgIT0g
R1JVQl9FUlJfTk9ORSkKICAgICAgIGdvdG8gZXJyb3I7Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9jcnlw
dG9kaXNrLmgKKysrIGIvaW5jbHVkZS9ncnViL2NyeXB0b2Rpc2suaApAQCAtNjQsNiArNjQsOSBA
QAogCiAjZGVmaW5lIEdSVUJfQ1JZUFRPRElTS19NQVhfS0VZRklMRV9TSVpFIDgxOTIKIAorLyog
TnVtYmVyIG9mIHBhc3NwaHJhc2UgYXR0ZW1wdHMgdGhlIHVzZXIgaXMgYWxsb3dlZC4gTXVzdCBi
ZSA+IDAuICovCisjZGVmaW5lIEdSVUJfQ1JZUFRPRElTS19QQVNTUEhSQVNFX1RSSUVTIDMKKwog
c3RydWN0IGdydWJfY3J5cHRvZGlzazsKIAogdHlwZWRlZiBnY3J5X2Vycl9jb2RlX3QKCl9fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFp
bGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1h
bi9saXN0aW5mby9ncnViLWRldmVsCg==
