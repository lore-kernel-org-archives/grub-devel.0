Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78F95C5B552
	for <grub-devel@archiver.kernel.org>; Wed,  4 Jun 2025 09:01:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uMjzW-0001jj-Ha; Wed, 04 Jun 2025 05:00:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <iluceno@suse.de>) id 1uMjzV-0001jJ-5w
 for grub-devel@gnu.org; Wed, 04 Jun 2025 05:00:57 -0400
Received: from smtp-out2.suse.de ([195.135.223.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <iluceno@suse.de>) id 1uMjzT-0003FT-A9
 for grub-devel@gnu.org; Wed, 04 Jun 2025 05:00:56 -0400
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id 9D09420D5D;
 Wed,  4 Jun 2025 09:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1749027652; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=GY+bDuRy98aOl2XKIbJ/F2bIxJp1S9rc8GWJrprPEPI=;
 b=p12nYJmrAntv6QDg9tWdjDvZbroImPoCVSR2y4koyfyP2sIGMD3ndSxlEz34i/xSQ2n2u+
 o2aWsS8cv8jozi0DZvbZU+dwPHHLeDsTYOTyTnkw+vVxRlCttqrqNIdT7DIMiomsd8DCIU
 URzT5nUAb6lnK0dBriek2coP+Yj2rxM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1749027652;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=GY+bDuRy98aOl2XKIbJ/F2bIxJp1S9rc8GWJrprPEPI=;
 b=mz+7plKO0gbogV2TXZb5Y1VxPwAG7CTTXmzWCnK5gPPl4rOFBvvAb1xlR/MSsixYuxRn//
 tkmt8fnPTx/v+pCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1749027652; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=GY+bDuRy98aOl2XKIbJ/F2bIxJp1S9rc8GWJrprPEPI=;
 b=p12nYJmrAntv6QDg9tWdjDvZbroImPoCVSR2y4koyfyP2sIGMD3ndSxlEz34i/xSQ2n2u+
 o2aWsS8cv8jozi0DZvbZU+dwPHHLeDsTYOTyTnkw+vVxRlCttqrqNIdT7DIMiomsd8DCIU
 URzT5nUAb6lnK0dBriek2coP+Yj2rxM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1749027652;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version: content-transfer-encoding:content-transfer-encoding;
 bh=GY+bDuRy98aOl2XKIbJ/F2bIxJp1S9rc8GWJrprPEPI=;
 b=mz+7plKO0gbogV2TXZb5Y1VxPwAG7CTTXmzWCnK5gPPl4rOFBvvAb1xlR/MSsixYuxRn//
 tkmt8fnPTx/v+pCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 83D541369A;
 Wed,  4 Jun 2025 09:00:52 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id SG3AHUQLQGhxCgAAD6G6ig
 (envelope-from <iluceno@suse.de>); Wed, 04 Jun 2025 09:00:52 +0000
From: Ismael Luceno <iluceno@suse.de>
To: grub-devel@gnu.org
Cc: Michael Chang <mchang@suse.com>,
	Ismael Luceno <iluceno@suse.de>
Subject: [PATCH] grub-core/genmoddep.awk: Replace asorti with portable
 alternative
Date: Wed,  4 Jun 2025 11:00:10 +0200
Message-ID: <20250604090041.12161-2-iluceno@suse.de>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
X-Spamd-Result: default: False [-2.80 / 50.00]; BAYES_HAM(-3.00)[99.98%];
 MID_CONTAINS_FROM(1.00)[]; NEURAL_HAM_LONG(-1.00)[-1.000];
 R_MISSING_CHARSET(0.50)[]; NEURAL_HAM_SHORT(-0.20)[-0.997];
 MIME_GOOD(-0.10)[text/plain]; MIME_TRACE(0.00)[0:+];
 TO_DN_SOME(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 FUZZY_BLOCKED(0.00)[rspamd.com]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_THREE(0.00)[3];
 RCVD_COUNT_TWO(0.00)[2]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:mid];
 RCVD_TLS_ALL(0.00)[]
Received-SPF: pass client-ip=195.135.223.131; envelope-from=iluceno@suse.de;
 helo=smtp-out2.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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

YXNvcnRpIGlzIG9ubHkgaW1wbGVtZW50ZWQgYnkgR0FXSzsgcmVwbGFjZSBieSB0aGUgc29ydCBz
eXN0ZW0gY29tbWFuZCwKc28gdGhhdCB3ZSBjYW4gYnVpbGQgd2l0aCBvdGhlciBpbXBsZW1lbnRh
dGlvbnMuCgpGaXhlczogODc2NDhlOWMxMmEzICgiZ3J1Yi1jb3JlL2dlbm1vZGRlcC5hd2s6IEVu
c3VyZSBvdXRwdXQgaXMgZGV0ZXJtaW5pc3RpYyIsIDIwMjMtMDYtMDEpClNpZ25lZC1vZmYtYnk6
IElzbWFlbCBMdWNlbm8gPGlsdWNlbm9Ac3VzZS5kZT4KLS0tCiBncnViLWNvcmUvZ2VubW9kZGVw
LmF3ayB8IDExICsrKystLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCA3
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9nZW5tb2RkZXAuYXdrIGIvZ3J1
Yi1jb3JlL2dlbm1vZGRlcC5hd2sKaW5kZXggYWI0NTdjYjJiNTY0Li42NmVjYjRiMWQwNWIgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9nZW5tb2RkZXAuYXdrCisrKyBiL2dydWItY29yZS9nZW5tb2Rk
ZXAuYXdrCkBAIC01MCwyMiArNTAsMTkgQEAgRU5EIHsKICAgdG90YWxfZGVwY291bnQgPSAwCiAK
ICAgZm9yIChtb2QgaW4gbW9kdGFiKSB7CisgICAgc29ydF9jbWQgPSAic29ydCAtdSA+ICIgbW9k
ICIuZGVwcyIKICAgICAjIFJlbW92ZSBkdXBsaWNhdGlvbnMuCiAgICAgc3BsaXQobW9kdGFiW21v
ZF0sIGRlcG1vZHMsICIgIik7Ci0gICAgZm9yIChkZXBtb2QgaW4gdW5pcW1vZHMpIHsKLSAgICAg
IGRlbGV0ZSB1bmlxbW9kc1tkZXBtb2RdOwotICAgIH0KICAgICBmb3IgKGkgaW4gZGVwbW9kcykg
ewogICAgICAgZGVwbW9kID0gZGVwbW9kc1tpXTsKICAgICAgICMgSWdub3JlIGtlcm5lbCwgYXMg
YWx3YXlzIGxvYWRlZC4KICAgICAgIGlmIChkZXBtb2QgIT0gImtlcm5lbCIgJiYgZGVwbW9kICE9
IG1vZCkKLQl1bmlxbW9kc1tkZXBtb2RdID0gMTsKKwlwcmludCBkZXBtb2QgfCBzb3J0X2NtZAog
ICAgIH0KKyAgICBjbG9zZShzb3J0X2NtZCkKICAgICBtb2RsaXN0ID0gIiIKICAgICBkZXBjb3Vu
dFttb2RdID0gMAotICAgIG4gPSBhc29ydGkodW5pcW1vZHMsIHcpCi0gICAgZm9yIChpID0gMTsg
aSA8PSBuOyBpKyspIHsKLSAgICAgIGRlcG1vZCA9IHdbaV0KKyAgICB3aGlsZSAoZ2V0bGluZSBk
ZXBtb2QgPCAobW9kICIuZGVwcyIpID09IDEpIHsKICAgICAgIG1vZGxpc3QgPSBtb2RsaXN0ICIg
IiBkZXBtb2Q7CiAgICAgICBpbnZlcnNlX2RlcGVuZGVuY2llc1tkZXBtb2RdID0gaW52ZXJzZV9k
ZXBlbmRlbmNpZXNbZGVwbW9kXSAiICIgbW9kCiAgICAgICBkZXBjb3VudFttb2RdKysKLS0gCjIu
NDkuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
