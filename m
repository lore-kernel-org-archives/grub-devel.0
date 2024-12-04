Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 96594E7716D
	for <grub-devel@archiver.kernel.org>; Wed,  4 Dec 2024 20:14:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tIvlH-0005pi-5l; Wed, 04 Dec 2024 15:14:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ailiop@suse.com>) id 1tIvlF-0005pF-KK
 for grub-devel@gnu.org; Wed, 04 Dec 2024 15:14:13 -0500
Received: from smtp-out2.suse.de ([2a07:de40:b251:101:10:150:64:2])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ailiop@suse.com>) id 1tIvlE-0004PE-4s
 for grub-devel@gnu.org; Wed, 04 Dec 2024 15:14:13 -0500
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out2.suse.de (Postfix) with ESMTPS id EDEF41F38F;
 Wed,  4 Dec 2024 20:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1733343246; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=No4UGkvEfLibjmin0Fdcf+hUstYM4LA+PjPkYUmF8MM=;
 b=iAa/uItTHNIxCv+UjDQkcp7qQO85j8eO3474lPZUUts5Ju6XbOJ5vsZzqo1InK4FF7buEJ
 EqYIvM4WbSB9vvwofm6xxEFPbBEQy8J1fHiAO+N4FIs3L4eapo0LAduUHBKVybE3VVsdkn
 x2yc3dePmL6RfnslndpJTOm51S2idcc=
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
 t=1733343245; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=No4UGkvEfLibjmin0Fdcf+hUstYM4LA+PjPkYUmF8MM=;
 b=HhqAM09uVNp3iF1Am8GY+kllbTKdOpc2tdANsbmhW20Znd6HERFYmGx8Cj0FFlJyxKvIlU
 RFgLPSdaqKX3zWMzvqI4Ef0j2ww3ZTYcALy/tGZIi42NTLlI9q8r11Z1o0qCIi9ob6hVjP
 VCpiC1/Onbrc0zkjYs9ubna3FlUdTSA=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 78B2013A41;
 Wed,  4 Dec 2024 20:14:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 96i6GQ24UGeHQAAAD6G6ig
 (envelope-from <ailiop@suse.com>); Wed, 04 Dec 2024 20:14:05 +0000
Date: Wed, 4 Dec 2024 21:13:56 +0100
To: Eric Sandeen <sandeen@redhat.com>
Subject: Re: [PATCH GRUB] fs/xfs: fix large extent counters incompat feature
 support
Message-ID: <Z1C4BB31S9HdYlDM@technoir>
References: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <985816b8-35e6-4083-994f-ec9138bd35d2@redhat.com>
X-Spamd-Result: default: False [-3.80 / 50.00]; BAYES_HAM(-3.00)[99.99%];
 NEURAL_HAM_LONG(-1.00)[-1.000]; MID_RHS_NOT_FQDN(0.50)[];
 NEURAL_HAM_SHORT(-0.20)[-0.999]; MIME_GOOD(-0.10)[text/plain];
 DKIM_SIGNED(0.00)[suse.com:s=susede1]; MIME_TRACE(0.00)[0:+];
 ARC_NA(0.00)[]; FUZZY_BLOCKED(0.00)[rspamd.com];
 TO_DN_SOME(0.00)[]; TO_DN_EQ_ADDR_SOME(0.00)[];
 FROM_HAS_DN(0.00)[]; RCPT_COUNT_FIVE(0.00)[6];
 RCVD_COUNT_TWO(0.00)[2]; FROM_EQ_ENVFROM(0.00)[];
 TO_MATCH_ENVRCPT_ALL(0.00)[]; RCVD_VIA_SMTP_AUTH(0.00)[];
 RCVD_TLS_ALL(0.00)[]; MISSING_XM_UA(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:email]
Received-SPF: pass client-ip=2a07:de40:b251:101:10:150:64:2;
 envelope-from=ailiop@suse.com; helo=smtp-out2.suse.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Anthony Iliopoulos via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Anthony Iliopoulos <ailiop@suse.com>, grub-devel@gnu.org,
 "linux-xfs@vger.kernel.org" <linux-xfs@vger.kernel.org>,
 Marta Lewandowska <mlewando@redhat.com>,
 Andrey Albershteyn <aalbersh@redhat.com>, Jon DeVree <nuxi@vault24.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCBEZWMgMDQsIDIwMjQgYXQgMDc6NTA6MjhBTSAtMDYwMCwgRXJpYyBTYW5kZWVuIHdy
b3RlOgo+IFdoZW4gbGFyZ2UgZXh0ZW50IGNvdW50ZXIgLyBOUkVYVDY0IHN1cHBvcnQgd2FzIGFk
ZGVkIHRvIGdydWIsIGl0IG1pc3NlZAo+IGEgY291cGxlIG9mIGRpcmVjdCByZWFkcyBvZiBuZXh0
ZW50cyB3aGljaCBuZWVkIHRvIGJlIGNoYW5nZWQgdG8gdGhlIG5ldwo+IE5SRVhUNjQtYXdhcmUg
aGVscGVyIGFzIHdlbGwuIFdpdGhvdXQgdGhpcywgd2UnbGwgaGF2ZSBtaXMtcmVhZHMgb2Ygc29t
ZQo+IGRpcmVjdG9yaWVzIHdpdGggdGhpcyBmZWF0dXJlIGVuYWJsZWQuCj4gCj4gKFRoZSBsYXJn
ZSBleHRlbnQgY291bnRlciBmaXggbGlrZWx5IHJhY2VkIG9uIG1lcmdlIHdpdGgKPiAwNzMxOGVl
N2UgKCJmcy94ZnM6IEZpeCBYRlMgZGlyZWN0b3J5IGV4dGVudCBwYXJzaW5nIikgd2hpY2ggYWRk
ZWQgdGhlIG5ldwo+IGRpcmVjdCBuZXh0ZW50cyByZWFkcyBqdXN0IHByaW9yLCBjYXVzaW5nIHRo
aXMgaXNzdWUuKQoKSW5kZWVkIDA3MzE4ZWU3ZTExYSBoYXMgYSBjb21taXQtZGF0ZSBhZnRlciB0
aGUgYXV0aG9yLWRhdGUgb2YgYWE3YzEzMjI2NzFlLApzbyBpdCB3YXNuJ3QgYXBwbGllZCB0byB0
aGUgdHJlZSB5ZXQgd2hlbiBJIHN1Ym1pdHRlZCB0aGUgcGF0Y2g6CgokIGdpdCBzaG93IC1zIC0t
cHJldHR5PSIlaCAlYUkgJWNJIiAwNzMxOGVlN2UgYWE3YzEzMjI2NzFlCjA3MzE4ZWU3ZTExYSAy
MDIzLTEwLTE3VDIzOjAzOjQ3LTA0OjAwIDIwMjMtMTAtMzBUMTg6MDE6MjIrMDE6MDAKYWE3YzEz
MjI2NzFlIDIwMjMtMTAtMjZUMTE6NTM6MzkrMDI6MDAgMjAyMy0xMS0yMlQxOToxMzo0NiswMTow
MAoKPiBGaXhlczogYWE3YzEzMjI2NzFlICgiZnMveGZzOiBBZGQgbGFyZ2UgZXh0ZW50IGNvdW50
ZXJzIGluY29tcGF0IGZlYXR1cmUgc3VwcG9ydCIpCj4gU2lnbmVkLW9mZi1ieTogRXJpYyBTYW5k
ZWVuIDxzYW5kZWVuQHJlZGhhdC5jb20+CgpUaGFua3MgZm9yIGNhdGNoaW5nIHRoaXMsCgpSZXZp
ZXdlZC1ieTogQW50aG9ueSBJbGlvcG91bG9zIDxhaWxpb3BAc3VzZS5jb20+CgpSZWdhcmRzLApB
bnRob255CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
