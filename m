Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1et9rV-0004AL-H1
	for mharc-grub-devel@gnu.org; Tue, 06 Mar 2018 05:30:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40928)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <yannik@sembritzki.me>) id 1et9rS-00048h-S2
	for grub-devel@gnu.org; Tue, 06 Mar 2018 05:30:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <yannik@sembritzki.me>) id 1et9rN-0005LB-0p
	for grub-devel@gnu.org; Tue, 06 Mar 2018 05:30:22 -0500
Received: from mail.sembritzki.me ([5.45.101.249]:49228)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <yannik@sembritzki.me>)
	id 1et9rM-0005KW-Mb
	for grub-devel@gnu.org; Tue, 06 Mar 2018 05:30:16 -0500
Received: from [192.168.1.22] (ip1f12f21d.dynamic.kabel-deutschland.de
	[31.18.242.29])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mail.sembritzki.me (Postfix) with ESMTPSA id 90D5B9E940
	for <grub-devel@gnu.org>; Tue,  6 Mar 2018 11:30:14 +0100 (CET)
To: grub-devel@gnu.org
From: Yannik Sembritzki <yannik@sembritzki.me>
Subject: Support for detached LUKS header
Message-ID: <74a4eb55-9771-05bd-2859-e2e83f704dc2@sembritzki.me>
Date: Tue, 6 Mar 2018 11:30:14 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.6.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: de-DE
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 5.45.101.249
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
X-List-Received-Date: Tue, 06 Mar 2018 10:30:24 -0000

Hello,

unfortunately, the patches for cryptomount

=C2=A0=C2=A0=C2=A0 0001-Cryptomount-support-LUKS-detached-header.patch
=C2=A0=C2=A0=C2=A0 0002-Cryptomount-support-key-files.patch
=C2=A0=C2=A0=C2=A0 0003-Cryptomount-luks-allow-multiple-passphrase-attemp=
ts.patch
=C2=A0=C2=A0=C2=A0 0004-Cryptomount-support-plain-dm-crypt.patch
=C2=A0=C2=A0=C2=A0 0005-Cryptomount-support-for-hyphens-in-UUID.patch

which were submitted to grub-devel in 2015 (see
https://lists.gnu.org/archive/html/grub-devel/2015-06/msg00109.html) and
were again discussed on the grub-help mailing list last year, with the
result of revisiting after the next release, have still not been merged.

The author of these patches has provided a summary page about the
patches here: http://grub.johnlane.ie/

I would personally advocate for merging these patches, as I see immense
use in them. To provide plausible deniability in a crypto setup,
detached luks headers are very much required.

Could anyone give their approval for merging?

Best regards
Yannik


