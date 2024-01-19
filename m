Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 89A6DC4725D
	for <grub-devel@archiver.kernel.org>; Fri, 19 Jan 2024 10:30:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQm8o-0007b2-Ae; Fri, 19 Jan 2024 05:30:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rQm8h-0007YJ-6q
 for grub-devel@gnu.org; Fri, 19 Jan 2024 05:30:19 -0500
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rQm8f-0005Gz-Cp
 for grub-devel@gnu.org; Fri, 19 Jan 2024 05:30:18 -0500
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 439E739DE3D
 for <grub-devel@gnu.org>; Fri, 19 Jan 2024 11:30:33 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id 1XUPWnji1sP3 for <grub-devel@gnu.org>;
 Fri, 19 Jan 2024 11:29:17 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPS id E782C39DE56
 for <grub-devel@gnu.org>; Fri, 19 Jan 2024 11:29:16 +0100 (CET)
Message-ID: <71538fee-34e5-4d4a-81b5-91bcf5d1b08b@plouf.fr.eu.org>
Date: Fri, 19 Jan 2024 11:28:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Subject: [PATCH] util/grub.d/30_os-prober.in: Fix GRUB_OS_PROBER_SKIP_LIST for
 non-EFI
To: grub-devel@gnu.org
Content-Language: en-US
Organization: Plouf !
Received-SPF: pass client-ip=178.132.17.28;
 envelope-from=pascal@plouf.fr.eu.org; helo=bamako.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

R1JVQiBkb2N1bWVudGF0aW9uIHN0YXRlczoKCidHUlVCX09TX1BST0JFUl9TS0lQX0xJU1QnCiAg
TGlzdCBvZiBzcGFjZS1zZXBhcmF0ZWQgRlMgVVVJRHMgb2YgZmlsZXN5c3RlbXMgdG8gYmUgaWdu
b3JlZCBmcm9tCiAgb3MtcHJvYmVyIG91dHB1dC4gRm9yIGVmaSBjaGFpbmxvYWRlcnMgaXQncyA8
VVVJRD5APEVGSSBGSUxFPgoKQnV0IHRoZSBhY3R1YWwgYmVoYXZpb3VyIGRvZXMgbm90IG1hdGNo
IHRoaXMgZGVzY3JpcHRpb24uIFNldHRpbmcKCiAgR1JVQl9PU19QUk9CRVJfU0tJUF9MSVNUPSI8
VVVJRD4iCgpkb2VzIG5vdCBpZ25vcmUgbm9uLUVGSSBib290IGxvYWRlcnMgZGV0ZWN0ZWQgb24g
ZmlsZXN5c3RlbSA8VVVJRD4uCkluIG9yZGVyIHRvIHNraXAgbm9uLUVGSSBib290IGxvYWRlcnMs
IHlvdSBtdXN0IHNldAoKICBHUlVCX09TX1BST0JFUl9TS0lQX0xJU1Q9IjxVVUlEPkA8REVWSUNF
PiIKCndoaWNoIGlzIGJvdGggYWJzdXJkIChVVUlEIGFuZCBkZXZpY2UgYXJlIHJlZHVuZGFudCkg
YW5kIHdyb25nCihkZXZpY2UgbmFtZXMgc3VjaCBhcyAvZGV2L3NkKiBtYXkgbm90IGJlIHBlcnNp
c3RlbnQgYWNyb3NzIGJvb3RzKS4KClRoaXMgcGF0Y2ggZml4ZXMgdGhlIGRldGVjdGlvbiBvZiAi
QDxFRkkgRklMRT4iIGluIHRoZSBkZXZpY2Ugc3RyaW5nCnJlcG9ydGVkIGJ5IG9zLXByb2Jlci4K
CkZpeGVzOiA1NWU3MDZjOSAoQWRkIEdSVUJfT1NfUFJPQkVSX1NLSVBfTElTVCB0byBzZWxlY3Rp
dmVseSBza2lwcGluZyBzeXN0ZW1zKQoKTm90ZTogdGhlIFVVSUQgbWF0Y2hpbmcgcmVnZXggdXNl
cyB3b3JkIGJvdW5kYXJpZXMgJ1xiJyBidXQgJ0AnIGlzCm5vdCBhIHdvcmQgY2hhcmFjdGVyLiBB
cyBhIGNvbnNlcXVlbmNlLCBzZXR0aW5nCgogIEdSVUJfT1NfUFJPQkVSX1NLSVBfTElTVD0iPFVV
SUQ+QDxBTllUSElORz4iCgp3aWxsIGlnbm9yZSBub24tRUZJIGJvb3QgbG9hZGVycyBkZXRlY3Rl
ZCBvbiBmaWxlc3lzdGVtIDxVVUlEPiBldmVuCnRob3VnaCB0aGUgZ29hbCBpcyB0byBpZ25vcmUg
YSBnaXZlbiBFRkkgYm9vdCBsb2FkZXIgb25seS4KSG93ZXZlciBJIHRoaW5rIHRoaXMgaXMgZGVz
aXJhYmxlIHRvIHByZXNlcnZlIHRoZSBiZWhhdmlvdXIgb2YKZXhpc3Rpbmcgc2V0dXBzIHdoaWNo
IHVzZSBHUlVCX09TX1BST0JFUl9TS0lQX0xJU1Q9IjxVVUlEPkA8REVWSUNFPiIuCgpTaWduZWQt
b2ZmLWJ5OiBQYXNjYWwgSGFtYm91cmcgPHBhc2NhbEBwbG91Zi5mci5ldS5vcmc+Ci0tLQogdXRp
bC9ncnViLmQvMzBfb3MtcHJvYmVyLmluIHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0
aW9uKCspLCAxIGRlbGV0aW9uKC0pCgpkaWZmIC0tZ2l0IGEvdXRpbC9ncnViLmQvMzBfb3MtcHJv
YmVyLmluIGIvdXRpbC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCmluZGV4IGU5ZTIxNzIwOC4uYTI0
YzAxMzM0IDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8zMF9vcy1wcm9iZXIuaW4KKysrIGIvdXRp
bC9ncnViLmQvMzBfb3MtcHJvYmVyLmluCkBAIC0xMjUsNyArMTI1LDcgQEAgZm9yIE9TIGluICR7
T1NQUk9CRUR9IDsgZG8KICAgaWYgVVVJRD0iYCR7Z3J1Yl9wcm9iZX0gLS10YXJnZXQ9ZnNfdXVp
ZCAtLWRldmljZSAke0RFVklDRSVAKn1gIjsgdGhlbgogICAgIEVYUFVVSUQ9IiRVVUlEIgogCi0g
ICAgaWYgWyB4IiR7REVWSUNFIypAfSIgIT0geCBdIDsgdGhlbgorICAgIGlmIFsgeCIke0RFVklD
RSVAKn0iICE9IHgiJHtERVZJQ0V9IiBdIDsgdGhlbgogICAgICAgRVhQVVVJRD0iJHtFWFBVVUlE
fUAke0RFVklDRSMqQH0iCiAgICAgZmkKIAotLSAKMi4zMC4yCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnVi
LWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1
Yi1kZXZlbAo=
