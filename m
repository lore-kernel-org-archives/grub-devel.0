Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vnmoy-0008M0-JG
	for mharc-grub-devel@gnu.org; Tue, 03 Dec 2013 05:03:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34082)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1Vnmoq-0008BT-Ut
	for Grub-devel@gnu.org; Tue, 03 Dec 2013 05:03:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1Vnmok-0005oA-Oc
	for Grub-devel@gnu.org; Tue, 03 Dec 2013 05:03:04 -0500
Received: from mga14.intel.com ([143.182.124.37]:48457)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <zoran.stojsavljevic@intel.com>) id 1Vnmok-0005o4-He
	for Grub-devel@gnu.org; Tue, 03 Dec 2013 05:02:58 -0500
Received: from fmsmga001.fm.intel.com ([10.253.24.23])
	by azsmga102.ch.intel.com with ESMTP; 03 Dec 2013 02:02:56 -0800
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="4.93,817,1378882800"; d="scan'208";a="437648459"
Received: from irsmsx101.ger.corp.intel.com ([163.33.3.153])
	by fmsmga001.fm.intel.com with ESMTP; 03 Dec 2013 02:02:42 -0800
Received: from irsmsx104.ger.corp.intel.com ([169.254.5.135]) by
	IRSMSX101.ger.corp.intel.com ([163.33.3.153]) with mapi id
	14.03.0123.003; Tue, 3 Dec 2013 10:02:40 +0000
From: "Stojsavljevic, Zoran" <zoran.stojsavljevic@intel.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Subject: RE: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from
	GRUB 0.97?
Thread-Topic: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from
	GRUB 0.97?
Thread-Index: Ac7vdH8NlQCL5wKkSMau8DlXkinnSAAH9tGAAB6Cf4A=
Date: Tue, 3 Dec 2013 10:02:40 +0000
Message-ID: <67BFA875989E5748A862DFF55409F2A21B13D19D@IRSMSX104.ger.corp.intel.com>
References: <67BFA875989E5748A862DFF55409F2A21B13CB10@IRSMSX104.ger.corp.intel.com>
	<CAA91j0Xn356u2==d3MdazwGeanyBDMjU+Eqyx8fgn7jPhwyDmg@mail.gmail.com>
In-Reply-To: <CAA91j0Xn356u2==d3MdazwGeanyBDMjU+Eqyx8fgn7jPhwyDmg@mail.gmail.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [163.33.239.180]
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 143.182.124.37
Cc: "Grub-devel@gnu.org" <Grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 03 Dec 2013 10:03:11 -0000

Njet, Andrey...

Command is:
mulitiboot (hd0,1)/images/kernel
Boot

I found the grub 1.98 manual, and looked into it. My guess is that multiboo=
t does work for 1.9x+ and 2.00+. For 0.9x+ it is kernel keyword.

I'll subscribe to help-grub.

Thank you,
Zoran
_______
Most of The Time you should be "intel inside" to be capable to think "out o=
f the box".

-----Original Message-----
From: Andrey Borzenkov [mailto:arvidjaar@gmail.com] =

Sent: Monday, December 02, 2013 8:26 PM
To: Stojsavljevic, Zoran
Subject: Re: How to implant in GRUB 1.96 and GRUB 2.00+ kernel command from=
 GRUB 0.97?

On Mon, Dec 2, 2013 at 7:38 PM, Stojsavljevic, Zoran <zoran.stojsavljevic@i=
ntel.com> wrote:
> Hello,
>
> I have old 32bit GRUB version 0.97 installed long time ago on HDD. I =

> am adding to it 32bit kernels for testing with the command: linux =

> (hd0, 1)/images/bzImage_x.y.z [options] ...<cr>
>
> I was able to add and boot standalone Bare Metal environment (around 60KB=
 in size) using the following two lines:
> kernel (hd0,1)/images/kernel<cr>
> boot<cr>
>
> This does boot my CPUs to use cases I would like them to execute.
>
> I tried the same for GRUB version 1.96, but this does not work anymore! D=
id not try it for GRUB 2.00+...
>
> The question is: what are the substitutes for commands (in GRUB 0.97):  =

> kernel (hd0,1)/images/kernel<cr> boot<cr>

linux16 (hd0,2)/images/kernel
boot

Please post further questions to help-grub, they are off-topic on developme=
nt list.

> [1] For GRUB 1.96?
> [2] For GRUB 2.00+?
>
> Thank you in advance,
> Zoran
> _______
> Most of The Time you should be "intel inside" to be capable to think "out=
 of the box".
>
> Intel GmbH
> Dornacher Strasse 1
> 85622 Feldkirchen/Muenchen, Deutschland Sitz der Gesellschaft: =

> Feldkirchen bei Muenchen
> Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas =

> Lusk
> Registergericht: Muenchen HRB 47456
> Ust.-IdNr./VAT Registration No.: DE129385895 Citibank Frankfurt a.M. =

> (BLZ 502 109 00) 600119052
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
Intel GmbH
Dornacher Strasse 1
85622 Feldkirchen/Muenchen, Deutschland
Sitz der Gesellschaft: Feldkirchen bei Muenchen
Geschaeftsfuehrer: Christian Lamprechter, Hannes Schwaderer, Douglas Lusk
Registergericht: Muenchen HRB 47456
Ust.-IdNr./VAT Registration No.: DE129385895
Citibank Frankfurt a.M. (BLZ 502 109 00) 600119052


