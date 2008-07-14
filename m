Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KIHbr-00085M-Ip
	for mharc-grub-devel@gnu.org; Mon, 14 Jul 2008 02:32:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KIHbq-000849-84
	for grub-devel@gnu.org; Mon, 14 Jul 2008 02:32:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KIHbm-00083x-UR
	for grub-devel@gnu.org; Mon, 14 Jul 2008 02:32:29 -0400
Received: from [199.232.76.173] (port=56862 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KIHbm-00083u-Qh
	for grub-devel@gnu.org; Mon, 14 Jul 2008 02:32:26 -0400
Received: from mx20.gnu.org ([199.232.41.8]:2693)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60)
	(envelope-from <prvs=lampersperger.andreas=0748e03cb@heidenhain.de>)
	id 1KIHbm-0002ba-Av
	for grub-devel@gnu.org; Mon, 14 Jul 2008 02:32:26 -0400
Received: from mx02.jhcn.net ([194.25.102.130])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <prvs=lampersperger.andreas=0748e03cb@heidenhain.de>)
	id 1KIHbg-0000bM-CZ
	for grub-devel@gnu.org; Mon, 14 Jul 2008 02:32:20 -0400
Content-Type: multipart/mixed; boundary="===============0062743962=="
Received: from de01ex02.GLOBAL.JHCN.NET ([10.1.1.22]) by
	de01ex03.GLOBAL.JHCN.NET with Microsoft SMTPSVC(6.0.3790.2499);
	Mon, 14 Jul 2008 08:31:59 +0200
X-MimeOLE: Produced By Microsoft Exchange V6.5
MIME-Version: 1.0
Date: Mon, 14 Jul 2008 08:32:00 +0200
Message-ID: <7B9B6F61B189D94CA8CEE58A449BF3A903668BF1@de01ex02.GLOBAL.JHCN.NET>
In-Reply-To: <20080712142707.GA25455@thorin>
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
Thread-Topic: [PATCH] Test for files with ls
Thread-Index: AcjkK4pnECkNVH2nT8KXvozbtdDfMgBToZCw
References: <7B9B6F61B189D94CA8CEE58A449BF3A903338727@de01ex02.GLOBAL.JHCN.NET>
	<20080712142707.GA25455@thorin>
From: Lampersperger Andreas <lampersperger.andreas@heidenhain.de>
To: "Robert Millan" <rmh@aybabtu.com>
X-OriginalArrivalTime: 14 Jul 2008 06:31:59.0543 (UTC)
	FILETIME=[51C17470:01C8E57B]
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-kernel: by monty-python.gnu.org: Linux 2.6, seldom 2.4 (older, 4)
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: RE: [PATCH] Test for files with ls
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
X-List-Received-Date: Mon, 14 Jul 2008 06:32:30 -0000

--===============0062743962==
MIME-Version: 1.0
Content-Class: urn:content-classes:message
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable

Hello Robert,

My experience showed me that a 'source' - command is not allowed to
fail. In my grub.cfg is a 'source'-command which includes a
grub.cfg.gfx. If I delete the grub.cfg.gfx also the grub.cfg is rejected
and grub boot's as if there were no grub.cfg at all.

I tested this with GRUB 1.96

By
Anreas


-----Original Message-----
From: grub-devel-bounces+lampersperger.andreas=3Dheidenhain.de@gnu.org
[mailto:grub-devel-bounces+lampersperger.andreas=3Dheidenhain.de@gnu.org]=

On Behalf Of Robert Millan
Sent: Saturday, July 12, 2008 4:27 PM
To: The development of GRUB 2
Subject: Re: [PATCH] Test for files with ls

On Mon, Jul 07, 2008 at 09:46:58AM +0200, Lampersperger Andreas wrote:
> Hi,
>=20
> I have there a small patch to commands/ls.c, whichs makes the=20
> ls-command return an error for non existing fils (as the bash ls=20
> command).
>=20
> With this patch, one can have in the grub.cfg files statements like:
>=20
> if ls /boot/grub/grub.cfg.gfx ; then
>     source /boot/grub/grub.cfg.gfx
> fi

You don't need this kind of protection.  Your script is equivalent to:

  source /boot/grub/grub.cfg.gfx

because commands are (intentionaly) allowed to fail.  Is there another
use case for your proposed change?  (if not, I think it's better not to
add it; we don't need to implement every feature in coreutils/bash).

--
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call... if you are unable to speak?
(as seen on /.)


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
http://lists.gnu.org/mailman/listinfo/grub-devel


--===============0062743962==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

---------------------------------------------------------------------------=
----------------------------
Registergericht: Traunstein / Registry Court: HRB 275 =E2=80=93 Sitz / Head=
 Office: Traunreut
Aufsichtsratsvorsitzender / Chairman of Supervisory Board: Rainer Burkhard
Gesch=C3=A4ftsf=C3=BChrung / Management Board: Thomas Sesselmann (Vorsitzen=
der / Chairman),
Michael Grimm, Rainer Hagl, Matthias Fauser

E-Mail Haftungsausschluss / E-Mail Disclaimer: http://www.heidenhain.de/dis=
claimer


--===============0062743962==--


