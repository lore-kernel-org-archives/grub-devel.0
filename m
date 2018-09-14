Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g0bhH-0006ih-5B
	for mharc-grub-devel@gnu.org; Thu, 13 Sep 2018 20:10:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58076)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <micah.parrish@hpe.com>) id 1g0bhE-0006iB-SZ
	for grub-devel@gnu.org; Thu, 13 Sep 2018 20:10:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <micah.parrish@hpe.com>) id 1g0bh6-00078r-75
	for grub-devel@gnu.org; Thu, 13 Sep 2018 20:10:50 -0400
Received: from g4t3426.houston.hpe.com ([15.241.140.75]:15871)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <micah.parrish@hpe.com>)
	id 1g0bh5-00075g-U1
	for grub-devel@gnu.org; Thu, 13 Sep 2018 20:10:44 -0400
Received: from [0.0.0.0] (cce02cs4046-fa12-z.ams.hpecore.net [15.203.233.87])
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128
	bits)) (No client certificate requested)
	by g4t3426.houston.hpe.com (Postfix) with ESMTPS id DFC8954;
	Fri, 14 Sep 2018 00:10:39 +0000 (UTC)
To: grub-devel@gnu.org
From: Micah Parrish <micah.parrish@hpe.com>
Subject: efinet SNP issue affects iscsi boot
Cc: sriram-s@hpe.com
Message-ID: <75251d29-74e4-bb95-317d-bccea34e37fa@hpe.com>
Date: Thu, 13 Sep 2018 18:06:15 -0600
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.9.1
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 15.241.140.75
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
X-List-Received-Date: Fri, 14 Sep 2018 00:10:53 -0000

Hi, new subscriber here.=C2=A0 We have a problem with Grub 2 and its use =
of=20
SNP instead of MNP.=C2=A0 Our UEFI driver for a network card parses the=20
relevant DHCP options for iSCSI boot, generates an iBFT table, then gets=20
closed by Grub when it opens the SNP interface. The driver removes the=20
iBFT table as part of normal unload cleanup.=C2=A0 I think this should ha=
ppen=20
with the Tianocore UEFI reference driver as well.=C2=A0 The problem is of=
ten=20
masked or does not occur when there are multiple network ports enabled.=C2=
=A0=20
It occurs with several different vendors NICs.

Possible solutions I see:

1. Grub parses the DHCP options and creates its own iBFT.

2. Grub copies the already generated iBFT before destroying the interface=
.

3. Grub opens the network interface MNP instead of SNP.

Although I am a neophyte at grub and UEFI development, I would like to=20
start a discussion on possible solutions.=C2=A0 Has anyone else seen this=
?


Micah Parrish
micah.parrish@hpe.com
Linux OS Engineer
Hewlett-Packard Enterprise


