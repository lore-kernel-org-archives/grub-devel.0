Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7N5c-0002e8-7t
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 12:32:16 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7N5X-0002aA-8f
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:32:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h7N5V-0000GP-88
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:32:11 -0400
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e]:46620)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h7N5T-0008Va-0R
	for grub-devel@gnu.org; Fri, 22 Mar 2019 12:32:07 -0400
Received: by mail-ed1-x52e.google.com with SMTP id d1so2170166edd.13
	for <grub-devel@gnu.org>; Fri, 22 Mar 2019 09:32:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=+BOsTa5s8AsP87neKVTSP32MccSFoNi2QAccRK9f5Ew=;
	b=trSMYfou482KobvDkj3OxvRKnRJw4vq6/GSvUGT9dq60cjQpVQ4mohPstZATwhmMlg
	5rdqrl/yNSWZhLRKGtDyuDcOOX9Ybjfft8XWHKbx9Fh/JWUTP3NVYT+qdjRBy67RLz/7
	/KSLGCJ2xwBhZgXdJD5MoOStcj/KD68BwfGsQGR1KCXn68xPMTl2jVOhyG48y95qfdST
	qsumoiVzGcHbHOeAbl09FT2Th+3UAWKf8pTbcfKey+STfF5KIDq6Fmb6nfQ1YYHDLRTP
	ceuKMKDsQTvgQ4tSFcNm7HuXVc9nt+JSj0rcD8HKFltz2LYAPv/ucO44Y88/3itJc9OY
	G5QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=+BOsTa5s8AsP87neKVTSP32MccSFoNi2QAccRK9f5Ew=;
	b=gwbjVaPXKHrLceYq36Ahus/kKpfDPu2+3b2WEAHiEoQ2uMbaAYN+yyrzRxx/vVQDHp
	B26nXdrIZsyGWbhGqcgd6Aqj7mdB8PssfddLNeRPgtzpgQkmwqGFeLR40M/3uDbXkmKs
	xoKXWvUlejJ6GXYfk89+GCSRpaGfBdKyf6Q/ozlPEDAo5TRwtmi5pzK3PbXLZn2eQETe
	Sd1SMcbsA1lt/gJNmmPxmNbQB4n7EnAqGtlwR/kGSYOuhnOI9ufaDyqQiAY6+pA3vj07
	/OJXUAsKdgVCKS13esPBEml/Ne8CWbFbg4d1ddHYOTdVuOVkZozaPY3WoCTHu/pmcMsB
	rhPg==
X-Gm-Message-State: APjAAAUbYeemsCKg8xVVBCXTl+EwOwijI7F/U11Eokig/GniVZaXHRoP
	GHyg0BJOCyQsbuI59CYSYn6jk63HzR+oFI8hbIkeTGTCC9A=
X-Google-Smtp-Source: APXvYqzPz2VKLqxrFxhh/4wS5Z9zzKxrFNRs6uSiyMtLNUXt3vXDiesTqP1saHXaqXv/r1o5dj/swadwCPqkbi/IMDU=
X-Received: by 2002:a50:aa4d:: with SMTP id p13mr7111949edc.17.1553272323853; 
	Fri, 22 Mar 2019 09:32:03 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 17:31:51 +0100
Message-ID: <CAEaD8JOv8Z26BPLwP2Fmm7hthKaSfhSt2_dMmDywboFs+Pnvsg@mail.gmail.com>
Subject: [PATCH] kern/emu/misc.c: Don't include config-util.h when running as
	GRUB_BUILD
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000001a753d0584b16556"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52e
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 22 Mar 2019 16:32:13 -0000

--0000000000001a753d0584b16556
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000001a753d0584b16556
Content-Type: application/octet-stream; 
	name="0003-kern-emu-misc.c-Don-t-include-config-util.h-when-run.patch"
Content-Disposition: attachment; 
	filename="0003-kern-emu-misc.c-Don-t-include-config-util.h-when-run.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_jtka87od0>
X-Attachment-Id: f_jtka87od0

RnJvbSAwODc0YWUwZmI3MzVkZmQ1YzM2MDkzZGRmMzYzOTU1Mjc1YzRkMGM3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAyMiBNYXIgMjAxOSAxNzoxOTozOCArMDEwMApTdWJqZWN0OiBbUEFUQ0gg
My8zXSBrZXJuL2VtdS9taXNjLmM6IERvbid0IGluY2x1ZGUgY29uZmlnLXV0aWwuaCB3aGVuIHJ1
bm5pbmcKIGFzIEdSVUJfQlVJTEQKCi0tLQogZ3J1Yi1jb3JlL2tlcm4vZW11L21pc2MuYyB8IDIg
KysKIDEgZmlsZSBjaGFuZ2VkLCAyIGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS9ncnViLWNv
cmUva2Vybi9lbXUvbWlzYy5jIGIvZ3J1Yi1jb3JlL2tlcm4vZW11L21pc2MuYwppbmRleCA3NjY2
MTMzN2YuLjY1ZGI3OWJhYSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2tlcm4vZW11L21pc2MuYwor
KysgYi9ncnViLWNvcmUva2Vybi9lbXUvbWlzYy5jCkBAIC0xNiw3ICsxNiw5IEBACiAgKiAgYWxv
bmcgd2l0aCBHUlVCLiAgSWYgbm90LCBzZWUgPGh0dHA6Ly93d3cuZ251Lm9yZy9saWNlbnNlcy8+
LgogICovCiAKKyNpZm5kZWYgR1JVQl9CVUlMRAogI2luY2x1ZGUgPGNvbmZpZy11dGlsLmg+Cisj
ZW5kaWYKICNpbmNsdWRlIDxjb25maWcuaD4KIAogI2luY2x1ZGUgPGVycm5vLmg+Ci0tIAoyLjEx
LjAKCg==
--0000000000001a753d0584b16556--

