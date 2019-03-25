Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8RRZ-0008NF-J4
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 11:23:21 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53640)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RRX-0008Ml-5W
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:23:20 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8RRW-0007EU-44
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:23:19 -0400
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d]:45600)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8RRV-0007Du-Sg
	for grub-devel@gnu.org; Mon, 25 Mar 2019 11:23:18 -0400
Received: by mail-ed1-x52d.google.com with SMTP id m16so7869146edd.12
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 08:23:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=coU/W9YUF796UvRodSrafPo0jj8T/JbbL4+XBN56Yrg=;
	b=MKU844w3y0iQxfDL0Qv1xqZMESG0Rs+tSV376cw3Zx0z9uexzRj6QfWX+nXW3Vj3gW
	UNbaYXr5iVeW583edDPjj3Os6q2+abKh7YOavWe8YaknYvVy/KGmLeRaJnq4NQvYEf11
	S/9daJxOkIZlDflg/LVbZoFUPYIfnm4fzbCelg5a6SreqI5XcriQqIFXPeAp143A3Z/4
	r6LjqTXLxmLR1IqUgn98BQgk8efFZfMUVQgyCTnkWMY7UHMWzLZQcRoST+G/ks/Ho93t
	uFg0IiZXZ4BqCTJPjGOlCpRyya90259NeajjJDzZ+N5baQCG0dn96t9Vs1UDi0BkFwon
	2O0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=coU/W9YUF796UvRodSrafPo0jj8T/JbbL4+XBN56Yrg=;
	b=mO3qi/YPoXM86iZB9fx+sbs41tviycyFdFzGJbl730qRh2DJ1Dk7eepsSc7En9WJ/6
	nqpE+1jAqabBrXskQvLxdhYvfJj+u3WS1PhCs88Cf1SRYFrAuvl0CR0c60OjaSu8nrRf
	L7C2IvI6QRkocJiqipDx0SZ7vj9yda8nKrpo2aExDaMkA6rbxiLRQoBcXdir47TFMUJI
	GrtPMUZ8X+WsVqlgh4ET7RKE9n92hcYHgP0aLFjeoWjUkbudsqiAnPfDoagC7vQqIn/p
	GAuI1SV4FniTIBrrsGffWPe91RW1Kt6mbW5exdWayB0JhYiv82qWM4qhSgeISF7qnFzA
	6bAA==
X-Gm-Message-State: APjAAAVZZShy6NgfAzvfq0GR03buVwFWu3IyZpbF9D1jl/CSjmqd5i9n
	cnukS++2GGuwhhOqUhREW5r9T1cNHr32b9X17L39Spylhs4=
X-Google-Smtp-Source: APXvYqzb0OmuFydcNMIPfBa53RVg5TiW/BBjg48EQbbcTS+8vsP5HeI/eB5S0F8zkWt4dKk1bY8LHfmuGLgAAFo9FPk=
X-Received: by 2002:a17:906:2781:: with SMTP id
	j1mr14581597ejc.238.1553527396094; 
	Mon, 25 Mar 2019 08:23:16 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Mar 2019 16:23:05 +0100
Message-ID: <CAEaD8JPM0qev-C0QuosBDAzE0yswOY3W6Ekd21g5ayskqfP0_w@mail.gmail.com>
Subject: [PATCH v2] POTFILES: Don't include gnulib in grub.pot
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52d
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
X-List-Received-Date: Mon, 25 Mar 2019 15:23:20 -0000

From 25923d90b80709b11969cd56baddd8e898d7b9b5 Mon Sep 17 00:00:00 2001
From: Vladimir Serbinenko <phcoder@gmail.com>
Date: Fri, 22 Mar 2019 16:06:18 +0100
Subject: [PATCH] POTFILES: Don't include gnulib in grub.pot

They're translated as a separate project, so we
don't want to submit them again.

Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
---
 autogen.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/autogen.sh b/autogen.sh
index d9df5f9be..ef43270fc 100755
--- a/autogen.sh
+++ b/autogen.sh
@@ -13,7 +13,7 @@ fi
 export LC_COLLATE=C
 unset LC_ALL

-find . -iname '*.[ch]' ! -ipath './grub-core/lib/libgcrypt-grub/*' !
-ipath './build-aux/*' ! -ipath './grub-core/lib/libgcrypt/src/misc.c'
! -ipath './grub-core/lib/libgcrypt/src/global.c' ! -ipath
'./grub-core/lib/libgcrypt/src/secmem.c'  ! -ipath
'./util/grub-gen-widthspec.c' ! -ipath './util/grub-gen-asciih.c'
|sort > po/POTFILES.in
+find . -iname '*.[ch]' ! -ipath './grub-core/lib/libgcrypt-grub/*' !
-ipath './build-aux/*' ! -ipath './grub-core/lib/libgcrypt/src/misc.c'
! -ipath './grub-core/lib/libgcrypt/src/global.c' ! -ipath
'./grub-core/lib/libgcrypt/src/secmem.c'  ! -ipath
'./util/grub-gen-widthspec.c' ! -ipath './util/grub-gen-asciih.c' !
-ipath './gnulib/*' ! -iname './grub-core/lib/gnulib/*' |sort >
po/POTFILES.in
 find util -iname '*.in' ! -name Makefile.in  |sort > po/POTFILES-shell.in

 echo "Importing unicode..."
-- 
2.11.0


-- 
Regards
Vladimir 'phcoder' Serbinenko

