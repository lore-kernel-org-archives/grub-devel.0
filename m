Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XwutZ-0007AO-G9
	for mharc-grub-devel@gnu.org; Fri, 05 Dec 2014 10:34:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36338)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XwutO-0006zN-4n
	for grub-devel@gnu.org; Fri, 05 Dec 2014 10:34:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XwutF-0001MH-57
	for grub-devel@gnu.org; Fri, 05 Dec 2014 10:34:02 -0500
Received: from mail-lb0-x22c.google.com ([2a00:1450:4010:c04::22c]:60849)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1XwutE-0001M8-Rh
	for grub-devel@gnu.org; Fri, 05 Dec 2014 10:33:53 -0500
Received: by mail-lb0-f172.google.com with SMTP id u10so739617lbd.17
	for <grub-devel@gnu.org>; Fri, 05 Dec 2014 07:33:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:mime-version:content-type
	:content-transfer-encoding;
	bh=eXS0/CKZWG6JlpE4RCFyErDEyGXsyJvxvYGwR9cJZ3c=;
	b=RTQxQ7M4md+Bmdc4bMwNfR0Y1EGA9E2b/X+npgqam7ASnwT0y68MTX87hINjjP+p+H
	JUa9wzSKIKKXVYlqtoq2RU4O4A1MbenFvm2EKxml0Zik9IKDX3JSEPcU5X7UTkZARRNl
	am4IjXAonyChd6opN1pJJnpmCeSFggKwllgSDf6wB0cPlxygmbqNjReXtdlnXBAXqdNG
	lAx6OTa1vg36tCNehahXJc0WwFIFYwGSoWs2CiFzP74r1ZHCWF0UDYglq0dbxdW7sZJL
	6anBaOE+vLVylw40qqiNws0TEYxBg4TaAZB2vGls6NZF+JvHFv7xIffIlALvhkO3tS5w
	o92A==
X-Received: by 10.152.43.52 with SMTP id t20mr3584995lal.64.1417793631715;
	Fri, 05 Dec 2014 07:33:51 -0800 (PST)
Received: from opensuse.site (ppp91-76-15-25.pppoe.mtu-net.ru. [91.76.15.25])
	by mx.google.com with ESMTPSA id
	wn9sm6422389lbb.6.2014.12.05.07.33.50 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 05 Dec 2014 07:33:50 -0800 (PST)
Date: Fri, 5 Dec 2014 18:33:49 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: grub_func_test (video checksums tests)
Message-ID: <20141205183349.293657c0@opensuse.site>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.25; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22c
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
X-List-Received-Date: Fri, 05 Dec 2014 15:34:11 -0000

If I understand it correctly, it computes checksums of each frame on
gfxterm. But will not screen content depend on QEMU version, font
source used to create unifont and probably other? I.e. - how useful is
it to be included in distribution?

I ask because it fails for me and I'm not sure whether it's worth to
refresh checksums.h or simply ignore it. 

