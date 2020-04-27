Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jT5jn-0003My-RY
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 11:32:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38440)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jT5jm-0003Ki-4i
 for grub-devel@gnu.org; Mon, 27 Apr 2020 11:32:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jT5jl-0007C0-GY
 for grub-devel@gnu.org; Mon, 27 Apr 2020 11:32:01 -0400
Received: from mail-ej1-x643.google.com ([2a00:1450:4864:20::643]:45770)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jT5jk-0007Bg-Vy
 for grub-devel@gnu.org; Mon, 27 Apr 2020 11:32:01 -0400
Received: by mail-ej1-x643.google.com with SMTP id rh22so14442548ejb.12
 for <grub-devel@gnu.org>; Mon, 27 Apr 2020 08:32:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=8aKC5GDKENzAFSAwYXiblXLZvL8klEKgP337sVXPQj8=;
 b=AfYuKHMKZitJskAYYe7yBEfbyinP71Auo0jh36mOheuwxC3pS7W9K4irHjMtg3kqKr
 ZoEq2evEA+i4yuILlmpZhbIjcx/fqqffHLYqY5WWGQEva72xcifmuMB0owGy0WwaLwOM
 bLYzT40RFjergXdK9mpTpVFvxfS9b2O9D+N9e6txm7X1LN03trSaz7hrNrcNT1DjHG6K
 yapwf/CX7VC3nIVZXmX/7ChwEVJCAuDv9iRbW7ed2hI147mzcfC+sNgxaLAHZu0zuytV
 7E7/0Rr43JTaJk9LIV/P7/I+EMsNAdQoimicn8EL1sBwOuGgWHxp9NQtVmOCboKEIQcV
 6Eow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=8aKC5GDKENzAFSAwYXiblXLZvL8klEKgP337sVXPQj8=;
 b=ANrUMHQUWW3h1TqwJ5Z+G/aOdM92sJ9KXOAGPx452t8NBhdqOAOEHKpHqiHFMfeNGS
 3sSeLFqLkO5snsk0spfCX+280+dw8xH7/NDN890P52GHBMIluxTDTLo1F7P20obE7f8q
 XXl1s3QAiN2RZ4QQXTB0zUe6h4rTIh0alNIKmT4BTgK/87XNqMikN5wUyvHUknCQeeaB
 g6U8MVnW9X8rmf7eQnftBkA1/PDCzNJhZ2X/yUPJaECdKfyzTu3cJ1k9Jyp9ui75yb/Z
 6lig083e6S1GvOySd1uBsuOn0hdLSxefmNaR+ZFDtVGgfa+hCkJjtbrbRTcokPrZALbq
 yyyQ==
X-Gm-Message-State: AGi0PuaKeG4G+Flt4+OpI1iniZ1sr1WQh+TVcz/9DATnV/wC+vYzDh6w
 GPltVZTyVsRTFEfjrBxA8EZOeZXT26QC0K/11oOWTuxoPAo=
X-Google-Smtp-Source: APiQypKlZVseR7ypi0GVgbTRN4S4PaR4c8FpPwN6SFv72aI+sjnXHvr2AVdpDXpkx/1ExD+vNbGQlj9i4ll+OLCFez0=
X-Received: by 2002:a17:906:459:: with SMTP id
 e25mr20694069eja.379.1588001518195; 
 Mon, 27 Apr 2020 08:31:58 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Apr 2020 17:31:46 +0200
Message-ID: <CAEaD8JO4n+6PrzACmtd=H4mFgWCg8t1NWoYa34+nsHdcW+U7ag@mail.gmail.com>
Subject: [PATCH] mips/cache: Add missing nop's in delay slots
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::643;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x643.google.com
X-detected-operating-system: by eggs.gnu.org: Error: [-] PROGRAM ABORT :
 Malformed IPv6 address (bad octet value).
 Location : parse_addr6(), p0f-client.c:67
X-Received-From: 2a00:1450:4864:20::643
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Apr 2020 15:32:02 -0000

Lack of them causes random instructions to be  executed before the
jump really happens.

Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
---
 grub-core/kern/mips/cache.S | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/kern/mips/cache.S b/grub-core/kern/mips/cache.S
index fa6897e14..fa331eca1 100644
--- a/grub-core/kern/mips/cache.S
+++ b/grub-core/kern/mips/cache.S
@@ -7,6 +7,7 @@
 FUNCTION (grub_arch_sync_caches)
 #include "cache_flush.S"
  j $ra
+ nop

 FUNCTION (grub_arch_sync_dma_caches)
  move $t2, $a0
@@ -66,3 +67,4 @@ FUNCTION (grub_arch_sync_dma_caches)
  sync_op

  jr $ra
+ nop
-- 
2.20.1


-- 
Regards
Vladimir 'phcoder' Serbinenko

