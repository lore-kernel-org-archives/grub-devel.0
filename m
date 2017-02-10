Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cc3DC-0006ne-FG
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2017 23:53:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35107)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1cc3DA-0006nR-DD
	for grub-devel@gnu.org; Thu, 09 Feb 2017 23:53:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.dubbs@gmail.com>) id 1cc3D7-0000jN-Ct
	for grub-devel@gnu.org; Thu, 09 Feb 2017 23:53:32 -0500
Received: from mail-oi0-x230.google.com ([2607:f8b0:4003:c06::230]:36622)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bruce.dubbs@gmail.com>)
	id 1cc3D7-0000iV-8O
	for grub-devel@gnu.org; Thu, 09 Feb 2017 23:53:29 -0500
Received: by mail-oi0-x230.google.com with SMTP id u143so14785504oif.3
	for <grub-devel@gnu.org>; Thu, 09 Feb 2017 20:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:from:subject:message-id:date:user-agent:mime-version
	:content-transfer-encoding;
	bh=9noh6+0viO7E0B5gi23A5YfLDwzkDHEuxWb2HFM1h3k=;
	b=eg3hKL2TS2y6HhCYnU3HqfhwcJ/l8DVZn0/ARblaWgRRPJrlujF5tAuvBjiGGEXtJL
	ePHyfcA7wLQtNFUgi7TOZA/gFuQWyrpizDmmDgfRQ5wsK99s50LsBs/SXzksQ1IbUuxC
	32Oth3ckloekWyDM9ougAOfJ0IK70KYn1FDnaAHA/NWHXlyM0pw25MR8d26ljfjbjHc8
	5G4bpzUuw7AFn458knJEfhbtaDAQRU8vJ68eMXeRzqXJQ9/pqQTYemxmSG5fpYShN0RX
	oCJb8lIlYi1E7WWmt2OedyjqnIJEB3Ni969Uvk8jZvQnyyk6fH6I0kE+mQucVrD3W8qa
	epOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:from:subject:message-id:date:user-agent
	:mime-version:content-transfer-encoding;
	bh=9noh6+0viO7E0B5gi23A5YfLDwzkDHEuxWb2HFM1h3k=;
	b=Nf+BEh+ttqmHTMW3FEec5cmIsd/w3LU4q7zyzZpkqKAMwhBGHFEUG7BXPDe/SZ8aEK
	d6fGSygiuHYgnA2LVb8IOSkphfIIE0Fz/CbTdwdZmRL07e99+POLs8BceZTArWDOL2EW
	BSF/4baHSzC56u3UE1JoQceb+RYjfpqkRtxjSuaaXCOjnxDvfx18New3+Im/plPz3kEW
	z94BEt17tv6V7fylBeMRdlMcnDB0rVvWO5Hu6DNhgkdqF3/3RVK2JA4cx8T6FSj+6QoH
	wbnv6qeo9ZKrIVNxkasrZqUHF11mj6tzKLvTl1r16c5qAfl/Z6IUT4DUoVYn/RZ1tXin
	zCLQ==
X-Gm-Message-State: AMke39kfoGBmm54Lg7QFIYl1WjWrl1NsiUEUaC5mebverdYAwLJN7k4KFKrWHGzST53ucA==
X-Received: by 10.202.72.23 with SMTP id v23mr3881583oia.116.1486702406923;
	Thu, 09 Feb 2017 20:53:26 -0800 (PST)
Received: from [192.168.0.76] (cpe-70-123-244-133.satx.res.rr.com.
	[70.123.244.133])
	by smtp.gmail.com with ESMTPSA id e69sm385345ote.7.2017.02.09.20.53.26
	for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 09 Feb 2017 20:53:26 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
From: Bruce Dubbs <bruce.dubbs@gmail.com>
Subject: Grub 2.02
Message-ID: <589D4740.3040903@gmail.com>
Date: Thu, 9 Feb 2017 22:53:20 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:42.0) Gecko/20100101
	Firefox/42.0 SeaMonkey/2.39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::230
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
X-List-Received-Date: Fri, 10 Feb 2017 04:53:33 -0000

Is there an estimated time frame for the release of the stable 2.02 
version of grub?

The Linux From Scratch project is planning a new release around March 1st 
and would really like to update to a grub stable release.

   -- Bruce Dubbs
      linuxfromscratch.org

