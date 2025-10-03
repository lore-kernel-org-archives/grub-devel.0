Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B89ACCA472
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 03:23:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4WNm-0003AU-2B; Thu, 02 Oct 2025 23:22:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNj-00039a-L7
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:55 -0400
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1v4WNQ-0008S4-Pv
 for grub-devel@gnu.org; Thu, 02 Oct 2025 23:22:51 -0400
Received: by mail-wr1-x432.google.com with SMTP id
 ffacd0b85a97d-3ece0e4c5faso1268502f8f.1
 for <grub-devel@gnu.org>; Thu, 02 Oct 2025 20:22:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759461753; x=1760066553; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=V5VAgtryb6NVs2bxaGMFNtGw9e77h/I9xmdEG9+GPak=;
 b=GKTwlRi9ogo6CgO2apNjIkyomB+dukKI8Jcu1c4b3TL8seJ7aajyidkH06JvHotMHG
 XpKTJYqYLdMwXFtGWyfNQizpM5JEsq8BdXbPJoQ6j9yKf4ragwGo3ptGq/QHSc4KXyVA
 /I6FS1LfTgYEaMjIYcph5q9yFxoMgFN8jwHcp5wt5P6J5veElBAtDdlUkhxHISM+QZ9d
 0mG1ZvX2/3711rAWZZ9t6FO9DIFVDozfELhFAKc7Sv4N3Js/Ew857LnFWm0HMHOETbzJ
 DwumWk3vVTSiVLZJDMCabmj9SK7/yg/OHyVnuF7PbB55kR6GZ/QPNYcdubO6/KBxcozZ
 BPeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759461753; x=1760066553;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=V5VAgtryb6NVs2bxaGMFNtGw9e77h/I9xmdEG9+GPak=;
 b=NY7FBzoy5t1SRscDm8ybso3BMkkvNSDY+ld8wbCYCjSwib1FLIoHYnDUJXzIn+Y3yd
 qEGY61EggXEQF+9+kNQp8Cxz9ksd90UsCtLL0aJcS1KQHCTqUyK1i5ZGYZWXsKfzj2Fk
 Gjos8iDw3g8sISwqgvib3WjWKYivcfwTZxwwr6w5CByG4snadG2HTYZNRSFITUricK0d
 3pTYGz+AnIhNfu8RlM6hQfHps5RR3PAZMHiUxjthcgLqOUHClph1NN33QnrBHwdm/fDj
 5aulWJmVKw6v08azi0YZK3A6yEAfiX0jLZT0j8Lm7m5fWIORLAMMLSSf5ngkEvzGPiB7
 eMXA==
X-Gm-Message-State: AOJu0YzT6SJaWl/oo7D89NzXMrzWxp1F1ZJ4UVAxkXDofPNGwWoMZNjT
 qVFDRtb0DX/wwX6m7rA91KXVOJHdAgkDIgJmf2scFAPypk3HvvsGiz8W0w1mxvmJ03uqc1hJYMK
 bm+Lo
X-Gm-Gg: ASbGncssYZ4hhreaN31t3omKF4p8nt5pW79YYokouPnEpt5J85KpRFknZyo4EEa2Wfi
 pDVZfErzaZ5IkJFggxdUs6cK4qb0SCFnlyMvc+2Tgo2FE2YA3SiLtg2CeUeAD5YI64+IpKSx1rH
 Q0JSS8g4hmuDJHxDNYXl4quWVRBCNbZ/2KcYnLCt3paXHOZ+B4mRo4JIuM8LlXkob3oglcpCEnA
 7C4nuJQfWUqwtWqYr2elWcRHh0X8iz/JoSpVJ6fJmN6kjcX3JmY+X2rWBc9glMq5ew44hkpgM7G
 zgqY9/bMbStrOneZwhAkoRv7UEd2pUVVvhseRyErIS1o3/cIzHOM3yNHskE71EsxCIsQEShvCjq
 b0OwqSbTMC/Hux8fy2xdbXH7cHaCOpP4/WOUtiBtGu7JLmXmmDlK9b+ubBCYPrSe2KFfN4GwCXS
 3Q
X-Google-Smtp-Source: AGHT+IH4p94xArMzA0SavmUMVAebLtxhrUkcfes3nZc94oZQ37gewz8rrbYiUgQyCoFLOwhZwGo4kg==
X-Received: by 2002:a05:6000:3113:b0:3ee:15bb:72c1 with SMTP id
 ffacd0b85a97d-425671c118amr735640f8f.52.1759461752902; 
 Thu, 02 Oct 2025 20:22:32 -0700 (PDT)
Received: from localhost (111-240-142-105.dynamic-ip.hinet.net.
 [111.240.142.105]) by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-339a6e9d304sm6551572a91.1.2025.10.02.20.22.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 02 Oct 2025 20:22:32 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 7/7] tests/tpm2_key_protector_test: Add a test for PCR
 Capping
Date: Fri,  3 Oct 2025 11:22:08 +0800
Message-ID: <20251003032208.16672-8-glin@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251003032208.16672-1-glin@suse.com>
References: <20251003032208.16672-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::432;
 envelope-from=glin@suse.com; helo=mail-wr1-x432.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>,
 Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSB0ZXN0IGlzIGludHJvZHVjZWQgdG8gY2FwIFBDUiAxIGFuZCB0cmFjayB0aGUgUENSIDEgdmFs
dWUgYmVmb3JlIGFuZAphZnRlciBrZXkgdW5zZWFsaW5nLgoKU2lnbmVkLW9mZi1ieTogR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+ClJldmlld2VkLWJ5OiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxp
bnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxp
bnV4LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFj
bGUuY29tPgotLS0KIHRlc3RzL3RwbTJfa2V5X3Byb3RlY3Rvcl90ZXN0LmluIHwgNjUgKysrKysr
KysrKysrKysrKysrKysrKysrKysrKysrKysKIDEgZmlsZSBjaGFuZ2VkLCA2NSBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4gYi90ZXN0
cy90cG0yX2tleV9wcm90ZWN0b3JfdGVzdC5pbgppbmRleCAxZDgwZDVkMjYuLjVkZDg2ZDZlZSAx
MDA2NDQKLS0tIGEvdGVzdHMvdHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KKysrIGIvdGVzdHMv
dHBtMl9rZXlfcHJvdGVjdG9yX3Rlc3QuaW4KQEAgLTMwNCw2ICszMDQsNTggQEAgRU9GCiAgICAg
ZmkKIH0KIAordHBtMl9zZWFsX3Vuc2VhbF9jYXAoKSB7CisgICAgcGNyX2Jhbms9InNoYTI1NiIK
KworICAgIG9yaWdpbmFsX3BjcjE9IiQodHBtMl9wY3JyZWFkICR7cGNyX2Jhbmt9OjEpIHwgdGFp
bCAtMSB8IGN1dCAtZCcgJyAtZjciCisKKyAgICBncnViX2NmZz0ke3RwbTJ0ZXN0ZGlyfS90ZXN0
Y2FzZS5jZmcKKworICAgICMgU2VhbCB0aGUgcGFzc3dvcmQgd2l0aCBncnViLXByb3RlY3QKKyAg
ICBncnViLXByb3RlY3QgXAorCS0tdHBtMi1kZXZpY2U9IiR7dHBtMmRldn0iIFwKKwktLWFjdGlv
bj1hZGQgXAorCS0tcHJvdGVjdG9yPXRwbTIgXAorCS0tdHBtMmtleSBcCisJLS10cG0yLWJhbms9
IiR7cGNyX2Jhbmt9IiBcCisJLS10cG0yLXBjcnM9MCwxIFwKKwktLXRwbTIta2V5ZmlsZT0iJHts
dWtza2V5ZmlsZX0iIFwKKwktLXRwbTItb3V0ZmlsZT0iJHtzZWFsZWRrZXl9IiB8fCByZXQ9JD8K
KyAgICBpZiBbICIke3JldH0iIC1uZSAwIF07IHRoZW4KKwllY2hvICJGYWlsZWQgdG8gc2VhbCB0
aGUgc2VjcmV0IGtleTogJHtyZXR9IiA+JjIKKwlyZXR1cm4gOTkKKyAgICBmaQorCisgICAgIyBX
cml0ZSB0aGUgVFBNIHVuc2VhbGluZyBzY3JpcHQgYW5kIGNhcCBQQ1IgMQorICAgIGNhdCA+ICIk
e2dydWJfY2ZnfSIgPDxFT0YKK2xvb3BiYWNrIGx1a3MgKGhvc3QpJHtsdWtzZmlsZX0KK3RwbTJf
a2V5X3Byb3RlY3Rvcl9pbml0IC1UIChob3N0KSR7c2VhbGVka2V5fSAtYyAxCitpZiBjcnlwdG9t
b3VudCAtYSAtLXByb3RlY3RvciB0cG0yOyB0aGVuCisgICAgY2F0IChjcnlwdG8wKSsxCitmaQor
RU9GCisKKyAgICAjIFRlc3QgVFBNIHVuc2VhbGluZyB3aXRoIHRoZSBzYW1lIFBDUgorICAgICR7
Z3J1YnNoZWxsfSAtLXRpbWVvdXQ9JHt0aW1lb3V0fSAtLWVtdS1vcHRzPSItdCAke3RwbTJkZXZ9
IiA8ICIke2dydWJfY2ZnfSIgPiAiJHt0ZXN0b3V0cHV0fSIgfHwgcmV0PSQ/CisKKyAgICBpZiBb
ICIke3JldH0iIC1lcSAwIF07IHRoZW4KKwlpZiAhIGdyZXAgLXEgIl4ke3Z0ZXh0fSQiICIke3Rl
c3RvdXRwdXR9IjsgdGhlbgorCSAgICBlY2hvICJlcnJvcjogdGVzdCBub3QgdmVyaWZpZWQgW2Bj
YXQgJHt0ZXN0b3V0cHV0fWBdIiA+JjIKKwkgICAgcmV0dXJuIDEKKwlmaQorICAgIGVsc2UKKwll
Y2hvICJncnViLWVtdSBleGl0ZWQgd2l0aCBlcnJvcjogJHtyZXR9IiA+JjIKKwlyZXR1cm4gOTkK
KyAgICBmaQorCisgICAgY2FwcGVkX3BjcjE9IiQodHBtMl9wY3JyZWFkICR7cGNyX2Jhbmt9OjEp
IHwgdGFpbCAtMSB8IGN1dCAtZCcgJyAtZjciCisKKyAgICBpZiBbICIke29yaWdpbmFsX3BjcjF9
IiA9ICIke2NhcHBlZF9wY3IxfSIgXTsgdGhlbgorCWVjaG8gImVycm9yOiBQQ1IgMSBub3QgY2Fw
cGVkIiA+JjIKKwlyZXR1cm4gMQorICAgIGZpCit9CisKICMgVGVzdGNhc2VzIGZvciBTUksgbW9k
ZQogZGVjbGFyZSAtYSBzcmt0ZXN0cz0oKQogc3JrdGVzdHMrPSgiZGVmYXVsdCB0cmFuc2llbnQg
bm9fZmFsbGJhY2tfc3JrIHNoYTI1NiIpCkBAIC0zNTcsNCArNDA5LDE3IEBAIGZvciBpIGluICIk
eyFudnRlc3RzW0BdfSI7IGRvCiAgICAgZmkKIGRvbmUKIAorIyBUZXN0Y2FzZSBmb3IgUENSIENh
cHBpbmcKK3RwbTJfc2VhbF91bnNlYWxfY2FwIHx8IHJldD0kPworaWYgWyAiJHtyZXR9IiAtZXEg
MCBdOyB0aGVuCisgICAgZWNobyAiVFBNMiBbUENSIENhcHBpbmddOiBQQVNTIgorZWxpZiBbICIk
e3JldH0iIC1lcSAxIF07IHRoZW4KKyAgICBlY2hvICJUUE0yIFtQQ1IgQ2FwcGluZ106IEZBSUwi
CisgICAgcmV0PTAKKyAgICBleGl0X3N0YXR1cz0xCitlbHNlCisgICAgZWNobyAiVW5leHBlY3Rl
ZCBmYWlsdXJlIFtQQ1IgQ2FwcGluZ10iID4mMgorICAgIGV4aXQgJHtyZXR9CitmaQorCiBleGl0
ICR7ZXhpdF9zdGF0dXN9Ci0tIAoyLjUxLjAKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
