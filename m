Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7D4D6C07E8E
	for <grub-devel@archiver.kernel.org>; Mon, 22 Apr 2024 12:56:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rytDi-0005eh-7k; Mon, 22 Apr 2024 08:56:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marmarek@invisiblethingslab.com>)
 id 1rytDc-0005br-5X
 for grub-devel@gnu.org; Mon, 22 Apr 2024 08:56:24 -0400
Received: from fhigh8-smtp.messagingengine.com ([103.168.172.159])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <marmarek@invisiblethingslab.com>)
 id 1rytDT-00079v-T9
 for grub-devel@gnu.org; Mon, 22 Apr 2024 08:56:18 -0400
Received: from compute6.internal (compute6.nyi.internal [10.202.2.47])
 by mailfhigh.nyi.internal (Postfix) with ESMTP id E2B571140122;
 Mon, 22 Apr 2024 08:56:11 -0400 (EDT)
Received: from mailfrontend1 ([10.202.2.162])
 by compute6.internal (MEProxy); Mon, 22 Apr 2024 08:56:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 invisiblethingslab.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:from:from:in-reply-to:in-reply-to
 :message-id:mime-version:references:reply-to:subject:subject:to
 :to; s=fm2; t=1713790571; x=1713876971; bh=FDKu3gn2nwvEk81OlRXGt
 87ZrGwdY1KvCPfEwA4aA68=; b=Nup6vIzy/PzF6yhJPtH7q68ukZtdP06cg9KBN
 WtQ6gwKFh9xNPKkbnsvQhwl7akNoKVzQ9NZqhQuS+6oKXBhhjbTq61dWGaRBZYr5
 Cf8+1kovj1wdFldW7iG//PtmYvXDj6z0nByB+NSJ/IBsWaXvkjrPXvaK7w7qYVC5
 v3TsXdaVIbmfikVRu0ITQQLWLMCCJ83nnUSoMaKwNdn4SnmsUewQi+niElaTsyWx
 pill2Z/iTkZBBrEmaM3WIEarog1BqARojxgJc+ZfiRZBJrWpE6/44VnmO634rrVz
 GbOEwPlApidr6hWPBjFgdR0SQPnOc2RpPsQFuHkUU36Vod56g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-proxy
 :x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1713790571; x=
 1713876971; bh=FDKu3gn2nwvEk81OlRXGt87ZrGwdY1KvCPfEwA4aA68=; b=D
 eqVa891Q1YJx/GSRqFQKHo6lOLFDsrxloxkyfaaf51avnDn1DRvFUP6kYyiNc9Ao
 oPb7SCAlREqVXCmCUDIyoDKsQDynJ9jwLegI0oNTjfWPsdg6u0hheNdk6JL+97fO
 pGxanPLo7+eTTieShG7OxclAZ5WdCdhAij/LTHS2CqSmzNG9VScNOciYwGTwu3kH
 ggH+qq/tknsnDAvURD+uWuwMr98b/X17EkkET3SfX919t2WT4qPZzez+EY4AzMXH
 2XmiUoDLuF1BN7+/clJF/CiCtNzvkDNfTPVVYjKpqxV5r+3t1JmShRsVupvEBOp7
 6IzrsAQhyiKWjMNYlELLg==
X-ME-Sender: <xms:a14mZtVln-mW8J9jjNXn5URZJ2ffprE6Dx2jTgHmQqz-5WOtdYmQXQ>
 <xme:a14mZtnVrYzoB4mEagNPzocZvVowojwg3shQ81PIVnewR6I0DxMyP_jik_hMW1vNP
 mPD_uxs15a7Bg>
X-ME-Received: <xmr:a14mZpZbkV1G17UqYyzhUZMgvfYw9qvJ8bVxZwhgwT5Y5nSS-ByHPko2f-UfY16FT-RlGGVvvij3Zt7XuArm7jRejnetaBdLs3lbMSjcZC8S4H5zhTo>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedvledrudekledgheelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvvefufffkofgjfhgggfestdekredtredtjeenucfhrhhomhepofgrrhgv
 khcuofgrrhgtiiihkhhofihskhhiqdfikphrvggtkhhiuceomhgrrhhmrghrvghksehinh
 hvihhsihgslhgvthhhihhnghhslhgrsgdrtghomheqnecuggftrfgrthhtvghrnhepveel
 jeefhedvvddvieevfeejgfethfeutdejteevueffjeegkeevtddthefhgfdtnecuvehluh
 hsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhfrhhomhepmhgrrhhmrghrvghk
 sehinhhvihhsihgslhgvthhhihhnghhslhgrsgdrtghomh
X-ME-Proxy: <xmx:a14mZgUvWDamrquaPOmK40PyoyeC_Dz_NrmrQFez1ggMnCHrqXQ3hQ>
 <xmx:a14mZnlHqkgmNYXqZ13qm7BxZYRf2bXmcS4zClHSeT_UpOQAjGR9aQ>
 <xmx:a14mZtfAKT8re_nYVVkwdTu11aXJgUSnfPdH_VjDMtOHhAWrKCmRlA>
 <xmx:a14mZhHX2RIgHaYAe3mgG-KZ4yzoS2YVupusHsWJovqyok7cH2Iizg>
 <xmx:a14mZsxqn1jcp2cStgMfa2vl8pl6cGC79hMgHkX5YPcNkeEAniEALmY1>
Feedback-ID: i1568416f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 22 Apr 2024 08:56:10 -0400 (EDT)
From: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
 <marmarek@invisiblethingslab.com>, Peter Jones <pjones@redhat.com>
Subject: [PATCH 1/2] Allow "fallback" to include entries by title,
 not just number.
Date: Mon, 22 Apr 2024 14:55:23 +0200
Message-ID: <a60cb396060c3fea24c9f69b7996df0dae95fba5.1713790520.git-series.marmarek@invisiblethingslab.com>
X-Mailer: git-send-email 2.44.0
In-Reply-To: <cover.323b8dbc65f9338524400bc0645528f116a7b0f7.1713790520.git-series.marmarek@invisiblethingslab.com>
References: <cover.323b8dbc65f9338524400bc0645528f116a7b0f7.1713790520.git-series.marmarek@invisiblethingslab.com>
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKUmVzb2x2ZXM6IHJoYnojMTAy
NjA4NAoKU2lnbmVkLW9mZi1ieTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgotLS0K
IGdydWItY29yZS9ub3JtYWwvbWVudS5jIHwgODUgKysrKysrKysrKysrKysrKysrKysrKysrKysr
Ky0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgNTggaW5zZXJ0aW9ucygrKSwgMjcgZGVs
ZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL25vcm1hbC9tZW51LmMgYi9ncnViLWNv
cmUvbm9ybWFsL21lbnUuYwppbmRleCA2YTkwZTA5Li42NDQ0ZWU2IDEwMDY0NAotLS0gYS9ncnVi
LWNvcmUvbm9ybWFsL21lbnUuYworKysgYi9ncnViLWNvcmUvbm9ybWFsL21lbnUuYwpAQCAtMTYz
LDE1ICsxNjMsNDAgQEAgZ3J1Yl9tZW51X3NldF90aW1lb3V0IChpbnQgdGltZW91dCkKICAgICB9
CiB9CiAKK3N0YXRpYyBpbnQKK21lbnVlbnRyeV9lcSAoY29uc3QgY2hhciAqaWQsIGNvbnN0IGNo
YXIgKnNwZWMpCit7CisgIGNvbnN0IGNoYXIgKnB0cjEsICpwdHIyOworICBwdHIxID0gaWQ7Cisg
IHB0cjIgPSBzcGVjOworICB3aGlsZSAoMSkKKyAgICB7CisgICAgICBpZiAoKnB0cjIgPT0gJz4n
ICYmIHB0cjJbMV0gIT0gJz4nICYmICpwdHIxID09IDApCisJcmV0dXJuIHB0cjIgLSBzcGVjOwor
ICAgICAgaWYgKCpwdHIyID09ICc+JyAmJiBwdHIyWzFdICE9ICc+JykKKwlyZXR1cm4gMDsKKyAg
ICAgIGlmICgqcHRyMiA9PSAnPicpCisJcHRyMisrOworICAgICAgaWYgKCpwdHIxICE9ICpwdHIy
KQorCXJldHVybiAwOworICAgICAgaWYgKCpwdHIxID09IDApCisJcmV0dXJuIHB0cjEgLSBpZDsK
KyAgICAgIHB0cjErKzsKKyAgICAgIHB0cjIrKzsKKyAgICB9CisgIHJldHVybiAwOworfQorCiAv
KiBHZXQgdGhlIGZpcnN0IGVudHJ5IG51bWJlciBmcm9tIHRoZSB2YWx1ZSBvZiB0aGUgZW52aXJv
bm1lbnQgdmFyaWFibGUgTkFNRSwKICAgIHdoaWNoIGlzIGEgc3BhY2Utc2VwYXJhdGVkIGxpc3Qg
b2Ygbm9uLW5lZ2F0aXZlIGludGVnZXJzLiAgVGhlIGVudHJ5IG51bWJlcgogICAgd2hpY2ggaXMg
cmV0dXJuZWQgaXMgc3RyaXBwZWQgZnJvbSB0aGUgdmFsdWUgb2YgTkFNRS4gIElmIG5vIGVudHJ5
IG51bWJlcgogICAgY2FuIGJlIGZvdW5kLCAtMSBpcyByZXR1cm5lZC4gICovCiBzdGF0aWMgaW50
Ci1nZXRfYW5kX3JlbW92ZV9maXJzdF9lbnRyeV9udW1iZXIgKGNvbnN0IGNoYXIgKm5hbWUpCitn
ZXRfYW5kX3JlbW92ZV9maXJzdF9lbnRyeV9udW1iZXIgKGdydWJfbWVudV90IG1lbnUsIGNvbnN0
IGNoYXIgKm5hbWUpCiB7CiAgIGNvbnN0IGNoYXIgKnZhbCwgKnRhaWw7CiAgIGludCBlbnRyeTsK
KyAgaW50IHN6ID0gMDsKIAogICB2YWwgPSBncnViX2Vudl9nZXQgKG5hbWUpOwogICBpZiAoISB2
YWwpCkBAIC0xODEsOSArMjA2LDM5IEBAIGdldF9hbmRfcmVtb3ZlX2ZpcnN0X2VudHJ5X251bWJl
ciAoY29uc3QgY2hhciAqbmFtZSkKIAogICBlbnRyeSA9IChpbnQpIGdydWJfc3RydG91bCAodmFs
LCAmdGFpbCwgMCk7CiAKKyAgaWYgKGdydWJfZXJybm8gPT0gR1JVQl9FUlJfQkFEX05VTUJFUikK
KyAgICB7CisgICAgICAvKiBTZWUgaWYgdGhlIHZhcmlhYmxlIG1hdGNoZXMgdGhlIHRpdGxlIG9m
IGEgbWVudSBlbnRyeS4gICovCisgICAgICBncnViX21lbnVfZW50cnlfdCBlID0gbWVudS0+ZW50
cnlfbGlzdDsKKyAgICAgIGludCBpOworCisgICAgICBmb3IgKGkgPSAwOyBlOyBpKyspCisJewor
CSAgc3ogPSBtZW51ZW50cnlfZXEgKGUtPnRpdGxlLCB2YWwpOworCSAgaWYgKHN6IDwgMSkKKwkg
ICAgc3ogPSBtZW51ZW50cnlfZXEgKGUtPmlkLCB2YWwpOworCisJICBpZiAoc3ogPj0gMSkKKwkg
ICAgeworCSAgICAgIGVudHJ5ID0gaTsKKwkgICAgICBicmVhazsKKwkgICAgfQorCSAgZSA9IGUt
Pm5leHQ7CisJfQorCisgICAgICBpZiAoc3ogPiAwKQorCWdydWJfZXJybm8gPSBHUlVCX0VSUl9O
T05FOworCisgICAgICBpZiAoISBlKQorCWVudHJ5ID0gLTE7CisgICAgfQorCiAgIGlmIChncnVi
X2Vycm5vID09IEdSVUJfRVJSX05PTkUpCiAgICAgewotICAgICAgLyogU2tpcCB3aGl0ZXNwYWNl
IHRvIGZpbmQgdGhlIG5leHQgZGlnaXQuICAqLworICAgICAgaWYgKHN6ID4gMCkKKwl0YWlsICs9
IHN6OworCisgICAgICAvKiBTa2lwIHdoaXRlc3BhY2UgdG8gZmluZCB0aGUgbmV4dCBlbnRyeS4g
ICovCiAgICAgICB3aGlsZSAoKnRhaWwgJiYgZ3J1Yl9pc3NwYWNlICgqdGFpbCkpCiAJdGFpbCsr
OwogICAgICAgZ3J1Yl9lbnZfc2V0IChuYW1lLCB0YWlsKTsKQEAgLTM0Niw3ICs0MDEsNyBAQCBn
cnViX21lbnVfZXhlY3V0ZV93aXRoX2ZhbGxiYWNrIChncnViX21lbnVfdCBtZW51LAogICBncnVi
X21lbnVfZXhlY3V0ZV9lbnRyeSAoZW50cnksIDEpOwogCiAgIC8qIERlYWwgd2l0aCBmYWxsYmFj
ayBlbnRyaWVzLiAgKi8KLSAgd2hpbGUgKChmYWxsYmFja19lbnRyeSA9IGdldF9hbmRfcmVtb3Zl
X2ZpcnN0X2VudHJ5X251bWJlciAoImZhbGxiYWNrIikpCisgIHdoaWxlICgoZmFsbGJhY2tfZW50
cnkgPSBnZXRfYW5kX3JlbW92ZV9maXJzdF9lbnRyeV9udW1iZXIgKG1lbnUsICJmYWxsYmFjayIp
KQogCSA+PSAwKQogICAgIHsKICAgICAgIGdydWJfcHJpbnRfZXJyb3IgKCk7CkBAIC00NjQsMzAg
KzUxOSw2IEBAIGdydWJfbWVudV9yZWdpc3Rlcl92aWV3ZXIgKHN0cnVjdCBncnViX21lbnVfdmll
d2VyICp2aWV3ZXIpCiAgIHZpZXdlcnMgPSB2aWV3ZXI7CiB9CiAKLXN0YXRpYyBpbnQKLW1lbnVl
bnRyeV9lcSAoY29uc3QgY2hhciAqaWQsIGNvbnN0IGNoYXIgKnNwZWMpCi17Ci0gIGNvbnN0IGNo
YXIgKnB0cjEsICpwdHIyOwotICBwdHIxID0gaWQ7Ci0gIHB0cjIgPSBzcGVjOwotICB3aGlsZSAo
MSkKLSAgICB7Ci0gICAgICBpZiAoKnB0cjIgPT0gJz4nICYmIHB0cjJbMV0gIT0gJz4nICYmICpw
dHIxID09IDApCi0JcmV0dXJuIDE7Ci0gICAgICBpZiAoKnB0cjIgPT0gJz4nICYmIHB0cjJbMV0g
IT0gJz4nKQotCXJldHVybiAwOwotICAgICAgaWYgKCpwdHIyID09ICc+JykKLQlwdHIyKys7Ci0g
ICAgICBpZiAoKnB0cjEgIT0gKnB0cjIpCi0JcmV0dXJuIDA7Ci0gICAgICBpZiAoKnB0cjEgPT0g
MCkKLQlyZXR1cm4gMTsKLSAgICAgIHB0cjErKzsKLSAgICAgIHB0cjIrKzsKLSAgICB9Ci19Ci0K
LQogLyogR2V0IHRoZSBlbnRyeSBudW1iZXIgZnJvbSB0aGUgdmFyaWFibGUgTkFNRS4gICovCiBz
dGF0aWMgaW50CiBnZXRfZW50cnlfbnVtYmVyIChncnViX21lbnVfdCBtZW51LCBjb25zdCBjaGFy
ICpuYW1lKQotLSAKZ2l0LXNlcmllcyAwLjkuMQoKX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBn
bnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
