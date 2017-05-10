Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8JiM-0008Si-BG
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 00:59:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52927)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Dennis.Wassenberg@secunet.com>) id 1d8JiJ-0008SY-KD
	for grub-devel@gnu.org; Wed, 10 May 2017 00:59:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Dennis.Wassenberg@secunet.com>) id 1d8JiG-0003oF-JT
	for grub-devel@gnu.org; Wed, 10 May 2017 00:59:03 -0400
Received: from a.mx.secunet.com ([62.96.220.36]:50138)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <Dennis.Wassenberg@secunet.com>)
	id 1d8JiG-0003nk-CF
	for grub-devel@gnu.org; Wed, 10 May 2017 00:59:00 -0400
Received: from localhost (localhost [127.0.0.1])
	by a.mx.secunet.com (Postfix) with ESMTP id 275962006C;
	Wed, 10 May 2017 06:58:57 +0200 (CEST)
X-Virus-Scanned: by secunet
Received: from a.mx.secunet.com ([127.0.0.1])
	by localhost (a.mx.secunet.com [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id agjEOkUXzXT0; Wed, 10 May 2017 06:58:55 +0200 (CEST)
Received: from mail-essen-01.secunet.de (mail-essen-01.secunet.de
	[10.53.40.204])
	(using TLSv1 with cipher ECDHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	by a.mx.secunet.com (Postfix) with ESMTPS id 242672005E;
	Wed, 10 May 2017 06:58:55 +0200 (CEST)
Received: from [10.182.7.39] (10.182.7.39) by mail-essen-01.secunet.de
	(10.53.40.204) with Microsoft SMTP Server (TLS) id 14.3.319.2;
	Wed, 10 May 2017 06:58:54 +0200
Subject: Re: [PATCH v6 2/2] Add a module for retrieving SMBIOS information
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <87wppcuv09.fsf@gmail.com>
	<CAEvUa7kOgPG6wCNNXCzF+XJX=XiXD0FxPH=xRYjF5MG=JnWdhw@mail.gmail.com>
CC: =?UTF-8?Q?Vladimir_'=cf=86-coder/phcoder'_Serbinenko?= <phcoder@gmail.com>
From: Dennis Wassenberg <dennis.wassenberg@secunet.com>
Organization: secunet Security Networks
Message-ID: <e4e9bc2b-c4cd-9b90-6d9a-5138448074d2@secunet.com>
Date: Wed, 10 May 2017 06:53:58 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.8.0
MIME-Version: 1.0
In-Reply-To: <CAEvUa7kOgPG6wCNNXCzF+XJX=XiXD0FxPH=xRYjF5MG=JnWdhw@mail.gmail.com>
Content-Type: text/plain; charset="windows-1252"
X-Originating-IP: [10.182.7.39]
X-G-Data-MailSecurity-for-Exchange-State: 0
X-G-Data-MailSecurity-for-Exchange-Error: 0
X-G-Data-MailSecurity-for-Exchange-Sender: 23
X-G-Data-MailSecurity-for-Exchange-Server: d65e63f7-5c15-413f-8f63-c0d707471c93
X-EXCLAIMER-MD-CONFIG: 2c86f778-e09b-4440-8b15-867914633a10
X-G-Data-MailSecurity-for-Exchange-Guid: 8DA08F55-146A-42D1-8ACD-E9D37D8764DC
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
X-List-Received-Date: Wed, 10 May 2017 04:59:04 -0000

Hi,

from my side there is a big interest in this module.

I use it to detect specific hardware platforms. Dependant on the
hardware platforms there are several decisions in how to boot the
kernel. Thats why I would be pleased if these two patches will be
integrated into upstream grub2.

Best regards,

Dennis
On 10.05.2017 03:34, David Michael wrote:
> Hi,
>=20
> Bumping this thread, since it looks like new features are being
> applied again, and the patch still seems to apply cleanly.  Is there
> still interest in this module?  I didn't see any changes requested
> with v6, but let me know if you'd like me to resend it (or the small
> patch 1/2 for defining the UUID).
>=20
> Thanks.
>=20
> David
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>=20

