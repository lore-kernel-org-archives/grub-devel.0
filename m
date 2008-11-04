Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxQaF-0006nY-Vo
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 13:24:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxQaE-0006n1-N4
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:24:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxQa9-0006iW-NH
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:24:54 -0500
Received: from [199.232.76.173] (port=39749 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxQa9-0006iQ-GZ
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:24:49 -0500
Received: from mga01.intel.com ([192.55.52.88]:35223)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <donald.d.dugger@intel.com>) id 1KxQa9-0003ml-JL
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:24:49 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by fmsmga101.fm.intel.com with ESMTP; 04 Nov 2008 10:18:45 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.33,544,1220252400"; d="scan'208";a="635451186"
Received: from azsmsx602.amr.corp.intel.com ([10.2.121.201])
	by fmsmga001.fm.intel.com with ESMTP; 04 Nov 2008 10:25:28 -0800
Received: from orsmsx602.amr.corp.intel.com (10.22.226.211) by
	azsmsx602.amr.corp.intel.com (10.2.121.201) with Microsoft SMTP Server
	(TLS) id 8.1.311.2; Tue, 4 Nov 2008 11:24:44 -0700
Received: from orsmsx501.amr.corp.intel.com ([10.22.226.209]) by
	orsmsx602.amr.corp.intel.com ([10.22.226.211]) with mapi;
	Tue, 4 Nov 2008 10:24:41 -0800
From: "Dugger, Donald D" <donald.d.dugger@intel.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 4 Nov 2008 10:24:38 -0800
Thread-Topic: [PATCH] PCI serial card support
Thread-Index: Ack+lAvlerKi92CLQvuQSF77zwhm4gAE+4KQ
Message-ID: <B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
In-Reply-To: <20081104153950.GB8894@thorin>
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
X-List-Received-Date: Tue, 04 Nov 2008 18:24:55 -0000

To my knowledge there is no way to query the device to discover this.  You =
can create an internal table that maps PCI ID to base baud[1] but now you a=
re tied to the PCI subsystem and you get into issues of no output until aft=
er PCI enumeration is done, what happens if you have 2 different PCI cards =
installed, what happens if you find a serial card that isn't on the list, w=
hat about Express cards, etc.  I thought it would be easier to just add a p=
arameter to specify it similar to being able to specify the I/O port.  The =
hope is that most of the PCI serial cards out there do use the standard bas=
e baud so most people wouldn't have to worry about this parameter but it is=
 available if necessary.

Having said all of that, I see that there is some PCI support in grub2 so I=
 can look into creating such a table.  Even if we go that route I think we =
should still add the `--base' parameter, for those situations where the tab=
le doesn't work.

[1]  This is what the Linux driver does but this table is only available re=
latively late in the kernel boot process.  For early printk's I've submitte=
d a patch to the LKML to allow you to specify the base baud on the kernel c=
ommand line as a companion to this patch.

--
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
Donald.D.Dugger@intel.com
Ph: (303)443-3786=20

>-----Original Message-----
>From: grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org=20
>[mailto:grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org]=20
>On Behalf Of Robert Millan
>Sent: Tuesday, November 04, 2008 8:40 AM
>To: The development of GRUB 2
>Subject: Re: [PATCH] PCI serial card support
>
>On Mon, Nov 03, 2008 at 04:38:02PM -0800,=20
>donald.d.dugger@intel.com wrote:
>> The problem with using a PCI serial card for the console is=20
>that many=20
>> PCI cards use a different crystal than the IBM PC standard.  This=20
>> means that serial drivers wind up computing the wrong divisor when=20
>> trying to set the baud rate.  This patch solves this problem=20
>by adding the `--base'
>> parameter to the `serial' command.  The allows you to set the base=20
>> baud (typically the highest baud rate supported by the=20
>device) so that=20
>> PCI cards with non-standard crystal frequencies can be=20
>supported.  For=20
>> example, the option I use with my PCI serial card is:
>>=20
>> 	serial --port=3D0xe880 --speed=3D115200 --base=3D921600
>
>Hi!
>
>Is there no better way to do this than queriing the user?  Can=20
>you read this info from the device itself, or from its PCI id?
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
>=


