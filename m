Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DAB5BC41513
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 18:57:51 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVcl2-0001PV-JL; Mon, 14 Aug 2023 14:57:40 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcky-0001Dl-Ow
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:36 -0400
Received: from mail-vk1-xa2c.google.com ([2607:f8b0:4864:20::a2c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qVcku-000092-GM
 for grub-devel@gnu.org; Mon, 14 Aug 2023 14:57:34 -0400
Received: by mail-vk1-xa2c.google.com with SMTP id
 71dfb90a1353d-4871b63e001so1405231e0c.0
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 11:57:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692039451;
 x=1692644251; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Ju/RuQkgUa/5goFTujuvfkGNbDYVHqMazvCp8Ho83+U=;
 b=4jG4xW8KiJybuWlonSTiMgCkg2gwUx3d3oTlynLdHNuILtd81AHtG92FL5oAVIgtGN
 Hah6tsmMlAIJCc1n/N3CVj+q86HokfN2rRhWY3W35hvE8oyDzeXeQ9oP5/aK7mXLtU1g
 5EO2j5Hd2XKptS4NCtIwzKetaHjo8y5mUEd2OJ+jDSk+2dwFiYDGPW8CXMbOjT/miVF6
 284qckay4A9xGktFqG3I1CgLqWYjLJEHs1HdhklG5QYl+hdQ8xsOcgzohsKTDEYFnJEp
 f4agjIv13Uy48kG3ttyNZ3nU3PzqQYFRZzEImylxLDFo+fuycG6SigrwCNYxHj3bjfFS
 XKNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692039451; x=1692644251;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Ju/RuQkgUa/5goFTujuvfkGNbDYVHqMazvCp8Ho83+U=;
 b=WidmDeFYwVIitJPzUTt8watYPK/wLHBdC7ezEkyz0HG0M6LLWIuPXxIrrxvGzfPTsZ
 p3R9hhxCQRPuBU3eIwpJQqFSdywdXj+lAA5btPe+VsqmfzFKMIhI+31ro3oD7iVhTPT0
 93v0wtKlkGESyiNHX5JbmS8qRG8BBBF9+eVYnOFTdzIxdv9yYpP2mRjhmmsy9bUnxauJ
 P7qTg8hZWGsrJ5HLAb9Y+HYCSmtaPBwhLrwuXP5U4kAhefhp9fPGtsQ28FAnrQA3JrJu
 yQkVY6bVXtAjL4nfFuqEi2GdpduEHwwgkyJFOhHkcvj5TM7QpLfP+o/O8Z6GllLENOn/
 v45Q==
X-Gm-Message-State: AOJu0Yy7NKsWlE9tfQIK/xH5s6xz/e/o0tTcWBMlmDwaBJaak7G5Hu8P
 iLapktGghqOr6HYowbfNt5i3/hHNW53mCxuRRY0=
X-Google-Smtp-Source: AGHT+IFCPEtOXQ8gYIumKqBPPGavhyh7cBif5HNs2MIKaXQZz4C2Gypumsyl222NGPkXo4JMrF9mnA==
X-Received: by 2002:a1f:bd02:0:b0:487:1742:8063 with SMTP id
 n2-20020a1fbd02000000b0048717428063mr12096690vkf.3.1692039450995; 
 Mon, 14 Aug 2023 11:57:30 -0700 (PDT)
Received: from localhost.localdomain ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 f18-20020ac5c5b2000000b00486051dc660sm1610524vkl.3.2023.08.14.11.57.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Aug 2023 11:57:30 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Glenn Washburn <development@efficientek.com>
Subject: [PATCH 1/4] disk: Reset grub_errno upon entering grub_disk_read()
Date: Mon, 14 Aug 2023 13:57:07 -0500
Message-Id: <f2bf1fe04b8b889e0927b2b0607e2dc23d97d1e2.1692039025.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692039025.git.development@efficientek.com>
References: <cover.1692039025.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::a2c;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa2c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIGdydWJfZGlza19yZWFkKCkgZnVuY3Rpb24gcmV0dXJucyBncnViX2Vycm5vLiBXaXRob3V0
IHJlc2V0dGluZwpncnViX2Vycm5vIHdoZW4gZW50ZXJpbmcgdGhlIGZ1bmN0aW9uLCBncnViX2Rp
c2tfcmVhZCgpIG1pZ2h0IHJldHVybgphIHByZXZpb3VzbHkgc2V0IGVycm9yIGNvZGUgd2hlbiBp
dCBzaG91bGQgcmV0dXJuIHN1Y2Nlc3MuCgpTaWduZWQtb2ZmLWJ5OiBHbGVubiBXYXNoYnVybiA8
ZGV2ZWxvcG1lbnRAZWZmaWNpZW50ZWsuY29tPgotLS0KIGdydWItY29yZS9rZXJuL2Rpc2suYyB8
IDIgKysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnVi
LWNvcmUva2Vybi9kaXNrLmMgYi9ncnViLWNvcmUva2Vybi9kaXNrLmMKaW5kZXggMWVkYTU4ZmU5
YTFjLi40Mzg5MDllMjFkMDcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9rZXJuL2Rpc2suYworKysg
Yi9ncnViLWNvcmUva2Vybi9kaXNrLmMKQEAgLTQxNyw2ICs0MTcsOCBAQCBncnViX2Vycl90CiBn
cnViX2Rpc2tfcmVhZCAoZ3J1Yl9kaXNrX3QgZGlzaywgZ3J1Yl9kaXNrX2FkZHJfdCBzZWN0b3Is
CiAJCWdydWJfb2ZmX3Qgb2Zmc2V0LCBncnViX3NpemVfdCBzaXplLCB2b2lkICpidWYpCiB7Cisg
IGdydWJfZXJybm8gPSBHUlVCX0VSUl9OT05FOworCiAgIC8qIEZpcnN0IG9mIGFsbCwgY2hlY2sg
aWYgdGhlIHJlZ2lvbiBpcyB3aXRoaW4gdGhlIGRpc2suICAqLwogICBpZiAoZ3J1Yl9kaXNrX2Fk
anVzdF9yYW5nZSAoZGlzaywgJnNlY3RvciwgJm9mZnNldCwgc2l6ZSkgIT0gR1JVQl9FUlJfTk9O
RSkKICAgICB7Ci0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
