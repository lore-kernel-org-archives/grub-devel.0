Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxkSI-0007n4-RC
	for mharc-grub-devel@gnu.org; Wed, 05 Nov 2008 10:38:02 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxkSH-0007lp-Fk
	for grub-devel@gnu.org; Wed, 05 Nov 2008 10:38:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxkSF-0007lI-Pe
	for grub-devel@gnu.org; Wed, 05 Nov 2008 10:38:01 -0500
Received: from [199.232.76.173] (port=47980 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxkSF-0007lF-Ij
	for grub-devel@gnu.org; Wed, 05 Nov 2008 10:37:59 -0500
Received: from mga01.intel.com ([192.55.52.88]:28623)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <donald.d.dugger@intel.com>) id 1KxkSF-0003TX-BQ
	for grub-devel@gnu.org; Wed, 05 Nov 2008 10:37:59 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by fmsmga101.fm.intel.com with ESMTP; 05 Nov 2008 07:31:53 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.33,551,1220252400"; d="scan'208";a="635828720"
Received: from azsmsx602.amr.corp.intel.com ([10.2.121.201])
	by fmsmga001.fm.intel.com with ESMTP; 05 Nov 2008 07:38:40 -0800
Received: from orsmsx002.amr.corp.intel.com (10.22.226.105) by
	azsmsx602.amr.corp.intel.com (10.2.121.201) with Microsoft SMTP Server
	(TLS) id 8.1.311.2; Wed, 5 Nov 2008 08:37:56 -0700
Received: from orsmsx501.amr.corp.intel.com ([10.22.226.209]) by
	orsmsx002.amr.corp.intel.com ([10.22.226.105]) with mapi;
	Wed, 5 Nov 2008 07:37:55 -0800
From: "Dugger, Donald D" <donald.d.dugger@intel.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Wed, 5 Nov 2008 07:37:50 -0800
Thread-Topic: [PATCH] PCI serial card support
Thread-Index: Ack/LXy08IDE+9lKQjG89TrcjOHabwAKPlaQ
Message-ID: <B27EBC40D200ED48A3F4CC2EBEABAE0B231B721E@orsmsx501.amr.corp.intel.com>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
	<20081105095850.GB12677@thorin>
In-Reply-To: <20081105095850.GB12677@thorin>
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
X-List-Received-Date: Wed, 05 Nov 2008 15:38:01 -0000


>-----Original Message-----
>...
>> what happens if you have 2 different PCI cards installed,
>
>Then serial.mod can handle multiple terminals (it already=20
>does, just not for PCI cards) via `serial' command, and use=20
>the PCI calls to gather info about them whenever they're to be used.
>

Hmmm, this is getting a litte more complex than I had hoped but
so be it.  The problem is that to do this you need more than just
a PCI ID to base_baud map, now you have to be able to enumerate
serial devices, both multi-port and multi-function, so you can
match different terminal ports to their resources.  The code to do
this is moderately complex but, fortunately, the code already
exists in the Linux driver, I can just copy that code.  I know that
that code needs sub-vendor and sub-device IDs which I don't think
are exposed by the current grub PCI code so I'll have to expand
the PCI code just a little.

My thought was that we leave units 0 - 3 as the legacy ports
(whether they exist or not) and then number the PCI serial
ports that we find as units 4 and up.  I have a patch for a
simple PCI ID to base_baud map, I'll to to work on expanding
that patch.

Also, I'd like to modify the `serial' command so that typing that
command with no arguments lists out the serial ports availale,
I think that would be a usefull capability.

>> what happens if you find a serial card that isn't on the list,
>
>Does this issue happen with all serial cards, or just some? =20
>If it happens with all, I guess it could just issue an error=20
>and let the user know that we need feedback on how to add this one?
>
>> what about Express cards, etc.
>
>What do you mean?

I don't know anything about Express cards, if they sit on the
PCI bus with normal BDF's then there is no problem, if they
interface through some other means then supporting them will
get interesting.

>
>--
>Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will=20
>decide when (and
>  how) you may access your data; but nobody's threatening your=20
>freedom: we
>  still allow you to remove your data and not access it at all."
>
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>http://lists.gnu.org/mailman/listinfo/grub-devel
>



--
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
Donald.D.Dugger@intel.com
Ph: (303)443-3786 =


