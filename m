Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ceHNQ-0006DG-T1
	for mharc-grub-devel@gnu.org; Thu, 16 Feb 2017 03:25:20 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Dennis.Wassenberg@secunet.com>) id 1ceHNO-0006CB-J1
	for grub-devel@gnu.org; Thu, 16 Feb 2017 03:25:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Dennis.Wassenberg@secunet.com>) id 1ceHNL-0004HU-FI
	for grub-devel@gnu.org; Thu, 16 Feb 2017 03:25:18 -0500
Received: from a.mx.secunet.com ([62.96.220.36]:33838)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Dennis.Wassenberg@secunet.com>)
	id 1ceHNL-0004Fg-8a
	for grub-devel@gnu.org; Thu, 16 Feb 2017 03:25:15 -0500
Received: from localhost (localhost [127.0.0.1])
	by a.mx.secunet.com (Postfix) with ESMTP id D8975206A7
	for <grub-devel@gnu.org>; Thu, 16 Feb 2017 09:25:06 +0100 (CET)
X-Virus-Scanned: by secunet
Received: from a.mx.secunet.com ([127.0.0.1])
	by localhost (a.mx.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 9mG-Php8-Rck for <grub-devel@gnu.org>;
	Thu, 16 Feb 2017 09:25:06 +0100 (CET)
Received: from mail-essen-01.secunet.de (204.40.53.10.in-addr.arpa
	[10.53.40.204])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by a.mx.secunet.com (Postfix) with ESMTPS id 5A61B206B2
	for <grub-devel@gnu.org>; Thu, 16 Feb 2017 09:24:56 +0100 (CET)
Received: from [10.182.7.39] (10.182.7.39) by mail-essen-01.secunet.de
	(10.53.40.204) with Microsoft SMTP Server (TLS) id 14.3.319.2;
	Thu, 16 Feb 2017 09:24:55 +0100
To: <grub-devel@gnu.org>
From: Dennis Wassenberg <dennis.wassenberg@secunet.com>
Subject: UEFI secure boot
Organization: secunet Security Networks
Message-ID: <aa5822cd-df9a-2827-91f8-0ab19de8d6a9@secunet.com>
Date: Thu, 16 Feb 2017 09:21:19 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Originating-IP: [10.182.7.39]
X-G-Data-MailSecurity-for-Exchange-State: 0
X-G-Data-MailSecurity-for-Exchange-Error: 0
X-G-Data-MailSecurity-for-Exchange-Sender: 23
X-G-Data-MailSecurity-for-Exchange-Server: d65e63f7-5c15-413f-8f63-c0d707471c93
X-EXCLAIMER-MD-CONFIG: 2c86f778-e09b-4440-8b15-867914633a10
X-G-Data-MailSecurity-for-Exchange-Guid: E3417A61-17ED-44DC-B26D-03E80B64C31A
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 62.96.220.36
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
X-List-Received-Date: Thu, 16 Feb 2017 08:25:19 -0000

Hi all,

I have a question regarding grub2 in relation with UEFI secure boot. I
do use a grub2 efi binary which is signed with sbsigntools. If the grub2
starts I think there is in general no information about that the grub2
is booted in secure boot environment.

Is there a possibility to show that in grub2? I found no way to do that.
Are you interested in having the possibility to show the uefi secure
boot status (e.g. EFI variable secureboot)?

Best regards,
Dennis

