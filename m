Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E0252C83F17
	for <grub-devel@archiver.kernel.org>; Wed, 23 Jul 2025 15:40:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1ueba1-0001OZ-Ic; Wed, 23 Jul 2025 11:40:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uebZz-0001Hq-8j
 for grub-devel@gnu.org; Wed, 23 Jul 2025 11:40:27 -0400
Received: from ns010.servermx.com ([51.195.116.226])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <km@mkukri.xyz>) id 1uebZw-0008D0-U2
 for grub-devel@gnu.org; Wed, 23 Jul 2025 11:40:27 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Idc66BD66p57wIxtWqVO/H4/Dkyn5EOQWM7A6VJurP4=; b=GO9Wjtke1c4jk6JxbbD3Nj1MUI
 ui159iZQzfpiMu7Fgd/uK0e3CTAqTAQihXr3WjlJAHtg6gKn9KfDa2OYBjuLIzHkrWxpu8Y0Ufvx+
 rGrgce7E87oYPwMbioLp65whsm68JqROANYG2vmtkqPDyGqdtjuM4vzYE9SemjJUIhi4=;
Received: by exim4;
	Wed, 23 Jul 2025 17:40:19 +0200
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=servermx.com; s=servermx; h=Content-Transfer-Encoding:MIME-Version:
 Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
 Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
 :Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=Idc66BD66p57wIxtWqVO/H4/Dkyn5EOQWM7A6VJurP4=; b=GO9Wjtke1c4jk6JxbbD3Nj1MUI
 ui159iZQzfpiMu7Fgd/uK0e3CTAqTAQihXr3WjlJAHtg6gKn9KfDa2OYBjuLIzHkrWxpu8Y0Ufvx+
 rGrgce7E87oYPwMbioLp65whsm68JqROANYG2vmtkqPDyGqdtjuM4vzYE9SemjJUIhi4=;
Received: by exim4;
	Wed, 23 Jul 2025 17:40:15 +0200
From: km@mkukri.xyz
To: grub-devel@gnu.org
Cc: Doug Goldstein <cardoe@cardoe.com>
Subject: [PATCH] zfs: fix LINUX_ROOT_DEVICE when grub-probe fails
Date: Wed, 23 Jul 2025 16:40:04 +0100
Message-Id: <20250723154004.249769-1-km@mkukri.xyz>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Feedback-ID: outgoingmessage:mkukri.xyz:ns12.servermx.com:servermx.com
Received-SPF: pass client-ip=51.195.116.226; envelope-from=km@mkukri.xyz;
 helo=ns010.servermx.com
X-Spam_score_int: 6
X-Spam_score: 0.6
X-Spam_bar: /
X-Spam_report: (0.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FROM_SUSPICIOUS_NTLD=0.5, FROM_SUSPICIOUS_NTLD_FP=1.999,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=no autolearn_force=no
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

RnJvbTogRG91ZyBHb2xkc3RlaW4gPGNhcmRvZUBjYXJkb2UuY29tPgoKV2hlbiBncnViLXByb2Jl
IGZhaWxzLCB0aGUgY3VycmVudCBjb2RlIGlzIHRvIGp1c3Qgc3R1ZmYgYW4gZW1wdHkgcmVzdWx0
CmluIHdoaWNoIGNhdXNlcyB0aGUgdXNlciB0byBub3Qga25vd2luZ2x5IGhhdmUgYSBzeXN0ZW0g
dGhhdCBubyBsb25nZXIKYm9vdHMuIGdydWItcHJvYmUgY2FuIGZhaWwgYmVjYXVzZSB0aGUgWkZT
IHBvb2wgdGhhdCBjb250YWlucyB0aGUgcm9vdApmaWxlc3lzdGVtIG1pZ2h0IGhhdmUgZmVhdHVy
ZXMgdGhhdCBncnViIGRvZXMgbm90IHlldCBzdXBwb3J0IHdoaWNoIGlzIGEKY29tbW9uIGNvbmZp
Z3VyYXRpb24gZm9yIHBlb3BsZSB3aXRoIGEgcnBvb2wgYW5kIGEgYnBvb2wuIFRoaXMgYmVoYXZp
b3IKdXNlcyB0aGUgemRiIHV0aWxpdHkgdG8gZHVtcCB0aGUgc2FtZSB2YWx1ZSBhcyB0aGUgZmls
ZXN5c3RlbSBsYWJlbAp3b3VsZCBwcmludC4KClNpZ25lZC1vZmYtYnk6IERvdWcgR29sZHN0ZWlu
IDxjYXJkb2VAY2FyZG9lLmNvbT4KLS0tCiB1dGlsL2dydWIuZC8xMF9saW51eC5pbiAgICAgfCAy
ICstCiB1dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4gfCAyICstCiAyIGZpbGVzIGNoYW5nZWQs
IDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWIu
ZC8xMF9saW51eC5pbiBiL3V0aWwvZ3J1Yi5kLzEwX2xpbnV4LmluCmluZGV4IGU4YjAxYzBkMC4u
MzNhMjViYThmIDEwMDY0NAotLS0gYS91dGlsL2dydWIuZC8xMF9saW51eC5pbgorKysgYi91dGls
L2dydWIuZC8xMF9saW51eC5pbgpAQCAtNzEsNyArNzEsNyBAQCBjYXNlIHgiJEdSVUJfRlMiIGlu
CiAJICAgIEdSVUJfQ01ETElORV9MSU5VWD0icm9vdGZsYWdzPXN1YnZvbD0ke3Jvb3RzdWJ2b2x9
ICR7R1JVQl9DTURMSU5FX0xJTlVYfSIKIAlmaTs7CiAgICAgeHpmcykKLQlycG9vbD1gJHtncnVi
X3Byb2JlfSAtLWRldmljZSAke0dSVUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYv
bnVsbCB8fCB0cnVlYAorCXJwb29sPWAke2dydWJfcHJvYmV9IC0tZGV2aWNlICR7R1JVQl9ERVZJ
Q0V9IC0tdGFyZ2V0PWZzX2xhYmVsIDI+L2Rldi9udWxsIHx8IHpkYiAtbCAke0dSVUJfREVWSUNF
fSB8IGF3ayAtRiBcJyAnLyBuYW1lLyB7IHByaW50ICQyIH0nYAogCWJvb3Rmcz0iYG1ha2Vfc3lz
dGVtX3BhdGhfcmVsYXRpdmVfdG9faXRzX3Jvb3QgLyB8IHNlZCAtZSAicyxAJCwsImAiCiAJTElO
VVhfUk9PVF9ERVZJQ0U9IlpGUz0ke3Jwb29sfSR7Ym9vdGZzJS99IgogCTs7CmRpZmYgLS1naXQg
YS91dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4gYi91dGlsL2dydWIuZC8yMF9saW51eF94ZW4u
aW4KaW5kZXggM2IxZjQ3MDQ5Li45NjIxMGMyNGQgMTAwNjQ0Ci0tLSBhL3V0aWwvZ3J1Yi5kLzIw
X2xpbnV4X3hlbi5pbgorKysgYi91dGlsL2dydWIuZC8yMF9saW51eF94ZW4uaW4KQEAgLTc5LDcg
Kzc5LDcgQEAgY2FzZSB4IiRHUlVCX0ZTIiBpbgogCSAgICBHUlVCX0NNRExJTkVfTElOVVg9InJv
b3RmbGFncz1zdWJ2b2w9JHtyb290c3Vidm9sfSAke0dSVUJfQ01ETElORV9MSU5VWH0iCiAJZmk7
OwogICAgIHh6ZnMpCi0JcnBvb2w9YCR7Z3J1Yl9wcm9iZX0gLS1kZXZpY2UgJHtHUlVCX0RFVklD
RX0gLS10YXJnZXQ9ZnNfbGFiZWwgMj4vZGV2L251bGwgfHwgdHJ1ZWAKKwlycG9vbD1gJHtncnVi
X3Byb2JlfSAtLWRldmljZSAke0dSVUJfREVWSUNFfSAtLXRhcmdldD1mc19sYWJlbCAyPi9kZXYv
bnVsbCB8fCB6ZGIgLWwgJHtHUlVCX0RFVklDRX0gfCBhd2sgLUYgXCcgJy8gbmFtZS8geyBwcmlu
dCAkMiB9J2AKIAlib290ZnM9ImBtYWtlX3N5c3RlbV9wYXRoX3JlbGF0aXZlX3RvX2l0c19yb290
IC8gfCBzZWQgLWUgInMsQCQsLCJgIgogCUxJTlVYX1JPT1RfREVWSUNFPSJaRlM9JHtycG9vbH0k
e2Jvb3RmcyUvfSIKIAk7OwotLSAKMi4yNC4zIChBcHBsZSBHaXQtMTI4KQoKCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
