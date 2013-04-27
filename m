Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UW03p-00033r-0d
	for mharc-grub-devel@gnu.org; Sat, 27 Apr 2013 04:00:45 -0400
Received: from eggs.gnu.org ([208.118.235.92]:43807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UW03l-00032N-Po
	for grub-devel@gnu.org; Sat, 27 Apr 2013 04:00:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UW03k-0001Bn-Hi
	for grub-devel@gnu.org; Sat, 27 Apr 2013 04:00:41 -0400
Received: from mail-la0-x22d.google.com ([2a00:1450:4010:c03::22d]:61984)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UW03k-0001Bg-AL
	for grub-devel@gnu.org; Sat, 27 Apr 2013 04:00:40 -0400
Received: by mail-la0-f45.google.com with SMTP id el20so1234976lab.4
	for <grub-devel@gnu.org>; Sat, 27 Apr 2013 01:00:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=U9mi0WVE6NbvITSW0I48PQuuypJzFP3nuj0/t5XmB/E=;
	b=xJ/8zq7py/diSOF3Qy3W6472hFW9FGGm2ea9nLgECpYpeHfGGIlVFk1xT6vMdRcm+y
	D4/+vg8d8R1LJgqGGkZqopu+V1V3fPLmIciyy/lxYcNkKDrV8hzgUuqTUF3RxPAGI/8l
	nbkxB9Zt1EF5Stz2fM5EosAjHMCq08r9lhDdex1m6ziGRDBe5v/oo3mqazP4SHKgN4Nn
	BKx7XGK+58DbQSJ+qBP4mlalfNTVpUWMRShlRAozLfCpjl20iFByQTjj/fNv0Jsm4nJ9
	1lSI/lO7x7WVAE2kRSBTE/D7ualu3P8S7M3BU3EPqgeueBkpWB53IyeXthoBX8e75gya
	iWjQ==
X-Received: by 10.152.3.167 with SMTP id d7mr7931230lad.53.1367049638651;
	Sat, 27 Apr 2013 01:00:38 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPSA id c5sm370946lba.1.2013.04.27.01.00.37
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Sat, 27 Apr 2013 01:00:37 -0700 (PDT)
Date: Sat, 27 Apr 2013 12:00:36 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Incomplete sentence in the latest documentation (Output terminal)?
Message-ID: <20130427120036.7e27d472@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c03::22d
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
X-List-Received-Date: Sat, 27 Apr 2013 08:00:42 -0000

The latest doc contains:

If fonts contain all
required characters then bidirectional text, cursive variants and combining
marks other than enclosing, half (e.g. left half tilde or combining overline)
and double ones.

This sentence looks incomplete. Probably it is missing final "are
supported"?

