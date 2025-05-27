Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7EABEC54F30
	for <grub-devel@archiver.kernel.org>; Tue, 27 May 2025 19:38:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uK07z-0003Mg-3O; Tue, 27 May 2025 15:38:23 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uK07v-0003MI-6b
 for grub-devel@gnu.org; Tue, 27 May 2025 15:38:19 -0400
Received: from mail-ej1-x636.google.com ([2a00:1450:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1uK07t-0005ZE-Ft
 for grub-devel@gnu.org; Tue, 27 May 2025 15:38:18 -0400
Received: by mail-ej1-x636.google.com with SMTP id
 a640c23a62f3a-ad5394be625so693994366b.2
 for <grub-devel@gnu.org>; Tue, 27 May 2025 12:38:16 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1748374695; x=1748979495; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:from:to:cc:subject:date:message-id:reply-to;
 bh=fqzJfV5A9xZPYH1Zx7Xb036jYAULXNWUZXRN+zwf36k=;
 b=RGSNB/SENyBzDg9GuFrFYo4nT/qP+RFBahccPSNpnJKJqbia2XytK5bYEFcLqRQSKs
 1FSGpTtQH7ZqO55IP5WkePRrfUdj51vy/Ir7xPOG9U5ERS2pezaRJ7VXpalGOiR9JWNW
 +BtOJCCFP3bOgJak8U6xAGlTpWKxhqidc4/cSomQCjCdmWMV63SAHss8rC76l3qj4OvC
 NCm5qaslfkNkZ0AcDcxB46t6C97CX5gGZ6/OBtRT6+kvMAGDHMEq22SFeEL/MkvXeaXs
 1zbU/LKNe3051gWX5BhcmwHV97I8nXqjZTmHSvSZX3JSRrn3kC5lwaCgUVfSVefBoops
 9b5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1748374695; x=1748979495;
 h=content-transfer-encoding:mime-version:message-id:date:subject:to
 :from:x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=fqzJfV5A9xZPYH1Zx7Xb036jYAULXNWUZXRN+zwf36k=;
 b=nmqSlsECe5XV18eEM2/Bk7X0ARaP5OG/qYmyZ404JJwxrznMuIYp9qpY557FJ8cwNO
 6ZSRP2hqv1cb8GjyQZL4glGNQdcxs0J7nR1m7SwugHCZS+tl0pMU3t7HLQ1kgT7Z2T2j
 Axdh01LmlwP+ngProt6yM+iUDDnHqZqb3vqAti50fChz1KyYDz8wMPXCeS9HDi1shbdB
 1+HIWzHZ/vrbNDNHJwZRakbl7G2NSrNgKFGP04sL61xQCsymaQdWGXNn8RZb6RatrCUd
 TF4jLrz7v7NapiYBrblBy1cmJ8SVJ9A3n311zBhL9G3n/1PhJL9cSEI+iYYeGUdDpSvC
 /iZw==
X-Gm-Message-State: AOJu0Yy3w/TDgHL5Na7zug9GlTS+5qmrA9oZVxWnmUNdAprIrc3g4de3
 iW0x2Jj7w1a47m1fpui84jtH3gV0J/Amk6dvTfF0WCW76CY0Sl27YzQHvrAuM1LZBuE=
X-Gm-Gg: ASbGncvWL67zuhee7MvSwFbg6u9GQBHshPMLSqZaVykoDbJ43gvF5yeHhSKn6p7swfc
 d2p9A9PZT4Wu9lR0eB5qBhn2f9f3QCYhARJgekHNxRQ4GRT9UqEgJWYVtrxX84oqev1GnAmeJpa
 3Rj9/tNgBw90l5FQ9TBCE1yc3pgQ+TXJ7PhG2MafVk2V4IvwfqpA3nO/esBa1YpJUtgzWQjwZsU
 oqGFa1ZadHpDbORpFN1xnkYiFNQDY9bCM51KCRwGCWEeLJfP5owb+ZWgCpKYRDRoIcb6mSbNPJ8
 3dvIpxL065N1AQwN8CArXKcBUtl4zqk5rSvvJ4LFQZtZAl9SFn4ThQMC4gfWkDvZsA==
X-Google-Smtp-Source: AGHT+IFlyCVrQFv0DKl1ojoh2t9aydSVoG9OqqrqjmNlX+eI+l2hKNw+jCh08bg4sORSylTwdx+RqQ==
X-Received: by 2002:a17:907:6e93:b0:ad8:9c97:c2dd with SMTP id
 a640c23a62f3a-ad89c97c5b7mr74532166b.17.1748374695135; 
 Tue, 27 May 2025 12:38:15 -0700 (PDT)
Received: from localhost.localdomain ([41.79.198.22])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-ad89f087a5esm1061666b.40.2025.05.27.12.38.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 27 May 2025 12:38:14 -0700 (PDT)
From: Khalid Ali <khaliidcaliy@gmail.com>
X-Google-Original-From: Khalid Ali <khaliidcaliy@gmail.com
To: grub-devel@gnu.org,
	khaliidcaliy@gmail.com
Subject: [RFC Discussion] Proposing an Unstable Repository for GRUB Development
Date: Tue, 27 May 2025 19:35:44 +0000
Message-ID: <20250527193617.71892-1-khaliidcaliy@gmail.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::636;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGV5IEdSVUIgY29tbXVuaXR5LAoKVGhpcyBSRkMgZGlzY3Vzc2lvbiBpcyBhYm91dCBwcm9wb3Np
bmcgYSBsZXNzIHN0YWJsZSByZXBvc2l0b3J5IGFsb25nc2lkZSB0aGUgY3VycmVudCBvZmZpY2lh
bCBvbmUuCgpUaGUgaXNzdWUgSSdkIGxpa2UgdG8gcmFpc2UgaXMgdGhlIHNsb3cgcGFjZSBvZiBk
ZXZlbG9wbWVudC4gV2hpbGUgdGhpcyBzbG93IGRldmVsb3BtZW50IGhlbHBzIGVuc3VyZSAKc3Rh
YmlsaXR5LCBpdCBjYW4gYWxzbyBiZWNvbWUgYSBiYXJyaWVyIHRvIGludHJvZHVjaW5nIG5ldyBm
ZWF0dXJlcywgbGltaXQgb3Bwb3J0dW5pdGllcyBmb3IgaW1wcm92ZW1lbnQsIAphbmQgcmVkdWNl
IGxvbmcgdGVybSBwcm9qZWN0IGNvbnRpbnVpdHkuCgpPbmUgcG90ZW50aWFsIHNvbHV0aW9uIEkn
ZCBsaWtlIHRvIHByb3Bvc2UgaXMgdG8gZm9yayB0aGUgY3VycmVudCBtYWlubGluZSBzdGFibGUg
cmVwb3NpdG9yeSBhbmQgY3JlYXRlIGEgCiJkZXZlbG9wbWVudCIgb3IgInVuc3RhYmxlIiByZXBv
c2l0b3J5LiBUaGlzIHJlcG9zaXRvcnkgY291bGQgYWxsb3cgcGF0Y2hlcyBmcm9tIGNvbnRyaWJ1
dG9ycyB0byBiZSBtZXJnZWQgbW9yZSBxdWlja2x5IGFmdGVyIApjYXJlZnVsIHJldmlldyBieSBw
cm9qZWN0IHJldmlld2Vycywgb2YgY291cnNlLgoKVGhpcyB3b3VsZDoKICogRW5jb3VyYWdlIGJy
b2FkZXIgY29tbXVuaXR5IGNvbGxhYm9yYXRpb24KICogQWxsb3cgY29udHJpYnV0b3JzIHRvIGdh
aW4gbW9yZSBkZXZlbG9wbWVudCBleHBlcmllbmNlCiAqIEhlbHAgdXMgZGV0ZWN0IGFuZCBmaXgg
YnVncyBlYXJsaWVyLCBldmVuIGJlZm9yZSB0aGUgUkMgKFJlbGVhc2UgQ2FuZGlkYXRlKSBwaGFz
ZQoKVGhlIGlkZWEgaXMgbm90IHRvIGNvbXByb21pc2Ugb24gc3RhYmlsaXR5LCBidXQgdG8gc2Vw
YXJhdGUgc3RhYmxlIGZvY3VzZWQgZW52aXJvbm1lbnRzIChsaWtlIGVudGVycHJpc2UgZGlzdHJp
YnV0aW9ucykgCmZyb20gYmxlZWRpbmctZWRnZSBkZXZlbG9wbWVudC4gRGlzdHJpYnV0aW9ucyBm
b2N1c2VkIG9uIHN0YWJpbGl0eSBjb3VsZCBjb250aW51ZSB1c2luZyB0aGUgc3RhYmxlIGJyYW5j
aCwgd2hpbGUgYmxlZWRpbmctZWRnZSAKZGlzdHJvcyBjb3VsZCB0ZXN0IHRoZSBkZXZlbG9wbWVu
dCBicmFuY2ggYW5kIGNvbnRyaWJ1dGUgZmVlZGJhY2sgZWFybGllci4KCldlIGNvdWxkIGZvcndh
cmQgbmV3IGZlYXR1cmVzIGFuZCBleHBlcmltZW50cyB0byB0aGUgZGV2ZWxvcG1lbnQgcmVwb3Np
dG9yeSwgd2hpbGUgcm91dGluZyBjcml0aWNhbCBmaXhlcyBhbmQgc2VjdXJpdHkgdXBkYXRlcyBk
aXJlY3RseSAKdG8gdGhlIHN0YWJsZSByZXBvc2l0b3J5LiBJbiBvdGhlciB3b3Jkcywgd2UgbmVl
ZCB0byBzcGxpdCBHUlVCIGludG8gTFRTIGFuZCBtYWlubGluZSBvciBzdGFibGUgYW5kIHVuc3Rh
YmxlIGp1c3QgbGlrZSBvdGhlciBtb2Rlcm4gCnNvZnR3YXJlIHByb2plY3RzIGRvLiBXaGljaCB3
YXkgd2UgZG8gaXQgZG9lc24ndCBtYXR0ZXI7IHdoYXQgbWF0dGVycyBpcyB0aGF0IHdlIG9wZW4g
dGhlIGRvb3IgZm9yIGZhc3RlciwgbW9yZSBmbGV4aWJsZSBkZXZlbG9wbWVudC4gCklmIG15IGlk
ZWEgaXNuJ3QgdGhlIGJlc3QgZml0LCBJIGVuY291cmFnZSBvdGhlcnMgdG8gc2hhcmUgdGhlaXJz
LiBJIHdvdWxkIGFsc28gbGlrZSB0byBzdWdnZXN0IHRoYXQgd2UgYWRvcHQgYSBmaXhlZCByZWxl
YXNlIHNjaGVkdWxlLgoKSSdtIGtpbmRseSByZWFjaGluZyBvdXQgdG8gcHJvamVjdCBtYWludGFp
bmVycywgY29udHJpYnV0b3JzLCBhbmQgb3RoZXJzIGludm9sdmVkIGluIEdSVUIgdG8gaGVhciB5
b3VyIHRob3VnaHRzIG9uIHRoaXMgaWRlYS4gCk15IG9ic2VydmF0aW9ucyBjb21lIGZyb20gc3Bl
bmRpbmcgdGltZSB3aXRoIHRoZSBwcm9qZWN0IGFuZCByZWZsZWN0aW5nIG9uIGhvdyB0byBrZWVw
IGl0IG1vdmluZyBmb3J3YXJkLgoKUmlnaHQgbm93LCB3ZSBkbyBhbiBleGNlbGxlbnQgam9iIGZv
Y3VzaW5nIG9uIHN0YWJpbGl0eSwgYnVnIGZpeGVzLCBhbmQgc2VjdXJpdHkgd2hpY2ggYXJlIGFs
bCBjcml0aWNhbC4gQnV0IHdlIGFsc28gbmVlZCB0byB0aGluayAKYWJvdXQgaG93IHRvIGdyb3cs
IGhvdyB0byBpbm5vdmF0ZSwgYW5kIGhvdyB0byBlbnN1cmUgR1JVQiBzdGF5cyBzdHJvbmcgaW50
byB0aGUgZnV0dXJlLgoKTG9va2luZyBmb3J3YXJkIHRvIHlvdXIgdGhvdWdodHMsCktoYWFsaWQK
CgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRl
dmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3Jn
L21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
