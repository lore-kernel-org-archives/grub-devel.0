Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dUBxn-0007r8-Ke
	for mharc-grub-devel@gnu.org; Sun, 09 Jul 2017 09:09:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47370)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sat4ever007@gmail.com>) id 1dU9YA-0003Nj-4f
	for grub-devel@gnu.org; Sun, 09 Jul 2017 06:34:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sat4ever007@gmail.com>) id 1dU9Y7-0001Of-2l
	for grub-devel@gnu.org; Sun, 09 Jul 2017 06:34:50 -0400
Received: from mail-pf0-f172.google.com ([209.85.192.172]:35650)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sat4ever007@gmail.com>)
	id 1dU9Y6-0001Nt-T7
	for grub-devel@gnu.org; Sun, 09 Jul 2017 06:34:47 -0400
Received: by mail-pf0-f172.google.com with SMTP id c73so36427233pfk.2
	for <grub-devel@gnu.org>; Sun, 09 Jul 2017 03:34:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=VxZrAMqYra8j4jd+CfTI0RQ6o4V+SO3p4wTOWNqZQiA=;
	b=o2E3xlwEg4iNX2/UAbBpOVhWT6yht7VasULFrLdbBwF/znfDD/Os3imM8tGr6e8ypH
	EO1zG+RybnS6YcTdyy+8QsppJNsC2qlWa0VgIDFOs30dkXaLOAlQXQ/ZxlOqZnO4LAvN
	NCIHL08NvMWSjub6nrWavHwdrk7WLX7u//vp/SvrQ6RYm6MQIbbI/G01dEcCzaeltKjT
	Xb5ioFUvk9WFnq0fbOGHf1Us7gHBBscOBVJrj7HR+C6AARhzTwkbEzfdV3seNtn1AnkV
	9mBmEs5x+dJLON5MzbqfHpse/Di+lKmqFrhXTSEwLKKjrcPq3rA1RyGNXQP5h8vZBcpG
	d80g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=VxZrAMqYra8j4jd+CfTI0RQ6o4V+SO3p4wTOWNqZQiA=;
	b=pLTLtTSu5i4rlFjC+0WgYripvNG1VusHQNAfegprSJU3e0xrfJE+Q0Jv/H3LE84IPH
	SVvG90O60NP/uN0ye/WqoRNb2O+oL8w8Z0SyaOpZiXyd47ugNnV2NrypIAnXb0ycu60i
	FaI/RJ45WVei5ArxlGcgWQ7efYHDCoYGSamgWK+xA25mlIw9uNYWHOBWGVAeBaQAnR9T
	11ESJxn5YaOUUlstSaakLi4hjHhkJLcRqIVKwdAJyRyALyLnxJKgugc8i/KS7VZCCqb1
	WqGeo3P8MKU3XfmsHx8VA/4AurNABjlEdcW0s7IpwSnNVZsjuJrN26fK/eo4EeWbb1Wn
	DrDA==
X-Gm-Message-State: AIVw113+bF1j0ots9DAMKL5E4a+spgZeqFDwAD3Mu0+dlsPmDNe7UDMj
	SKb4CTgO9V358LVmWynSVQjYFEPM4MI3AEk=
X-Received: by 10.99.233.83 with SMTP id q19mr9573089pgj.205.1499596424088;
	Sun, 09 Jul 2017 03:33:44 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.100.182.172 with HTTP; Sun, 9 Jul 2017 03:33:43 -0700 (PDT)
From: Satish <sat4ever007@gmail.com>
Date: Sun, 9 Jul 2017 16:03:43 +0530
Message-ID: <CAHRUxz6Wd7aGtMMzSfsNkdZK7BJZ-_Vigt3uRcE57QqHGs_OrQ@mail.gmail.com>
Subject: [PATCH] grub-core/normal/crypto.c: fix use after free
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.192.172
X-Mailman-Approved-At: Sun, 09 Jul 2017 09:09:26 -0400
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
X-List-Received-Date: Sun, 09 Jul 2017 10:34:51 -0000

This fixes the Savannah bug https://savannah.gnu.org/bugs/?51150
---
 grub-core/normal/crypto.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/normal/crypto.c b/grub-core/normal/crypto.c
index 2bfd67c..e6d345f 100644
--- a/grub-core/normal/crypto.c
+++ b/grub-core/normal/crypto.c
@@ -147,8 +147,8 @@ read_crypto_list (const char *prefix)
       if (! cur->modname)
  {
   grub_errno = GRUB_ERR_NONE;
-  grub_free (cur);
   grub_free (cur->name);
+  grub_free (cur);
   continue;
  }
       cur->next = crypto_specs;
-- 
2.9.4

