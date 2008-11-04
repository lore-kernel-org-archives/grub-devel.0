Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxQnb-0003jJ-Cx
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 13:38:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxQnZ-0003ir-7a
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:38:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxQnX-0003iG-4v
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:38:40 -0500
Received: from [199.232.76.173] (port=42860 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxQnW-0003iB-Ty
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:38:38 -0500
Received: from mga11.intel.com ([192.55.52.93]:64472)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <donald.d.dugger@intel.com>) id 1KxQnW-0005zv-Qc
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:38:39 -0500
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga102.fm.intel.com with ESMTP; 04 Nov 2008 10:33:33 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.33,544,1220252400"; d="scan'208";a="399853062"
Received: from unknown (HELO azsmsx601.amr.corp.intel.com) ([10.2.121.193])
	by fmsmga002.fm.intel.com with ESMTP; 04 Nov 2008 10:34:44 -0800
Received: from orsmsx601.amr.corp.intel.com (10.22.226.213) by
	azsmsx601.amr.corp.intel.com (10.2.121.193) with Microsoft SMTP Server
	(TLS) id 8.1.311.2; Tue, 4 Nov 2008 11:38:37 -0700
Received: from orsmsx501.amr.corp.intel.com ([10.22.226.209]) by
	orsmsx601.amr.corp.intel.com ([10.22.226.213]) with mapi;
	Tue, 4 Nov 2008 10:38:24 -0800
From: "Dugger, Donald D" <donald.d.dugger@intel.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 4 Nov 2008 10:38:22 -0800
Thread-Topic: [PATCH] PCI serial card support
Thread-Index: Ack+qzPqJPeEbrVpRQO/iehxVnMQ6AAAEsdg
Message-ID: <B27EBC40D200ED48A3F4CC2EBEABAE0B230480FB@orsmsx501.amr.corp.intel.com>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin> <491093E4.1000906@nic.fi>
In-Reply-To: <491093E4.1000906@nic.fi>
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
X-List-Received-Date: Tue, 04 Nov 2008 18:38:41 -0000


>
>There are some serial boards where you have to give N * IO=20
>base addresses in order to support all N COMs. Actually there=20
>are even more complex cards than this one. Some supporting=20
>much higher than 921600 as maximum speed. Some needing even=20
>different kinds of formulas in order to get proper baud=20
>rates... But I think this should be good short term solution.=20
>More complex cards can have their own driver then.

My goal was to support 1 port to be used as the serial console, I don't see=
 a great need for grub to support all the ports on a multi-port card, leave=
 that to the OS that gets booted.

Of course, it gets worse, I believe there are some cards that use a non-sta=
ndard I/O register layout, if we want to support those it will indeed requi=
re a special driver.

>
>Thou "base" could be something different. As this is advanced=20
>feature it could be something more descriptive and harder to=20
>type... in example divbase, or maxbaud... Of course if we can=20
>detect some cards automatically we can store some table for=20
>those. For detection of PCI cases we could use PCI ID's.
>
>> +  return ((base << 4) + (speed << 3)) / (speed << 4);
>
>Interesting formula. However. Whats the big gain against base/speed ?
>Perhaps I am missing something? This formula just gives +0.5=20
>(rounding?) for resulting value which is then rounded down=20
>with integer maths.
>

I stole that formula from the Linux PCI serial driver.  My analysis matches=
 yours, it only causes a round up of 1 for some cases where the base baud i=
s not a multiple of 2.  Unfortunately, if you look at all the base bauds in=
 the Linux driver, there are some weird ones where the round up will change=
 the divisor so I would assume this formula is necessary.

--
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
Donald.D.Dugger@intel.com
Ph: (303)443-3786 =


