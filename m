Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvYHG-0007Zv-W7
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2013 14:03:58 -0500
Received: from eggs.gnu.org ([208.118.235.92]:50127)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvYHC-0007WR-5c
	for grub-devel@gnu.org; Wed, 16 Jan 2013 14:03:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvYHA-0001o6-0p
	for grub-devel@gnu.org; Wed, 16 Jan 2013 14:03:54 -0500
Received: from mail-vc0-f181.google.com ([209.85.220.181]:43335)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lavrin@gmail.com>) id 1TvYH9-0001o0-T6
	for grub-devel@gnu.org; Wed, 16 Jan 2013 14:03:51 -0500
Received: by mail-vc0-f181.google.com with SMTP id fl17so1675786vcb.40
	for <grub-devel@gnu.org>; Wed, 16 Jan 2013 11:03:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type:content-transfer-encoding;
	bh=z/HaW6t+6hMtEPqLkVO3e9GWQZdeaTbAFQvojaMDORI=;
	b=H22dQQCqxaY6ko3/T6tq5zrdkpnRxiz/3zhui1dVC8sBY8hHRYTznls9NKXbzX4Ft6
	qrHPMvn6HVk89HV5EkwtTsFe/WGEvDaIcWsWPBsHLjtBu1hRWEqatZm8DcYctdThlQ8J
	eHzEWsVuA7LIAejjEwPo6lqbQ8WDi4T13OX+cTxZO2XkQcd6K5gFKAQI5Z4OTnEmOzLT
	xaIcTe2wPWeSIgOJDkB14gSbBp9ArJAJ5zPtlgkQWzCoaJGpsJyU9jPNXJH770/HiBK8
	Ieu4GVrk22MdvyJB91I3Sa1tpFp7u6yy4Bm2SXC+blyichkDL0b3AFt6qmzu2A3NXIM6
	wQ3Q==
MIME-Version: 1.0
X-Received: by 10.220.231.65 with SMTP id jp1mr2416023vcb.30.1358363031385;
	Wed, 16 Jan 2013 11:03:51 -0800 (PST)
Received: by 10.52.24.140 with HTTP; Wed, 16 Jan 2013 11:03:51 -0800 (PST)
In-Reply-To: <50F65DF8.9030603@gmail.com>
References: <CAG=dCO0h9+4hej27PGG-2nVTNud11e5K4HE1p_x00LnbmMgjqg@mail.gmail.com>
	<50F65DF8.9030603@gmail.com>
Date: Wed, 16 Jan 2013 20:03:51 +0100
Message-ID: <CAG=dCO1bT_j7WGZ6uBC81ez71x04-_AdYnFRAAX7+S6FDnV-CQ@mail.gmail.com>
Subject: Re: Enabling DragonFly BSD disklabel64 read support
From: =?UTF-8?Q?Rados=C5=82aw_Szymczyszyn?= <lavrin@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.220.181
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
X-List-Received-Date: Wed, 16 Jan 2013 19:03:57 -0000

2013/1/16 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Setting debug variable.
> E.g. debug=3Dall or debug=3Dusb

Thank you.

