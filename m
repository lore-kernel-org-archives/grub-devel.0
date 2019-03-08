Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2DBi-0000Nl-5q
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:14 -0500
Received: from eggs.gnu.org ([209.51.188.92]:59840)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h2DBg-0000Md-93
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h2DBf-0002uL-Id
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:12 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:53012)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h2DBf-0002t5-7S
	for grub-devel@gnu.org; Fri, 08 Mar 2019 05:57:11 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:57582 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1898666AbfCHKvB convert rfc822-to-quoted-printable (ORCPT
	<rfc822;grub-devel@gnu.org>); Fri, 8 Mar 2019 11:51:01 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Fri, 8 Mar 2019 11:50:58 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: =?iso-8859-1?Q?Jes=FAs_Di=E9guez_Fern=E1ndez?= <jesusdf@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 2/2] Add new MSR modules (rdmsr/wrmsr)
Message-ID: <20190308105058.p4iopcakwjqw4hsn@tomti.i.net-space.pl>
References: <20190301171742.17396-1-jesusdf@gmail.com>
	<20190301171742.17396-2-jesusdf@gmail.com>
	<20190305110950.pnyso3klj2tkyrph@tomti.i.net-space.pl>
	<5d8f9309-5ea6-4cdc-5105-ea3aedbc348b@gmail.com>
	<20190306103246.pkamttlk5gbsqcxv@tomti.i.net-space.pl>
	<CAPo7o_5d2rsb13+iVopwtcZJGYWK1uHzJn21_ece747Jw56Qzw@mail.gmail.com>
	<20190306143057.gkthocy5t6ojbzks@tomti.i.net-space.pl>
	<a6ffa3f8-a95d-b944-527d-b012614694c7@gmail.com>
	<20190307195821.6ufrwnt5dwtwv2tx@tomti.i.net-space.pl>
	<c50dacc8-46d1-7a99-a7e2-f0d1bc925729@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <c50dacc8-46d1-7a99-a7e2-f0d1bc925729@gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Mar 2019 10:57:13 -0000

On Thu, Mar 07, 2019 at 10:28:06PM +0100, Jes=FAs Di=E9guez Fern=E1ndez=
 wrote:
> El 7/3/19 a las 20:58, Daniel Kiper escribi=F3:
> > On Thu, Mar 07, 2019 at 07:05:20PM +0100, Jes=FAs Di=E9guez Fern=E1=
ndez wrote:
> >
> > [...]
> >
>
> [...]
>
> >> - And from a practical point of view, in case that I need to setup=
 a
> >> custom handler for this, is it mandatory to ship the patch with it=
 or
> >> could it be added later (maybe adding a TODO now)?
> >
> > I can accept this patch series without #GP handler if:
> >   - you add warning to the GRUB doc that #GP for rdmsr/wrmsr are no=
t
> >     handled and system reboots; so, potential users have to be care=
ful
> >     using these modules,
> >   - you add TODO notice to the code saying that generic #GP handlin=
g
> >     should be added to the GRUB code,
>
> That's what I had in mind.

Perfect!

> >   - you promise me that at some point, let's say after GRUB release=
,
> >     you will try to implement generic #GP handler.
> > > Is this acceptable for you?
> >
> > Daniel
> >
>
> I think that having a generic #GP handler is a nice improvement.
> As I said before, I don't know exactly the size of the rabbit hole I'=
m
> entering, so I can't guarantee a delivery date, but I do guarantee th=
at
> I'll do my best.

I do not expect delivery date from you. I am asking you to work on this
issue. If you encounter any problems send us questions. We will try to
help. However, please do not drop the project in the middle without
informing us why. This is the worst think which can be done.

> GRUB is becoming very interesting to me, if you don't mind having a

Nice to hear that!

> newbie around here, maybe making one question or two sometimes, then =
we

Sure thing!

> have a deal. :)

We have the deal!

Daniel

