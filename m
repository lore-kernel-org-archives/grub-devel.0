Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1idItE-0001GH-0y
	for mharc-grub-devel@gnu.org; Fri, 06 Dec 2019 14:03:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39771)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pryorm09@gmail.com>) id 1idIt7-0001Dd-D2
 for grub-devel@gnu.org; Fri, 06 Dec 2019 14:03:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pryorm09@gmail.com>) id 1idIt5-0002EQ-2p
 for grub-devel@gnu.org; Fri, 06 Dec 2019 14:03:37 -0500
Received: from mail-io1-xd34.google.com ([2607:f8b0:4864:20::d34]:46297)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <pryorm09@gmail.com>) id 1idIt4-00029i-PA
 for grub-devel@gnu.org; Fri, 06 Dec 2019 14:03:34 -0500
Received: by mail-io1-xd34.google.com with SMTP id i11so8319822iol.13
 for <grub-devel@gnu.org>; Fri, 06 Dec 2019 11:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to:cc;
 bh=eXYC8eiIjCudKyL5Kwa7DzM/03cVBtNxlLhzDnw4xOs=;
 b=ZjxQzeBwd7L3lcxjg8R3UIv+5K3yUIoye5zvXrN0DS5o9zl3onxkziw+7olY2Y2C/c
 Ifcq7DyL6ILdC5DMiOe9DTWUHxKOjhjH2bFbiR8sGSHOhjKJc0TuILGTmx/y5g5+vkez
 ozDbju6k9vFfr+54BU2gQuUueYHhCIhlOmiqjjch9q06B4cmaGt0q98GW9J16WgiEynu
 xW09T20lkzYAZsw21LQkdny+ffqNd4NnRN1849BPyPQW7PEUzQ46xTQSaeBuwFa+EP0Z
 0342+y2TZijNLGWXtdCPBZmO4WiBJKV6QLjTtzLbkbL5n6eMOjwhlD+iVGpR5/cQw89e
 /e2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to:cc;
 bh=eXYC8eiIjCudKyL5Kwa7DzM/03cVBtNxlLhzDnw4xOs=;
 b=ilGl2a6ekQ6cW57yzenwu4AFXFuv0IVKnkIezjON3MpZtE+vDRd96VkeaOZ0P8HJl1
 C4685gznHkVcGI4XhNCC6PwQr9tG9QY383NZ83PSJOdlFNIgSxbGCAirrjC1vULve2YF
 wocw0SIKjKEpiGqJxwepCESz7BvrsKr5IRwgdmzc0B3cISJDAdayxsMuY6X1zyyzITU4
 3S2fnPfr7IpFTyRGJmxFvP6uN+WV88WHdHXy23LzHLN6gE0Adcntx9KveU0F6JURUJ38
 SfrTHi7QAefTi8OZ+X2xb3oIwkdzGVAAtX2Sic3wX3Rjr2xZEk97ZtFXXK8pvqJA10Np
 6byg==
X-Gm-Message-State: APjAAAUR9oXxylg3nMHpLY2B4ogdFTeNab/LqFBLLfQDLX4TiOpOZJR/
 0V6Sz1c3K9zR2wj/YJZ8ns3tbvg7pspfws9WGZoWDw==
X-Google-Smtp-Source: APXvYqzR15ikAeXpSj/jWh20WQq3+xAu23wWv9voHhNItKILLvDK97jmCsWPvYPvddZ0uhyd915N34MBEJI0IU7xS30=
X-Received: by 2002:a02:13c2:: with SMTP id 185mr8785823jaz.0.1575659013156;
 Fri, 06 Dec 2019 11:03:33 -0800 (PST)
MIME-Version: 1.0
Received: by 2002:a05:6638:41d:0:0:0:0 with HTTP; Fri, 6 Dec 2019 11:03:32
 -0800 (PST)
From: Pry Mar <pryorm09@gmail.com>
Date: Fri, 6 Dec 2019 11:03:32 -0800
Message-ID: <CAHnBbQ9X=8-ay=1Ymymqnn77c5P6kSbBKjkEdsz1xzO06y5B3g@mail.gmail.com>
Subject: feature request: please support direct kernel boot of recent ubuntu
 kernel, compressed with LZ4
To: grub-devel <grub-devel@gnu.org>
Cc: cjwatson@debian.org, phcoder@gmail.com
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::d34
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
X-List-Received-Date: Fri, 06 Dec 2019 19:03:39 -0000

hello,

Looking in tree: grub-core/io

there is support for various compression types, except for LZ4.

I would like to script a pvgrub2 kernel for x86_64-xen and
i386-xen_pvh modules that can direct kernel boot the latest Ubuntu
kernels. I believe that new LZ4 support is needed in grub-core/io to
do this.

It seems that Ubuntu has used LZ4 compression without any
consideration for these changes in grub2. I have checked here too:

https://salsa.debian.org/grub-team

Since grub2 development is shared between both platforms: Debian & Ubuntu.

cheers,
PryMar56
  ##xen-packaging Freenode IRC

