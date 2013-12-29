Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vx8rR-0005Ek-Bl
	for mharc-grub-devel@gnu.org; Sun, 29 Dec 2013 00:24:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47051)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vx8rH-000542-QY
	for grub-devel@gnu.org; Sun, 29 Dec 2013 00:24:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vx8r9-0003pQ-D6
	for grub-devel@gnu.org; Sun, 29 Dec 2013 00:24:15 -0500
Received: from mail-lb0-x231.google.com ([2a00:1450:4010:c04::231]:63199)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vx8r9-0003pD-5w
	for grub-devel@gnu.org; Sun, 29 Dec 2013 00:24:07 -0500
Received: by mail-lb0-f177.google.com with SMTP id q8so4848818lbi.22
	for <grub-devel@gnu.org>; Sat, 28 Dec 2013 21:24:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:subject:from:to:date:in-reply-to:references:content-type
	:mime-version:content-transfer-encoding;
	bh=CFML8cr7YdsWk7G952F1Ns3JpF6GYziyyEWXMtrWLC0=;
	b=PWWPF7yNYMwbqpCGhSvp3bJDXO9BKIsR8uXFwaRaLa5eskL42TPbtD6lciLXR2KJZo
	53/JmmFThY0NqVgZmo4UZ9zunHcPBNDFG8jO1z55mBjSAkxaobsIPNijdKfoiQh3v9G7
	g4N8w9/fKVmmt/wEt/neTXYRU/EtrhcG4KY4cnQVLKrYba7Qq7QH+bcYaIvcJMktxVFt
	FQX0UjroKt9T3ld05bHb5yFseQffNjEZkbfPSYrmCMxdXMm/SH3bisbr/HoapInl+JNL
	xRETq1Zqqp2hUSrfRKRwWwqStWRo/jNAEskr5rHi5b4qs/jsY9k3fG88jcU29TCmu1Eq
	WEgw==
X-Received: by 10.153.6.34 with SMTP id cr2mr9202618lad.44.1388294645577;
	Sat, 28 Dec 2013 21:24:05 -0800 (PST)
Received: from [192.168.1.44] (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134]) by mx.google.com with ESMTPSA id
	n13sm24761302lbl.17.2013.12.28.21.24.04 for <grub-devel@gnu.org>
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 28 Dec 2013 21:24:04 -0800 (PST)
Message-ID: <1388294644.918.99.camel@opensuse.site>
Subject: Re: aarch64: relocation 0x105 is not implemented yet.
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Date: Sun, 29 Dec 2013 09:24:04 +0400
In-Reply-To: <CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
References: <1388171255.918.80.camel@opensuse.site> <52BF0657.806@gmail.com>
	<1388252883.918.88.camel@opensuse.site>
	<1388257239.918.92.camel@opensuse.site>
	<CAF7UmSxjGcM5EQ8emMAaoQ8f_Cb7Qrf51k5vkuQzAWS0Sj8qkg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.10.2 
Mime-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::231
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 29 Dec 2013 05:24:24 -0000

В Вс, 29/12/2013 в 01:55 +0000, Leif Lindholm пишет:
> It shouldn't, but difficult to say without knowing more details.
> Can you run the mkimage with -v and pinpoint the triggering module?
> 

This comes from .eh_frame section and fails for kernel.exec already. 

RELOCATION RECORDS FOR [.eh_frame]:
OFFSET           TYPE              VALUE 
000000000000001c R_AARCH64_PREL32  .text+0x0000000000009b70
0000000000000044 R_AARCH64_PREL32  .text+0x0000000000009b78

Also there are ABS32 relocations in various .debug_* sections but I
presume they are handled by --strip-unneeded.


