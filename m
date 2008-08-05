Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQQCP-0003xW-QK
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 13:19:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQQCN-0003xR-VL
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:19:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQQCM-0003xE-JE
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:19:51 -0400
Received: from [199.232.76.173] (port=54159 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQQCM-0003xB-Ba
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:19:50 -0400
Received: from gateway06.websitewelcome.com ([64.5.50.11]:51426)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <colin@gibibit.com>) id 1KQQCL-0001wA-Tb
	for grub-devel@gnu.org; Tue, 05 Aug 2008 13:19:50 -0400
Received: (qmail 1603 invoked from network); 5 Aug 2008 17:28:22 -0000
Received: from gator297.hostgator.com (74.53.228.114)
	by gateway06.websitewelcome.com with SMTP; 5 Aug 2008 17:28:22 -0000
Received: from spk.venturedesignservices.com ([65.61.115.34]:6939
	helo=localhost)
	by gator297.hostgator.com with esmtpsa (TLSv1:AES128-SHA:128)
	(Exim 4.68) (envelope-from <colin@gibibit.com>) id 1KQQCI-0004cE-FA
	for grub-devel@gnu.org; Tue, 05 Aug 2008 12:19:46 -0500
Date: Tue, 5 Aug 2008 10:18:32 -0700
From: Colin D Bennett <colin@gibibit.com>
To: grub-devel@gnu.org
Message-ID: <20080805101832.18e853f7@gibibit.com>
In-Reply-To: <87zlnreme8.fsf@xs4all.nl>
References: <1215137528.26019.58.camel@localhost> <87bq0sibu0.fsf@xs4all.nl>
	<1216601741.8334.122.camel@localhost> <877ib1khe9.fsf@xs4all.nl>
	<1217806150.9634.24.camel@localhost> <87iqug33m9.fsf@xs4all.nl>
	<1217891426.15145.38.camel@localhost> <87zlnreme8.fsf@xs4all.nl>
X-Mailer: Claws Mail 3.5.0 (GTK+ 2.12.11; i686-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - gator297.hostgator.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - gibibit.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Drivemap module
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
X-List-Received-Date: Tue, 05 Aug 2008 17:19:52 -0000

On Tue, 05 Aug 2008 13:23:11 +0200
Marco Gerards <mgerards@xs4all.nl> wrote:

> Hi Javier,
>=20
> Javier Mart=C3=ADn <lordhabbit@gmail.com> writes:
> > While tools like `svn diff' can help in these kind of problems,
> > their utility is greatly diminished if the offending change is part
> > of a multi-line change. Besides, sometimes checks like "if (a=3Db)",
> > or more frequently "if (a=3Df())" are intentionally used in C, so the
> > error might become even more difficult to spot and correct. I ask
> > for a deep reflection on this issue: =EF=BB=BFmaybe I'm dead wrong and =
an
> > arrogant brat in my attempt to tackle the Holy GNU Coding
> > Standards, but I'd like to ask input from more people on this.
>=20
> I will refuse patches with "if (a =3D f())", if that makes you sleep
> better ;-)

Since that will generate a gcc warning, I hope that the author would at
least do

  if ((a =3D f ()))

to indicate to gcc that you mean what you said.

Regards,
Colin


