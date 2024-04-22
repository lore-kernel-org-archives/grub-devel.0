Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 5DCA9C4345F
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 12:56:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rytDd-0005bs-Rh; Mon, 22 Apr 2024 08:56:26 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marmarek@invisiblethingslab.com>)
 id 1rytDW-0005bR-Sg
 for grub-devel@gnu.org; Mon, 22 Apr 2024 08:56:19 -0400
Received: from fhigh8-smtp.messagingengine.com ([103.168.172.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marmarek@invisiblethingslab.com>)
 id 1rytDS-00079n-0i
 for grub-devel@gnu.org; Mon, 22 Apr 2024 08:56:15 -0400
Received: from compute7.internal (compute7.nyi.internal [10.202.2.48])
 by mailfhigh.nyi.internal (Postfix) with ESMTP id 96A0B114011F;
 Mon, 22 Apr 2024 08:56:10 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute7.internal (MEProxy); Mon, 22 Apr 2024 08:56:10 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 invisiblethingslab.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:from:from:in-reply-to:message-id
 :mime-version:reply-to:subject:subject:to:to; s=fm2; t=
 1713790570; x=1713876970; bh=Y91r7Cz7t6seXRb3OvVbZdfh6dJQ3w0f9VA
 scBdGwm0=; b=jou6E+m8OY03dqRwY1MvwoOioTIU+EH/sMXcdQplIbEcxoeiwqc
 lyWicvKjEwGuPne2iFFNp8SOl5Z54+Cs+8zabFJQ7oFlczUXIdjm2AE2bwToLfCq
 AYw87Hir15LkFZndEr0S/spSQ3wDZv+z8mBTiTQFb14ywhauZRS69eqS/JL/ZQPO
 n9lGLCPAlItPEckuzvtNK760i1GYhy+HXLrOWAEXQ01M/AriTa54IqKeMEkwQHT2
 b+qybhc1l+SFcF3uaFlPhFK1BqWXGMHOpFB8ZQzkAEBt+LsYRs4OUpwplSiqD4u8
 PsoGshg5yXU49UjTxsfW5n/dh7Tzp2IO1hg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:message-id:mime-version:reply-to:subject:subject:to
 :to:x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm3; t=1713790570; x=1713876970; bh=Y91r7Cz7t6seXRb3OvVbZdfh6dJQ
 3w0f9VAscBdGwm0=; b=eQqqjSm6iG0vLHVvVQjtpT2RE9kiwVKO2ixM1Z0z8IuE
 3VorMKEDhdRSrmDgobiLDLct3LAWTgdsFQ0JtEs8l+3YMyV/HMlAW3KqowjkzV7w
 Q8MTphsaT7hWsDIcmSh9zuKxF7DDWCIL5kFjOnpDgpagCnEqZ/N8McYYTprO033C
 ZoHWZgH0Hn1DFXp22tqJzMk5yBUNX+wtq8jNGcZXIvkqPmRshlnsl6fsY36xtULs
 Azk9vpIZ/k23bM2k3JhQYvahzO4nGqNTNKcLVJnXbj8H/SFtsmiS5fOpM8nyv0ZC
 7whZoeCTA1+p7tqT0Xmx1x1Q6N+8iORqBJ0TMYXNag==
X-ME-Sender: <xms:al4mZjBvD1e_TVlqPivQyx3QLEm7_x1pzmctEuS7pb2l5tMfL4ZMXA>
 <xme:al4mZpiTrVf-_lZHVjDlbZO90rUfWPTlf4FePBafmQtiZVIfI5oUvtr2qguA8p1Rd
 3wJkvh9UpKPCQ>
X-ME-Received: <xmr:al4mZum_Ah_ruuzz5FaeVeMulXf_zX0msY52dleexgP7TcXZIC09HTIprZYs173c9eIJAP-1dGMQ8Px1zwfTN_s_7C1NWPR4HRsKY-v0XenO-YSLoDM>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvledrudekledgheelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvvefufffkofgggfestdekredtredtjeenucfhrhhomhepofgrrhgvkhcu
 ofgrrhgtiiihkhhofihskhhiqdfikphrvggtkhhiuceomhgrrhhmrghrvghksehinhhvih
 hsihgslhgvthhhihhnghhslhgrsgdrtghomheqnecuggftrfgrthhtvghrnhepheffteev
 teelvdevheduhfejleelueegvdekieejkefgheejkeekveejkeejjeeinecuvehluhhsth
 gvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepmhgrrhhmrghrvghksehi
 nhhvihhsihgslhgvthhhihhnghhslhgrsgdrtghomh
X-ME-Proxy: <xmx:al4mZlx4RuoCvnWuaoUu36OfYXL7H4iJdmXsZHe6_CZMEiPZJLKg3A>
 <xmx:al4mZoSrNwnzb1Y_iSpqTrIpnRq3LT1ArvHB65CFZZmcqsa1P6kMcQ>
 <xmx:al4mZoY7YweV1oDzfhcWXWD7yWVV_kxcFIyxCSPamKbFZzTT_D7oaw>
 <xmx:al4mZpRN4NIACwUsa-0Z2w_IMLE03WF7bznbB12sBdDeoS5zjbhUfQ>
 <xmx:al4mZjclk0bBiDlno3NnFgulGvtBxVoRrjVSVQFsFixwxd177-GLHM_R>
Feedback-ID: i1568416f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 22 Apr 2024 08:56:09 -0400 (EDT)
From: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, Peter Jones <pjones@redhat.com>
Subject: [PATCH 0/2] Two patches related to menu entries selection
Date: Mon, 22 Apr 2024 14:55:22 +0200
Message-ID: <cover.323b8dbc65f9338524400bc0645528f116a7b0f7.1713790520.git-series.marmarek@invisiblethingslab.com>
X-Mailer: git-send-email 2.44.0
MIME-Version: 1.0
Received-SPF: none client-ip=103.168.172.159;
 envelope-from=marmarek@invisiblethingslab.com;
 helo=fhigh8-smtp.messagingengine.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_NONE=0.001,
 URIBL_SBL_A=0.1 autolearn=ham autolearn_force=no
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

VGhvc2UgYXJlIHR3byBwYXRjaGVzIGZyb20gRmVkb3JhJ3MgZ3J1YiBwYWNrYWdlIHRoYXQgYXJl
IHJlbGF0ZWQgdG8gbWVudQp0aXRsZXMgaGFuZGxpbmcuIEkgaG9wZSBzdWJtaXRpbmcgdGhlbSB0
aGlzIHdheSBpcyBva2F5IGFuZCB3aWxsIGhlbHAgYnJpbmdpbmcKRmVkb3JhIGFuZCB1cHN0cmVh
bSBncnViIHZlcnNpb25zIHRvZ2V0aGVyLiBTZWUgaW5kaXZpZHVhbCBjb21taXQgbWVzc2FnZXMg
Zm9yCmRldGFpbHMuCgpQZXRlciBKb25lcyAoMik6CiAgQWxsb3cgImZhbGxiYWNrIiB0byBpbmNs
dWRlIGVudHJpZXMgYnkgdGl0bGUsIG5vdCBqdXN0IG51bWJlci4KICBGaXggbWVudSBlbnRyeSBz
ZWxlY3Rpb24gYmFzZWQgb24gSUQgYW5kIHRpdGxlCgogZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMg
fCAxNTggKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBj
aGFuZ2VkLCA5NSBpbnNlcnRpb25zKCspLCA2MyBkZWxldGlvbnMoLSkKCmJhc2UtY29tbWl0OiA4
NzE5Y2MyMDQwMzY4ZDQzYWIyZGUwYjZlMWI4NTBiMmM5Y2ZjNWI3Ci0tIApnaXQtc2VyaWVzIDAu
OS4xCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnVi
LWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUu
b3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
