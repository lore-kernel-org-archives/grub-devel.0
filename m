Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ky6nL-0000td-FP
	for mharc-grub-devel@gnu.org; Thu, 06 Nov 2008 10:29:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ky6nJ-0000sM-78
	for grub-devel@gnu.org; Thu, 06 Nov 2008 10:29:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ky6nH-0000rW-M3
	for grub-devel@gnu.org; Thu, 06 Nov 2008 10:29:12 -0500
Received: from [199.232.76.173] (port=38870 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ky6nH-0000rS-Id
	for grub-devel@gnu.org; Thu, 06 Nov 2008 10:29:11 -0500
Received: from mga01.intel.com ([192.55.52.88]:42480)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <donald.d.dugger@intel.com>) id 1Ky6nH-0006oj-BT
	for grub-devel@gnu.org; Thu, 06 Nov 2008 10:29:11 -0500
Received: from fmsmga002.fm.intel.com ([10.253.24.26])
	by fmsmga101.fm.intel.com with ESMTP; 06 Nov 2008 07:23:03 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.33,558,1220252400"; d="scan'208";a="400732437"
Received: from unknown (HELO azsmsx001.amr.corp.intel.com) ([10.2.167.98])
	by fmsmga002.fm.intel.com with ESMTP; 06 Nov 2008 07:25:14 -0800
Received: from orsmsx604.amr.corp.intel.com (10.22.226.87) by
	azsmsx001.amr.corp.intel.com (10.2.167.98) with Microsoft SMTP Server
	(TLS) id 8.1.311.2; Thu, 6 Nov 2008 08:29:05 -0700
Received: from orsmsx501.amr.corp.intel.com ([10.22.226.209]) by
	orsmsx604.amr.corp.intel.com ([10.250.113.17]) with mapi;
	Thu, 6 Nov 2008 07:29:04 -0800
From: "Dugger, Donald D" <donald.d.dugger@intel.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 6 Nov 2008 07:28:57 -0800
Thread-Topic: [PATCH] PCI serial card support
Thread-Index: AclAIMx0jPQ6gpxvTXuWgm9TpC90KAAAYgaQ
Message-ID: <B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
	<20081104153950.GB8894@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
	<20081105095850.GB12677@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B231B721E@orsmsx501.amr.corp.intel.com>
	<20081106150212.GC24460@thorin>
In-Reply-To: <20081106150212.GC24460@thorin>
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
X-List-Received-Date: Thu, 06 Nov 2008 15:29:13 -0000

Bummer, I forgot about v2 vs. v3.  This means we have
a significant problem.  I can create a table to do the
base baud mapping without too much difficulty, there
are only about 153 non-standard devices to worry about,
it wouldn't be that hard to create a table for these
devices.

Automatically trying to identify the appropriate I/O
address for all the PCI cards out there is a much more
diffcult task that I don't want to try and do from
scratch.  The problem is that there are no standards
for which PCI BAR registers are used for which ports
on the serial cards.  The Linux driver has over 600
lines of customized code for over 100 different devices
to do this task.  Trying to duplicate that code from
scratch is rather unfeasible.

We're back to having the user manually specify the
I/O addres, then we can heuristically identify the
base baud with the ability to mnaually specify the
base baud if necessary.

--
Don Dugger
"Censeo Toto nos in Kansa esse decisse." - D. Gale
Donald.D.Dugger@intel.com
Ph: (303)443-3786

>-----Original Message-----
>From: grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org
>[mailto:grub-devel-bounces+donald.d.dugger=3Dintel.com@gnu.org]
>On Behalf Of Robert Millan
>Sent: Thursday, November 06, 2008 8:02 AM
>To: The development of GRUB 2
>Subject: Re: [PATCH] PCI serial card support
>
>On Wed, Nov 05, 2008 at 07:37:50AM -0800, Dugger, Donald D wrote:
>>
>> Hmmm, this is getting a litte more complex than I had hoped
>but so be
>> it.  The problem is that to do this you need more than just a PCI ID
>> to base_baud map, now you have to be able to enumerate
>serial devices,
>> both multi-port and multi-function, so you can match different
>> terminal ports to their resources.  The code to do this is
>moderately
>> complex but, fortunately, the code already exists in the
>Linux driver,
>> I can just copy that code.
>
>On one hand, the code might be GPLv2 only, and on the other
>GRUB maintainers require copyright assignments.  So I'm afraid
>this is likely not possible.
>
>> Also, I'd like to modify the `serial' command so that typing that
>> command with no arguments lists out the serial ports
>availale, I think
>> that would be a usefull capability.
>
>I'm thinking that it's somewhat odd that selection of serial
>port is done through the "serial" command instead of though
>the generic "terminal" one (I think this interface was
>inherited from GRUB Legacy).
>
>How would everyone feel about changing that?  So typing
>"terminal" could list serial0, serial1, etc.
>
>> I don't know anything about Express cards, if they sit on
>the PCI bus
>> with normal BDF's then there is no problem, if they
>interface through
>> some other means then supporting them will get interesting.
>
>Since this is for a legacy interface, I doubt there will be
>vendors manufacturing PCI Express cards for it.  USB is much
>more suitable for compatibility.
>
>--
>Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will
>decide when (and
>  how) you may access your data; but nobody's threatening your
>freedom: we
>  still allow you to remove your data and not access it at all."
>
>
>_______________________________________________
>Grub-devel mailing list
>Grub-devel@gnu.org
>http://lists.gnu.org/mailman/listinfo/grub-devel
>


