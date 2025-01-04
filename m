Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C4DCAE77199
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 08:59:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tTzzq-0004BP-JZ; Sat, 04 Jan 2025 03:59:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzp-0004Aq-1S
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:59:01 -0500
Received: from mail-qk1-x734.google.com ([2607:f8b0:4864:20::734])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tTzzn-0000Du-IC
 for grub-devel@gnu.org; Sat, 04 Jan 2025 03:59:00 -0500
Received: by mail-qk1-x734.google.com with SMTP id
 af79cd13be357-7ba0fa25f07so450518485a.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 00:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1735981138;
 x=1736585938; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=6GT8islKM3kdTX5R0LyL4cBuYTlefnGJMLxx0rVoEP4=;
 b=jnGgAMwufFXEHOA/n73hfPlNzP0HUs+AGzDK+FZn00aGWrDp1FzuzgOW0EA+Hg6qUt
 OMT26Ux6TtBQZR9kbxbkX6UQ4SySl1xxCLjgd1i9Or7KQguDyl6eBb1f4KASS/3CBxMX
 Ze/d6QfF/zlFdhfdvk/xBh2OniCbxrrcHFxYBPB9IvLog/M8ke8asa74YDQ0SDK7vFsU
 uNHgZ4T4rH2M2KsSwfpUugJ1Nke0zEhcx8wxkwyB4mwsfCmD/S49oLTDft++TaITAtvC
 yM78auLbOaksIoG3ACsjm8Dfj0XugbixXt/taRjqjien0TpieRH8ftoc+5BpnG163ZpR
 jJQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1735981138; x=1736585938;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=6GT8islKM3kdTX5R0LyL4cBuYTlefnGJMLxx0rVoEP4=;
 b=Ruc7TJ1w4G4SxLlX3/uqW1jtD8oy50RXUz9URmtrIpJ/zVoVhFVHZoL6ErzXwE9/1C
 tyTND7mU5uYrA2ENn3MGVab1isMy3dVWS2Z5Ax4eGlZWJT0iUpYOwPhLipKk6o4XIWsr
 psSSpSN1twp7vsZhpyvB6mcsXj2caMq4kJQKYlAzKM1RXkF/wpWdUu1JXfAQi2EVOHbS
 VcsQ6/mNCM7q3IKcDtdbcanfXgdbes1LDEUtvynJB0d6NNTl0kJgh3goZ1oAJotUY+el
 66AvsmuESD/Bl5o0OMqfVpj2W54G14l5yguyP5cFhSEtTZ3PFL1NOwBIEZ/0mEL7rEYp
 9UXQ==
X-Gm-Message-State: AOJu0YwGrj7zjivqBhbX1eY4T4rbvGGo9DFrAWu+kvNBbQiD4bY/1h6I
 Qt9cPWqLp8stVHFkjEL1qRx7QahpDW+npPRmx5djtVC/tTvCDb7Ed60uuXSd1w8DUX/fIjjmiGk
 =
X-Gm-Gg: ASbGncvKd+Pzk3lMOKfSLqdW9VAkTQIPGdeq83xJZbGbZfSyhBACmkONb0mJ2I05iYh
 FrKZWXwnsSDfZfH42vEdXIf/qEOOxXHoeerjJdK3+a3CTztKibYhoDNk+9hkSMzPSMaGs/Et+hs
 w46c80Qdmfpel13jwTtvCPvRNkOuK7RcyHrzsbcn6Y/yEr5bKoJCquZUHOcKGGA5pEFWR+pv5zD
 B5CYgFL61Tf7vIujyJ8zJqRRZXRnANQGAmCqesrB3m5UuOW77RAP/a4UnOrI/qF2/23bPB/rnCK
 ZA==
X-Google-Smtp-Source: AGHT+IFlx7M8I7JnNcowXede8BuntApTAO9/FS0/mnIQGa5Etot/iN+LdODtXG9UWwNVkaDP6aBw0A==
X-Received: by 2002:a05:622a:2c3:b0:466:a9e6:6d6b with SMTP id
 d75a77b69052e-46a4a8caf6dmr833953161cf.15.1735981138277; 
 Sat, 04 Jan 2025 00:58:58 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-46a3e67e461sm153184371cf.24.2025.01.04.00.58.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 00:58:57 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v3 5/6] commands/ls: Print full paths for file args
Date: Sat,  4 Jan 2025 02:58:27 -0600
Message-Id: <026f37b35adb6a77f12a9b9e3973512b9c152c67.1735980571.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1735980571.git.development@efficientek.com>
References: <cover.1735980571.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::734;
 envelope-from=development@efficientek.com; helo=mail-qk1-x734.google.com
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

Rm9yIGFyZ3VtZW50cyB0aGF0IGFyZSBwYXRocyB0byBmaWxlcywgcHJpbnQgdGhlIGZ1bGwgcGF0
aCBvZiB0aGUgZmlsZS4KClNpZ25lZC1vZmYtYnk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVu
dEBlZmZpY2llbnRlay5jb20+Ci0tLQogZ3J1Yi1jb3JlL2NvbW1hbmRzL2xzLmMgfCA4ICsrKysr
LS0tCiAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9scy5jIGIvZ3J1Yi1jb3JlL2NvbW1hbmRzL2xz
LmMKaW5kZXggZTY3MTMxM2U2YTBlLi5hNDE5MTc0YTgxYTUgMTAwNjQ0Ci0tLSBhL2dydWItY29y
ZS9jb21tYW5kcy9scy5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9scy5jCkBAIC05OCw2ICs5
OCw3IEBAIHN0YXRpYyBpbnQKIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25z
dCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAJCSAgdm9pZCAqZGF0YSkKIHsKKyAg
Y2hhciAqcGF0aG5hbWUgPSBOVUxMOwogICBzdHJ1Y3QgZ3J1Yl9sc19saXN0X2ZpbGVzX2N0eCAq
Y3R4ID0gZGF0YTsKIAogICBpZiAoKCEgY3R4LT5hbGwpICYmIChmaWxlbmFtZVswXSA9PSAnLicp
KQpAQCAtMTE3LDcgKzExOCw2IEBAIHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBj
b25zdCBzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAgIGlmICghIGluZm8tPmRpcikK
ICAgICB7CiAgICAgICBncnViX2ZpbGVfdCBmaWxlOwotICAgICAgY2hhciAqcGF0aG5hbWU7CiAK
ICAgICAgIGlmIChjdHgtPmRpcm5hbWVbZ3J1Yl9zdHJsZW4gKGN0eC0+ZGlybmFtZSkgLSAxXSA9
PSAnLycpCiAJcGF0aG5hbWUgPSBncnViX3hhc3ByaW50ZiAoIiVzJXMiLCBjdHgtPmRpcm5hbWUs
IGZpbGVuYW1lKTsKQEAgLTE0Myw3ICsxNDMsNiBAQCBwcmludF9maWxlIChjb25zdCBjaGFyICpm
aWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogICAgICAgZWxz
ZQogCWdydWJfeHB1dHMgKCI/Pz8/Pz8/Pz8/Pz8iKTsKIAotICAgICAgZ3J1Yl9mcmVlIChwYXRo
bmFtZSk7CiAgICAgICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKICAgICB9CiAgIGVsc2UK
QEAgLTE2NSw3ICsxNjQsMTAgQEAgcHJpbnRfZmlsZSAoY29uc3QgY2hhciAqZmlsZW5hbWUsIGNv
bnN0IHN0cnVjdCBncnViX2Rpcmhvb2tfaW5mbyAqaW5mbywKIAkJICAgICBkYXRldGltZS5kYXks
IGRhdGV0aW1lLmhvdXIsCiAJCSAgICAgZGF0ZXRpbWUubWludXRlLCBkYXRldGltZS5zZWNvbmQp
OwogICAgIH0KLSAgZ3J1Yl9wcmludGYgKCIlcyVzXG4iLCBmaWxlbmFtZSwgaW5mby0+ZGlyID8g
Ii8iIDogIiIpOworICBncnViX3ByaW50ZiAoIiVzJXNcbiIsIChjdHgtPmZpbGVuYW1lKSA/IHBh
dGhuYW1lIDogZmlsZW5hbWUsCisJCQkgaW5mby0+ZGlyID8gIi8iIDogIiIpOworCisgIGdydWJf
ZnJlZSAocGF0aG5hbWUpOwogCiAgIHJldHVybiAwOwogfQotLSAKMi4zNC4xCgoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
