Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E7B07CA0EE8
	for <grub-devel@archiver.kernel.org>; Wed, 17 Sep 2025 07:00:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uym8w-0002Ip-Ru; Wed, 17 Sep 2025 02:59:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tzimmermann@suse.de>)
 id 1uym8s-0002HU-Ks
 for grub-devel@gnu.org; Wed, 17 Sep 2025 02:59:50 -0400
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tzimmermann@suse.de>)
 id 1uym8q-00033U-J1
 for grub-devel@gnu.org; Wed, 17 Sep 2025 02:59:50 -0400
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org
 [IPv6:2a07:de40:b281:104:10:150:64:97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id B749E1F749
 for <grub-devel@gnu.org>; Wed, 17 Sep 2025 06:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1758092384; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=slx7JLY4e0jyKSsyoRgExvyIR+q2glWOzTovU1dajUg=;
 b=M5wVkdZGX/+M0xSM/h5XqGXokQa+b09i+VE/GsKIWVHUZKYAKmVRT9magrRuheElmTBSg7
 iD3beultafH5xf1hQkOsY88z8JlEg5hHj1vB/LRCLaR3umVFhBuMmstwYoboIvJYmqf1Z0
 GBs9k5z0qp61qfHRgSquHtHXKBUfxxo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1758092384;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=slx7JLY4e0jyKSsyoRgExvyIR+q2glWOzTovU1dajUg=;
 b=IgXKEgiQNth1h9lu2EUf3TnI36az9W7IKpecU+/WOfl0tJwC+/YGw0Q3FKXwGOvlL5auW8
 BDTtkkKSk1021IBw==
Authentication-Results: smtp-out2.suse.de;
 dkim=pass header.d=suse.de header.s=susede2_rsa header.b=M5wVkdZG;
 dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=IgXKEgiQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1758092384; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=slx7JLY4e0jyKSsyoRgExvyIR+q2glWOzTovU1dajUg=;
 b=M5wVkdZGX/+M0xSM/h5XqGXokQa+b09i+VE/GsKIWVHUZKYAKmVRT9magrRuheElmTBSg7
 iD3beultafH5xf1hQkOsY88z8JlEg5hHj1vB/LRCLaR3umVFhBuMmstwYoboIvJYmqf1Z0
 GBs9k5z0qp61qfHRgSquHtHXKBUfxxo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1758092384;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=slx7JLY4e0jyKSsyoRgExvyIR+q2glWOzTovU1dajUg=;
 b=IgXKEgiQNth1h9lu2EUf3TnI36az9W7IKpecU+/WOfl0tJwC+/YGw0Q3FKXwGOvlL5auW8
 BDTtkkKSk1021IBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A4C0E1368D
 for <grub-devel@gnu.org>; Wed, 17 Sep 2025 06:59:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id VjJMJmBcymgmZwAAD6G6ig
 (envelope-from <tzimmermann@suse.de>)
 for <grub-devel@gnu.org>; Wed, 17 Sep 2025 06:59:44 +0000
Message-ID: <4152de2c-ea9c-440c-a749-542e90f906e8@suse.de>
Date: Wed, 17 Sep 2025 08:59:44 +0200
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] loader/i386/linux: Transfer EDID information to kernel
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20250916114900.266846-1-tzimmermann@suse.de>
Content-Language: en-US
From: Thomas Zimmermann <tzimmermann@suse.de>
Autocrypt: addr=tzimmermann@suse.de; keydata=
 xsBNBFs50uABCADEHPidWt974CaxBVbrIBwqcq/WURinJ3+2WlIrKWspiP83vfZKaXhFYsdg
 XH47fDVbPPj+d6tQrw5lPQCyqjwrCPYnq3WlIBnGPJ4/jreTL6V+qfKRDlGLWFjZcsrPJGE0
 BeB5BbqP5erN1qylK9i3gPoQjXGhpBpQYwRrEyQyjuvk+Ev0K1Jc5tVDeJAuau3TGNgah4Yc
 hdHm3bkPjz9EErV85RwvImQ1dptvx6s7xzwXTgGAsaYZsL8WCwDaTuqFa1d1jjlaxg6+tZsB
 9GluwvIhSezPgnEmimZDkGnZRRSFiGP8yjqTjjWuf0bSj5rUnTGiyLyRZRNGcXmu6hjlABEB
 AAHNJ1Rob21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPsLAjgQTAQgAOAIb
 AwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftODH
 AAoJEGgNwR1TC3ojx1wH/0hKGWugiqDgLNXLRD/4TfHBEKmxIrmfu9Z5t7vwUKfwhFL6hqvo
 lXPJJKQpQ2z8+X2vZm/slsLn7J1yjrOsoJhKABDi+3QWWSGkaGwRJAdPVVyJMfJRNNNIKwVb
 U6B1BkX2XDKDGffF4TxlOpSQzdtNI/9gleOoUA8+jy8knnDYzjBNOZqLG2FuTdicBXblz0Mf
 vg41gd9kCwYXDnD91rJU8tzylXv03E75NCaTxTM+FBXPmsAVYQ4GYhhgFt8S2UWMoaaABLDe
 7l5FdnLdDEcbmd8uLU2CaG4W2cLrUaI4jz2XbkcPQkqTQ3EB67hYkjiEE6Zy3ggOitiQGcqp
 j//OwE0EWznS4AEIAMYmP4M/V+T5RY5at/g7rUdNsLhWv1APYrh9RQefODYHrNRHUE9eosYb
 T6XMryR9hT8XlGOYRwKWwiQBoWSDiTMo/Xi29jUnn4BXfI2px2DTXwc22LKtLAgTRjP+qbU6
 3Y0xnQN29UGDbYgyyK51DW3H0If2a3JNsheAAK+Xc9baj0LGIc8T9uiEWHBnCH+RdhgATnWW
 GKdDegUR5BkDfDg5O/FISymJBHx2Dyoklv5g4BzkgqTqwmaYzsl8UxZKvbaxq0zbehDda8lv
 hFXodNFMAgTLJlLuDYOGLK2AwbrS3Sp0AEbkpdJBb44qVlGm5bApZouHeJ/+n+7r12+lqdsA
 EQEAAcLAdgQYAQgAIAIbDBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftOH6AAoJEGgNwR1T
 C3ojVSkIALpAPkIJPQoURPb1VWjh34l0HlglmYHvZszJWTXYwavHR8+k6Baa6H7ufXNQtThR
 yIxJrQLW6rV5lm7TjhffEhxVCn37+cg0zZ3j7zIsSS0rx/aMwi6VhFJA5hfn3T0TtrijKP4A
 SAQO9xD1Zk9/61JWk8OysuIh7MXkl0fxbRKWE93XeQBhIJHQfnc+YBLprdnxR446Sh8Wn/2D
 Ya8cavuWf2zrB6cZurs048xe0UbSW5AOSo4V9M0jzYI4nZqTmPxYyXbm30Kvmz0rYVRaitYJ
 4kyYYMhuULvrJDMjZRvaNe52tkKAvMevcGdt38H4KSVXAylqyQOW5zvPc4/sq9c=
In-Reply-To: <20250916114900.266846-1-tzimmermann@suse.de>
X-Spamd-Result: default: False [-4.51 / 50.00]; BAYES_HAM(-3.00)[100.00%];
 NEURAL_HAM_LONG(-1.00)[-1.000];
 R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 MX_GOOD(-0.01)[]; FUZZY_RATELIMITED(0.00)[rspamd.com];
 RCVD_VIA_SMTP_AUTH(0.00)[]; ARC_NA(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[]; RCPT_COUNT_ONE(0.00)[1];
 DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
 RCVD_TLS_ALL(0.00)[];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; MIME_TRACE(0.00)[0:+];
 DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
 PREVIOUSLY_DELIVERED(0.00)[grub-devel@gnu.org];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; TO_DN_ALL(0.00)[];
 DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Queue-Id: B749E1F749
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=tzimmermann@suse.de; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_NONE=0.001,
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

RllJLCB3ZSd2ZSBiZWVuIHNoaXBwaW5nIGEgdmFyaWFudCBvZiB0aGlzIHBhdGNoIGluIG9wZW5T
VVNFIFR1bWJsZXdlZWQgCmZvciBhIGZldyBtb250aHMgYWxyZWFkeS4gU2VlIFsxXS4KClsxXSAK
aHR0cHM6Ly9idWlsZC5vcGVuc3VzZS5vcmcvcHJvamVjdHMvQmFzZTpTeXN0ZW0vcGFja2FnZXMv
Z3J1YjIvZmlsZXMvZ3J1YjItcHJvdmlkZS1lZGlkLnBhdGNoP2V4cGFuZD0xCgpBbSAxNi4wOS4y
NSB1bSAxMzo0OCBzY2hyaWViIFRob21hcyBaaW1tZXJtYW5uOgo+IFRoZSBMaW51eCBrZXJuZWwn
cyBzdHJ1Y3QgYm9vdHBhcmFtcyBwcm92aWRlcyBhIGZpZWxkIGF0IG9mZnNldCAweDE0MAo+IGZv
ciBzdG9yaW5nIGFuIEVESUQgaGVhZGVyLiBDb3B5IHRoZSB2aWRlbyBhZGFwdGVyJ3MgZGF0YSB0
byB0aGUgZmllbGQuCj4KPiBUaGUgZWRpZF9pbmZvIGZpZWxkIHdhcyBhZGRlZCBpbiAyMDAzIChz
ZWUgIltGQkRFVl0gRURJRCBzdXBwb3J0IGZyb20KPiBPcGVuRmlybXdhcmUgb24gUFBDIHBsYXRv
Zm9ybXMgYW5kIGZyb20gdGhlIEJJT1Mgb24gaW50ZWwgcGxhdGZvcm1zLiIpLAo+IGJ1dCBvbmx5
IGdvdCB1c2VhYmxlIGluIDIwMDQgKHNlZSAiW1BBVENIXSBGaXggRURJRF9JTkZPIGluIHplcm8t
cGFnZSIpLgo+IFRoZSBib290IHByb3RvY29sIHdhcyBhdCB2ZXJzaW9uIDIuMDMgYXQgdGhhdCB0
aW1lLgo+Cj4gVGhlIGZpZWxkIHdhcyBuZXZlciB1c2VkIG11Y2gsIGJ1dCB3aXRoIHRoZSByZWNl
bnQgYWRkaXRpb24gb2YgdGhlIGVmaWRybQo+IGFuZCB2ZXNhZHJtIGRyaXZlcnMgdG8gdGhlIGtl
cm5lbCwgaXQgYmVjb21lcyBtdWNoIG1vcmUgdXNlZnVsLiBBcyB3aXRoCj4gdGhlIGluaXRpYWwg
c2NyZWVuIHNldHVwLCB0aGVzZSBkcml2ZXJzIGNhbiBtYWtlIHVzZSBvZiB0aGUgcHJvdmlkZWQK
PiBFRElEIGluZm9ybWF0aW9uIGZvciBiYXNpYyBkaXNwbGF5IG91dHB1dC4KPgo+IFNpZ25lZC1v
ZmYtYnk6IFRob21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPgo+IC0tLQo+ICAg
Z3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMgfCAxNiArKysrKysrKysrKysrKysrCj4gICBn
cnViLWNvcmUvdmlkZW8vdmlkZW8uYyAgICAgICB8IDIxICsrKysrKysrKysrKysrKysrKysrKwo+
ICAgaW5jbHVkZS9ncnViL3ZpZGVvLmggICAgICAgICAgfCAgMiArKwo+ICAgMyBmaWxlcyBjaGFu
Z2VkLCAzOSBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9p
Mzg2L2xpbnV4LmMgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYvbGludXguYwo+IGluZGV4IDEyNzMx
ZmViMi4uYWZjODY5OWJmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9sb2FkZXIvaTM4Ni9saW51
eC5jCj4gKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L2xpbnV4LmMKPiBAQCAtMjM0LDYgKzIz
NCw3IEBAIGdydWJfZTgyMF9hZGRfcmVnaW9uIChzdHJ1Y3QgZ3J1Yl9ib290X2U4MjBfZW50cnkg
KmU4MjBfZW50cnksIGludCAqZTgyMF9udW0sCj4gICBzdGF0aWMgZ3J1Yl9lcnJfdAo+ICAgZ3J1
Yl9saW51eF9zZXR1cF92aWRlbyAoc3RydWN0IGxpbnV4X2tlcm5lbF9wYXJhbXMgKnBhcmFtcykK
PiAgIHsKPiArICBzdHJ1Y3QgZ3J1Yl92aWRlb19lZGlkX2luZm8gZWRpZF9pbmZvOwo+ICAgICBz
dHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gbW9kZV9pbmZvOwo+ICAgICB2b2lkICpmcmFtZWJ1
ZmZlcjsKPiAgICAgZ3J1Yl9lcnJfdCBlcnI7Cj4gQEAgLTI0NSw2ICsyNDYsMTkgQEAgZ3J1Yl9s
aW51eF9zZXR1cF92aWRlbyAoc3RydWN0IGxpbnV4X2tlcm5lbF9wYXJhbXMgKnBhcmFtcykKPiAg
ICAgaWYgKGRyaXZlcl9pZCA9PSBHUlVCX1ZJREVPX0RSSVZFUl9OT05FKQo+ICAgICAgIHJldHVy
biAxOwo+ICAgCj4gKyAgZXJyID0gZ3J1Yl92aWRlb19nZXRfZWRpZCAoJmVkaWRfaW5mbyk7Cj4g
KyAgaWYgKGVycikKPiArICAgIGdydWJfbWVtc2V0ICgmZWRpZF9pbmZvLCAwLCBzaXplb2YgKGVk
aWRfaW5mbykpOwo+ICsKPiArICAvKgo+ICsgICAqIFdlIGNhbm5vdCB0cmFuc2ZlciBhbnkgZXh0
ZW5zaW9ucy4gVGhlcmVmb3JlIGNsZWFyCj4gKyAgICogdGhlIGV4dGVuc2lvbiBmbGFnIGZyb20g
dGhlIGNoZWNrc3VtIGFuZCBzZXQgdGhlCj4gKyAgICogZmllbGQgdG8gemVyby4gQWRkaW5nIHRo
ZSBleHRlbnNpb24gZmxhZyB0byB0aGUKPiArICAgKiBjaGVja3N1bSBkb2VzIHRoZSB0cmljay4K
PiArICAgKi8KPiArICBlZGlkX2luZm8uY2hlY2tzdW0gKz0gZWRpZF9pbmZvLmV4dGVuc2lvbl9m
bGFnOwo+ICsgIGVkaWRfaW5mby5leHRlbnNpb25fZmxhZyA9IDA7Cj4gKwo+ICAgICBlcnIgPSBn
cnViX3ZpZGVvX2dldF9pbmZvX2FuZF9maW5pICgmbW9kZV9pbmZvLCAmZnJhbWVidWZmZXIpOwo+
ICAgCj4gICAgIGlmIChlcnIpCj4gQEAgLTMzOCw2ICszNTIsOCBAQCBncnViX2xpbnV4X3NldHVw
X3ZpZGVvIChzdHJ1Y3QgbGludXhfa2VybmVsX3BhcmFtcyAqcGFyYW1zKQo+ICAgICAgIH0KPiAg
ICNlbmRpZgo+ICAgCj4gKyAgZ3J1Yl9tZW1jcHkgKHBhcmFtcy0+ZWRpZF9pbmZvLCAmZWRpZF9p
bmZvLCBzaXplb2YgKHBhcmFtcy0+ZWRpZF9pbmZvKSk7Cj4gKwo+ICAgICByZXR1cm4gR1JVQl9F
UlJfTk9ORTsKPiAgIH0KPiAgIAo+IGRpZmYgLS1naXQgYS9ncnViLWNvcmUvdmlkZW8vdmlkZW8u
YyBiL2dydWItY29yZS92aWRlby92aWRlby5jCj4gaW5kZXggODkzN2RhNzQ1Li5iOTJiNzAzNmQg
MTAwNjQ0Cj4gLS0tIGEvZ3J1Yi1jb3JlL3ZpZGVvL3ZpZGVvLmMKPiArKysgYi9ncnViLWNvcmUv
dmlkZW8vdmlkZW8uYwo+IEBAIC04OSw2ICs4OSwyNyBAQCBncnViX3ZpZGVvX2dldF9pbmZvX2Fu
ZF9maW5pIChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1vZGVfaW5mbywKPiAgICAgcmV0
dXJuIEdSVUJfRVJSX05PTkU7Cj4gICB9Cj4gICAKPiArLyogR2V0IGluZm9ybWF0aW9uIGFib3V0
IGNvbm5lY3RlZCBkaXNwbGF5LiAgKi8KPiArZ3J1Yl9lcnJfdAo+ICtncnViX3ZpZGVvX2dldF9l
ZGlkIChzdHJ1Y3QgZ3J1Yl92aWRlb19lZGlkX2luZm8gKmVkaWRfaW5mbykKPiArewo+ICsgIGdy
dWJfZXJyX3QgZXJyOwo+ICsKPiArICBpZiAoISBncnViX3ZpZGVvX2FkYXB0ZXJfYWN0aXZlKQo+
ICsgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9ERVZJQ0UsICJubyB2aWRlbyBt
b2RlIGFjdGl2YXRlZCIpOwo+ICsKPiArICBpZiAoZ3J1Yl92aWRlb19hZGFwdGVyX2FjdGl2ZS0+
Z2V0X2VkaWQpCj4gKyAgICB7Cj4gKyAgICAgIGVyciA9IGdydWJfdmlkZW9fYWRhcHRlcl9hY3Rp
dmUtPmdldF9lZGlkIChlZGlkX2luZm8pOwo+ICsgICAgICBpZiAoZXJyKQo+ICsJcmV0dXJuIGVy
cjsKPiArICAgIH0KPiArICBlbHNlCj4gKyAgICBncnViX21lbXNldCAoZWRpZF9pbmZvLCAwLCBz
aXplb2YgKCplZGlkX2luZm8pKTsKPiArCj4gKyAgcmV0dXJuIEdSVUJfRVJSX05PTkU7Cj4gK30K
PiArCj4gICAvKiBEZXRlcm1pbmUgb3B0aW1pemVkIGJsaXR0aW5nIGZvcm1hdGlvbiBmb3Igc3Bl
Y2lmaWVkIHZpZGVvIG1vZGUgaW5mby4gICovCj4gICBlbnVtIGdydWJfdmlkZW9fYmxpdF9mb3Jt
YXQKPiAgIGdydWJfdmlkZW9fZ2V0X2JsaXRfZm9ybWF0IChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2Rl
X2luZm8gKm1vZGVfaW5mbykKPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL3ZpZGVvLmggYi9p
bmNsdWRlL2dydWIvdmlkZW8uaAo+IGluZGV4IDlkYWMwZjM3OS4uNzYxZWU5OTRhIDEwMDY0NAo+
IC0tLSBhL2luY2x1ZGUvZ3J1Yi92aWRlby5oCj4gKysrIGIvaW5jbHVkZS9ncnViL3ZpZGVvLmgK
PiBAQCAtNDQ1LDYgKzQ0NSw4IEBAIGdydWJfZXJyX3QgRVhQT1JUX0ZVTkMgKGdydWJfdmlkZW9f
Z2V0X2luZm8pIChzdHJ1Y3QgZ3J1Yl92aWRlb19tb2RlX2luZm8gKm1vZGVfCj4gICBncnViX2Vy
cl90IEVYUE9SVF9GVU5DIChncnViX3ZpZGVvX2dldF9pbmZvX2FuZF9maW5pKSAoc3RydWN0IGdy
dWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8sCj4gICAJCQkJCSB2b2lkICoqZnJhbWVidWZm
ZXIpOwo+ICAgCj4gK2dydWJfZXJyX3QgRVhQT1JUX0ZVTkMgKGdydWJfdmlkZW9fZ2V0X2VkaWQp
IChzdHJ1Y3QgZ3J1Yl92aWRlb19lZGlkX2luZm8gKmVkaWRfaW5mbyk7Cj4gKwo+ICAgZW51bSBn
cnViX3ZpZGVvX2JsaXRfZm9ybWF0IEVYUE9SVF9GVU5DKGdydWJfdmlkZW9fZ2V0X2JsaXRfZm9y
bWF0KSAoc3RydWN0IGdydWJfdmlkZW9fbW9kZV9pbmZvICptb2RlX2luZm8pOwo+ICAgCj4gICBn
cnViX2Vycl90IGdydWJfdmlkZW9fc2V0X3BhbGV0dGUgKHVuc2lnbmVkIGludCBzdGFydCwgdW5z
aWduZWQgaW50IGNvdW50LAoKLS0gCi0tClRob21hcyBaaW1tZXJtYW5uCkdyYXBoaWNzIERyaXZl
ciBEZXZlbG9wZXIKU1VTRSBTb2Z0d2FyZSBTb2x1dGlvbnMgR2VybWFueSBHbWJICkZyYW5rZW5z
dHJhc3NlIDE0NiwgOTA0NjEgTnVlcm5iZXJnLCBHZXJtYW55CkdGOiBJdm8gVG90ZXYsIEFuZHJl
dyBNeWVycywgQW5kcmV3IE1jRG9uYWxkLCBCb3VkaWVuIE1vZXJtYW4KSFJCIDM2ODA5IChBRyBO
dWVybmJlcmcpCgoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xp
c3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
