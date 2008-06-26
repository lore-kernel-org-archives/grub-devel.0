Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KBgbe-0006h1-Cs
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2008 21:49:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KBgbc-0006gC-Dn
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:49:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KBgbb-0006f8-8T
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:48:59 -0400
Received: from [199.232.76.173] (port=53118 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KBgba-0006en-Vn
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:48:59 -0400
Received: from ns39764.ovh.net ([91.121.25.85]:44648 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1KBgba-00039A-Rv
	for grub-devel@gnu.org; Wed, 25 Jun 2008 21:48:59 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id 7D7373D99C
	for <grub-devel@gnu.org>; Thu, 26 Jun 2008 03:53:15 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 26 Jun 2008 03:48:51 +0200
User-Agent: KMail/1.9.9
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<87lk0t7r66.fsf@xs4all.nl>
	<ca0f59980806250353r44679060j42899d4179560b66@mail.gmail.com>
In-Reply-To: <ca0f59980806250353r44679060j42899d4179560b66@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200806260348.52160.okuji@enbug.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Thu, 26 Jun 2008 01:49:00 -0000

On Wednesday 25 June 2008 12:53:17 Bean wrote:
> On Wed, Jun 25, 2008 at 6:19 PM, Marco Gerards <mgerards@xs4all.nl> wrote:
> > Bean <bean123ch@gmail.com> writes:
> >> On Wed, Jun 25, 2008 at 4:38 AM, Javier Mart=EDn <lordhabbit@gmail.com=
>=20
wrote:
> >>> El mi=E9, 25-06-2008 a las 04:11 +0800, Bean escribi=F3:
> >>>> 2. Macbook will halt if we disable a20, so I add a new option
> >>>> --keep-a20 to keep the a20 gate open.
> >>>
> >>> Does any OS fail to boot if it has A20 enabled when it is jumped to?
> >>> AFAIK some BIOS even had an option to enable it at POST time, so I
> >>> think we should make this new option the default and have an option
> >>> called "--reset-a20" or something like that.
> >>
> >> I don't know of any os that would fail if a20 is enabled. Normally,
> >> they try to enable it as soon as possible as they need to access upper
> >> memory. So making it default is not a bad idea.
> >
> > It's disabled for legacy reasons.  Some old DOS applications expect
> > addresses to wrap around.  And thus a20 gate should be disabled.
>
> Right, but new version of dos will enable a20 as well, so application
> that depend on such feature would have serious compatibility issue.
> Anyway, the question is whether we should leave it on by default. A20
> is a common issue for buggy bios, I think we should leave it alone as
> much as possible.

No, no, no. Please don't forget the principle: a boot loader should pass=20
control in the same environment as when directly booted, as much as possibl=
e.=20
All sane PC BIOSes start with a20 disabled, so it must be disabled.

Okuji


