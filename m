Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8UTh-0002DG-9x
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 14:37:45 -0400
Received: from eggs.gnu.org ([209.51.188.92]:38054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h8UTf-0002Cw-I3
	for grub-devel@gnu.org; Mon, 25 Mar 2019 14:37:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1h8UTe-0002IZ-M0
	for grub-devel@gnu.org; Mon, 25 Mar 2019 14:37:43 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:34954)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jesusdf@gmail.com>) id 1h8UTe-0002Hc-EQ
	for grub-devel@gnu.org; Mon, 25 Mar 2019 14:37:42 -0400
Received: by mail-wr1-x443.google.com with SMTP id w1so11439912wrp.2
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 11:37:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=Yodrr/DcvsIupYr9oIVGqzNOQWGsrBeB4ra34zD3O8o=;
	b=n/jJeFZOgcQamh51SD1SgJuAA/6RlEMSXtm780Y79dtLtvYsym3kt2CBhJiq1IAfxx
	0NO63HTAyGWlgoW/kYuEAW7UCDI5z4bb7Ss6JJRFvqImuvpUXkmtumcODc9ZSxyxnpgM
	AqKo/bAtASaeZaZkF4vuJ9HhYDoCGIEKhiJFYkvl73QMwyFMcqSX3Ew74anahJdhUfjA
	z9s/GTXP6sl8ARBtzWZir/YYvsAH1tZYIXTLyHq7jAj9TvzU9JMlFke5a1ZFFO2DO5gv
	vRE+bmXM+k18ipmWWSdxI9yjAV1CSWicfLADicKVT6pV6cjgYD3Vk7OkFz3q4GJJAlON
	pMUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
	:content-transfer-encoding;
	bh=Yodrr/DcvsIupYr9oIVGqzNOQWGsrBeB4ra34zD3O8o=;
	b=RUOhuT7BnenkPrAkWdbn3LKMaioiDc6JTQKGraf+HmBc1I4x9wRWg5ss2ZsBQxSEaj
	ZMR7AChn3fHnukZz1UMe50sNWiLyCT5mpgcz20EV7gYWGoSOO0oDbXWyGzgONjfda2gA
	TQpOkJuR3/4MpIkVKjyFlzS+XEE5AqUmjiRvxMolsUmsX0N9UMQoavs9TMS4X7uUOIMF
	Al5oG3SzHWkQQQYjLrTt7ZtIVvoT4YHQmdW+udp1MQbeyiheXF7Vy/KpFP8cAG5DjbnH
	dL96I60ZXLLX+mrbJZnHLXKGwEPny43kkhBrP3tPWXDpskplaKiJoxgnbixfCFq6Nfqk
	ShAg==
X-Gm-Message-State: APjAAAVwUBKEnNSXSKPVlqH/lH98rX4SxNSlwcld67+xJg9Sy/yPf003
	JFkbOJ5HpcwHtXNBSz+7OlLqzg+i
X-Google-Smtp-Source: APXvYqwRv9kyZbzUlqh6o8Ijjcxknwq2byVIgikEUbJog/C8CYaoM84Doqi7N9iPlD0lQpo+miFB5Q==
X-Received: by 2002:adf:ec11:: with SMTP id x17mr16164046wrn.120.1553539059530;
	Mon, 25 Mar 2019 11:37:39 -0700 (PDT)
Received: from izanagi.home.vikt0ry.com
	(112.red-81-47-147.staticip.rima-tde.net. [81.47.147.112])
	by smtp.gmail.com with ESMTPSA id
	g19sm3752234wmh.17.2019.03.25.11.37.38
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 25 Mar 2019 11:37:38 -0700 (PDT)
From: =?UTF-8?q?Jes=C3=BAs=20Di=C3=A9guez=20Fern=C3=A1ndez?=
	<jesusdf@gmail.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Jes=C3=BAs=20Di=C3=A9guez=20Fern=C3=A1ndez?= <jesusdf@gmail.com>
Subject: [PATCH v2] msr: Rearrange return values.
Date: Mon, 25 Mar 2019 19:37:29 +0100
Message-Id: <20190325183729.14884-1-jesusdf@gmail.com>
X-Mailer: git-send-email 2.17.1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::443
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
X-List-Received-Date: Mon, 25 Mar 2019 18:37:44 -0000

Rearrange return values in the function declaration of rdmsr.h and wrmsr.h.

Signed-off-by: Jesús Diéguez Fernández <jesusdf@gmail.com>
---
 include/grub/i386/rdmsr.h | 3 ++-
 include/grub/i386/wrmsr.h | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/include/grub/i386/rdmsr.h b/include/grub/i386/rdmsr.h
index bddb7bbbb..67944aab6 100644
--- a/include/grub/i386/rdmsr.h
+++ b/include/grub/i386/rdmsr.h
@@ -24,7 +24,8 @@
  *       Accessing a reserved or unimplemented MSR address results in a GP#.
  */
 
-extern inline grub_uint64_t grub_msr_read (grub_uint32_t msr_id)
+inline grub_uint64_t
+grub_msr_read (grub_uint32_t msr_id)
 {
   grub_uint32_t low, high;
 
diff --git a/include/grub/i386/wrmsr.h b/include/grub/i386/wrmsr.h
index e14d7807f..a61e4af4c 100644
--- a/include/grub/i386/wrmsr.h
+++ b/include/grub/i386/wrmsr.h
@@ -24,7 +24,8 @@
  *       Accessing a reserved or unimplemented MSR address results in a GP#.
  */
 
-extern inline void grub_msr_write(grub_uint32_t msr_id, grub_uint64_t msr_value)
+inline void
+grub_msr_write (grub_uint32_t msr_id, grub_uint64_t msr_value)
 {
   grub_uint32_t low = msr_value, high = msr_value >> 32;
 
-- 
2.17.1


