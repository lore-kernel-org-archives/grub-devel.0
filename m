Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WAqnj-00083D-2O
	for mharc-grub-devel@gnu.org; Tue, 04 Feb 2014 19:57:15 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38972)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1WALpk-0008Kf-UZ
	for grub-devel@gnu.org; Mon, 03 Feb 2014 10:53:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1WALpg-0000hQ-Ju
	for grub-devel@gnu.org; Mon, 03 Feb 2014 10:53:16 -0500
Received: from smtp.citrix.com ([66.165.176.89]:12969)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <roger.cruz@citrix.com>) id 1WALpg-0000hM-FD
	for grub-devel@gnu.org; Mon, 03 Feb 2014 10:53:12 -0500
X-IronPort-AV: E=Sophos;i="4.95,773,1384300800"; d="scan'208";a="99258195"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO01.CITRIX.COM with ESMTP; 03 Feb 2014 15:53:11 +0000
Received: from FTLPEX01CL01.citrite.net ([169.254.4.32]) by
	FTLPEX01CL03.citrite.net ([169.254.1.150]) with mapi id 14.02.0342.004;
	Mon, 3 Feb 2014 10:53:11 -0500
From: Roger Cruz <roger.cruz@citrix.com>
To: Colin Watson <cjwatson@ubuntu.com>
Subject: RE: grub2 code
Thread-Topic: grub2 code
Thread-Index: AQHPIN1ceiqSVXZSqkKNX91ndEvz0ZqjqExggABZP4D//6xc8A==
Date: Mon, 3 Feb 2014 15:53:10 +0000
Message-ID: <4BB4E7FB3D5D7B498824D5E3C1D3056522F625@FTLPEX01CL01.citrite.net>
References: <52EE9BBF.3090906@gmail.com> <20140203115746.GA18795@riva.ucam.org>
	<CAOvdn6WRxfKwSV+6C9Wb-QWDU9F0+cQEyv6PGRL8PGvgXye34A@mail.gmail.com>
	<4BB4E7FB3D5D7B498824D5E3C1D3056522F5BF@FTLPEX01CL01.citrite.net>
	<20140203155057.GA18441@riva.ucam.org>
In-Reply-To: <20140203155057.GA18441@riva.ucam.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
x-originating-ip: [10.204.248.212]
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
X-DLP: MIA2
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.89
X-Mailman-Approved-At: Tue, 04 Feb 2014 19:57:13 -0500
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, Ben Guthro <ben@guthro.net>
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
X-List-Received-Date: Mon, 03 Feb 2014 15:53:21 -0000

Yes,  that certainly would be a better fix.  Thanks for addressing it.

Roger

-----Original Message-----
From: Colin Watson [mailto:cjwatson@ubuntu.com]=20
Sent: Monday, February 03, 2014 10:51 AM
To: Roger Cruz
Cc: Ben Guthro; grub-devel@gnu.org
Subject: Re: grub2 code

On Mon, Feb 03, 2014 at 03:44:01PM +0000, Roger Cruz wrote:
> This was a bug that was introduced into GRUB when the code to detect=20
> if the SHIFT key is being pressed was added.  The symptom was that=20
> customers were complaining that even though they had turn on NUMLOCK=20
> in the BIOS, once we booted our software, NUMLOCK was off.  It was=20
> easy to "see" when the bug was happening because the NUMLOCK LED would=20
> turn off sometime during GRUB running.
>=20
> I tracked it down to that one line which ANDs the BIOS state area and=20
> blows away the NUMLOCK state in it  (it stores the value in the=20
> address in BX via indirect addressing).

Oh, of course, I missed the indirect store even on a second reading.
I'm pretty sure that the correct fix isn't to remove the code, but rather t=
o use testb instead of andb.  I'll see about getting that fixed soon.

--=20
Colin Watson                                       [cjwatson@ubuntu.com]

