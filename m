Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1faiFp-0007Sv-CK
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2018 09:55:33 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56872)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sleekmason@gmail.com>) id 1fahu7-0000cY-A3
	for grub-devel@gnu.org; Wed, 04 Jul 2018 09:33:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sleekmason@gmail.com>) id 1fahu6-0006tG-Fq
	for grub-devel@gnu.org; Wed, 04 Jul 2018 09:33:07 -0400
Received: from mail-oi0-x230.google.com ([2607:f8b0:4003:c06::230]:44818)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <sleekmason@gmail.com>)
	id 1fahu6-0006sy-AX
	for grub-devel@gnu.org; Wed, 04 Jul 2018 09:33:06 -0400
Received: by mail-oi0-x230.google.com with SMTP id s198-v6so10729499oih.11
	for <grub-devel@gnu.org>; Wed, 04 Jul 2018 06:33:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=date:from:to:subject:message-id:mime-version
	:content-transfer-encoding;
	bh=NqbP+lkqcHmSMlwnNVPFQvPSB9qP6GpPi0XRyYuEnjM=;
	b=QJOJwq8WKeTYXexSdDQ/2MkMUmsPycg1jOAPsxbxRf+b+lPBGe3FrPQXbAjSZZJUsE
	IkqJVh53TdtOfrDlFiXwNO6gg4VXbKoeg7T4p92lqtfIhLedzECncbQj44KUKQ2kAz2n
	rvYEP6/U0cGKufKWKUx+lMLK0BeZJl4p1bWV+8Nmb3JMpMZ5rMv0kkqxjxnymGitiO9c
	3rrw9mk16lK838dWNMTh6L01V2mxteyzM9CDACHWn+ubGPralTbszEpnMea8/tJG2hWe
	n+n5Gjfp5LpJzU6dEIMvyONkRfXjXA5jZjPCoI/Yvj0QZHxyeLBhZllA7+i+DEtCX5UX
	Ow7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:subject:message-id:mime-version
	:content-transfer-encoding;
	bh=NqbP+lkqcHmSMlwnNVPFQvPSB9qP6GpPi0XRyYuEnjM=;
	b=JE09zrbLJipzPCmm+i5CssJfd69b9FDQSQqvQRQs/MgVQj5MyUVb38Ib/MU/f9gk5O
	LIXxdenrRq0xY1VlHfN7pG8A3uhNCe8iwsyIX0LYh3xxjVUu4Y0/jeTOpMw6wZ79C8rJ
	I7LwXDxeChtody31WJ5pQv9lflHv+9G0n7BTt2m17Q3lgdmVA4OMJjJQrAKzSV3J9ffN
	uzxQmxI8JRkbisJ5X6W3W+M2wm6oVa1rMJnRgGA1/a4Gb3gYqQPnmVQqMsXhqelzUGml
	LC7EY4sKFX8e3qvUqnIRN6XwrzEoGgI0H3FyQlb5V1VJXMFkJgcw20h8RYo/UhOA43Qh
	zYbQ==
X-Gm-Message-State: APt69E3yRZYzIZh5oDdY4vlgPOCSByfYwgJWRBEce+0gaF1pwZn18zBn
	FOjH0iATIBS9scZoH6h0w80Tow==
X-Google-Smtp-Source: AAOMgpe/OjHpxWHWlJ67NdbBAb+EyborTrAaXwgVSGN4+eyBLkAaP1mwfL4tv8ZOMnZU6KYnwEdabQ==
X-Received: by 2002:aca:b702:: with SMTP id h2-v6mr2226660oif.66.1530711185395;
	Wed, 04 Jul 2018 06:33:05 -0700 (PDT)
Received: from ai.ai.net ([2602:30a:2c27:4a60:75d0:6ec9:dabe:900])
	by smtp.gmail.com with ESMTPSA id
	i17-v6sm3142440otc.29.2018.07.04.06.33.04 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 04 Jul 2018 06:33:05 -0700 (PDT)
Date: Wed, 4 Jul 2018 08:33:00 -0500
From: David Wyckoff <sleekmason@gmail.com>
To: grub-devel@gnu.org
Subject: Where does grub receive initial screen settings?
Message-ID: <20180704083300.6ee67fd0@ai.ai.net>
X-Mailer: Claws Mail 3.14.1 (GTK+ 2.24.31; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::230
X-Mailman-Approved-At: Wed, 04 Jul 2018 09:55:32 -0400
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
X-List-Received-Date: Wed, 04 Jul 2018 13:33:08 -0000

Good day and howdy,

I am interested in knowing how grub gets its initial screen size.  
The example:

insert live cd (et al)
install distro
install grub to mbr   ---  

 Does grub get it's initial framebuffer/screen settings from the
 running kernel during install? and from which kernel process/file does
 this information come? 
                              Thank you for your time and
                              consideration, David Wyckoff,  aka
                              sleekmason

