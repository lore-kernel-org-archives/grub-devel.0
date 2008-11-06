Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ky8Dp-0006RM-9v
	for mharc-grub-devel@gnu.org; Thu, 06 Nov 2008 12:00:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ky8Dj-0006Qh-RO
	for grub-devel@gnu.org; Thu, 06 Nov 2008 12:00:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ky8Dh-0006Pw-NP
	for grub-devel@gnu.org; Thu, 06 Nov 2008 12:00:34 -0500
Received: from [199.232.76.173] (port=43142 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ky8Dh-0006Pq-Hk
	for grub-devel@gnu.org; Thu, 06 Nov 2008 12:00:33 -0500
Received: from mga01.intel.com ([192.55.52.88]:34466)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <donald.d.dugger@intel.com>) id 1Ky8Dh-0001TR-Bo
	for grub-devel@gnu.org; Thu, 06 Nov 2008 12:00:33 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by fmsmga101.fm.intel.com with ESMTP; 06 Nov 2008 08:54:25 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.33,558,1220252400"; d="scan'208";a="636328068"
Received: from unknown (HELO azsmsx001.amr.corp.intel.com) ([10.2.167.98])
	by fmsmga001.fm.intel.com with ESMTP; 06 Nov 2008 09:01:15 -0800
Received: from orsmsx002.amr.corp.intel.com (10.22.226.105) by
	azsmsx001.amr.corp.intel.com (10.2.167.98) with Microsoft SMTP Server
	(TLS) id 8.1.311.2; Thu, 6 Nov 2008 10:00:31 -0700
Received: from orsmsx501.amr.corp.intel.com ([10.22.226.209]) by
	orsmsx002.amr.corp.intel.com ([10.22.226.105]) with mapi;
	Thu, 6 Nov 2008 09:00:30 -0800
From: "Dugger, Donald D" <donald.d.dugger@intel.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 6 Nov 2008 09:00:22 -0800
Thread-Topic: [PATCH] PCI serial card support
Thread-Index: AclAKjArGm4Yn7MEQo+QNFm6838HvQAAqEQwAAEJdSA=
Message-ID: <B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
	<20081105095850.GB12677@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B231B721E@orsmsx501.amr.corp.intel.com>
	<20081106150212.GC24460@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
	<20081106160641.GA26883@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C1AF@orsmsx501.amr.corp.intel.com>
In-Reply-To: <B27EBC40D200ED48A3F4CC2EBEABAE0B2331C1AF@orsmsx501.amr.corp.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
acceptlanguage: en-US
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: [PATCH] PCI serial card support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Nov 2008 17:00:39 -0000

Hmm, I just realized that the word `either' is interesting, it could
mean that the intent was to use either v2 or v3 and the v3 part got
dropped by mistake.  I'll ask for a clarification on the LKML to see
for sure.

--
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
Donald.D.Dugger@intel.com
Ph: (303)443-3786=20

>-----Original Message-----
>From: grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org=20
>[mailto:grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org]=20
>On Behalf Of Dugger, Donald D
>Sent: Thursday, November 06, 2008 9:30 AM
>To: The development of GRUB 2
>Subject: RE: [PATCH] PCI serial card support
>
>To quote from the driver, `drivers/serial/8250_pci.c':
>
>/*
> *  linux/drivers/char/8250_pci.c
> *
> *  Probe module for 8250/16550-type PCI serial ports.
> *
> *  Based on drivers/char/serial.c, by Linus Torvalds, Theodore Ts'o.
> *
> *  Copyright (C) 2001 Russell King, All Rights Reserved.
> *
> * This program is free software; you can redistribute it and/or modify
> * it under the terms of the GNU General Public License as published by
> * the Free Software Foundation; either version 2 of the License.
> */
>
>Looks like version 2 to me.
>
>--
>Don Dugger
>"Censeo Toto nos in Kansa esse decisse." - D. Gale=20
>Donald.D.Dugger@intel.com
>Ph: (303)443-3786=20
>
>>-----Original Message-----
>>From: grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org
>>[mailto:grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org]
>>On Behalf Of Robert Millan
>>Sent: Thursday, November 06, 2008 9:07 AM
>>To: The development of GRUB 2
>>Subject: Re: [PATCH] PCI serial card support
>>
>>On Thu, Nov 06, 2008 at 07:28:57AM -0800, Dugger, Donald D wrote:
>>> The Linux driver has over 600
>>> lines of customized code for over 100 different devices to do this=20
>>> task.  Trying to duplicate that code from scratch is rather=20
>>> unfeasible.
>>
>>Before we continue, did you check if that code in particular is GPLv2=20
>>only or "or later"?  I think most drivers in Linux are in fact "or=20
>>later".
>>
>>--
>>Robert Millan
>>
>>  The DRM opt-in fallacy: "Your data belongs to us. We will=20
>decide when=20
>>(and
>>  how) you may access your data; but nobody's threatening your
>>freedom: we
>>  still allow you to remove your data and not access it at all."
>>
>>
>>_______________________________________________
>>Grub-devel mailing list
>>Grub-devel@gnu.org
>>http://lists.gnu.org/mailman/listinfo/grub-devel
>>
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>http://lists.gnu.org/mailman/listinfo/grub-devel
>=


