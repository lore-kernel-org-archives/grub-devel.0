Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jBGZ0-0001xc-Fh
	for mharc-grub-devel@gnu.org; Mon, 09 Mar 2020 07:27:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48627)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <dkiper@net-space.pl>) id 1jBGYx-0001rD-QY
 for grub-devel@gnu.org; Mon, 09 Mar 2020 07:27:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <dkiper@net-space.pl>) id 1jBGYw-0007J2-Nl
 for grub-devel@gnu.org; Mon, 09 Mar 2020 07:27:11 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:54532)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
 (Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1jBGYw-0007IY-Ci
 for grub-devel@gnu.org; Mon, 09 Mar 2020 07:27:10 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:35752 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1945509AbgCIL1G convert rfc822-to-quoted-printable (ORCPT
 <rfc822;grub-devel@gnu.org>); Mon, 9 Mar 2020 12:27:06 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 9 Mar 2020 12:27:04 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
Message-ID: <20200309112704.o2tzxzx75zzy7tp5@tomti.i.net-space.pl>
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <CAEaD8JN_gsJSEv=U0GxeBcVjZ8FY4Vt1pTkpgaERsS-28KVjRw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: QUOTED-PRINTABLE
In-Reply-To: <CAEaD8JN_gsJSEv=U0GxeBcVjZ8FY4Vt1pTkpgaERsS-28KVjRw@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Mar 2020 11:27:13 -0000

On Fri, Mar 06, 2020 at 02:37:43PM +0100, Vladimir 'phcoder' Serbinenko=
 wrote:
> Le ven. 6 mars 2020 =E0 13:43, Daniel Kiper <dkiper@net-space.pl> a =E9=
crit :
>
> > Re-adding grub-devel@gnu.org...
> >
> > On Fri, Mar 06, 2020 at 12:44:05PM +0100, Vladimir 'phcoder' Serbin=
enko
> > wrote:
> > > Le ven. 6 mars 2020 =E0 12:42, Daniel Kiper <dkiper@net-space.pl>=
 a =E9crit
> > :
> > >
> > > > On Thu, Mar 05, 2020 at 03:22:31PM +0100, Vladimir 'phcoder' Se=
rbinenko
> > > > wrote:
> > > > > Please evaluate size increase for this. In the past passing f=
ile and
> > line
> > > > > number to grub_dprintf was a huge source of increased Kern an=
d core
> > size
> > > >
> > > > I think it does not matter much if we stop pretending that we s=
upport
> > > > small MBR gaps right now [1]. Does it?
> > > >
> > > There are still a lot of installations that used older tools and =
never
> > > reformatted. We still care about them
> >
> > If we go that way then we have to care about them by the end of the
> > universe. And this means more and more issues like [1]. If somebody
> > wants to use new GRUB then he/she have to reinstall the machine or
> > something like that. IMO we should not care about users who do not =
want
> > upgrade their machines or whatnot. Or at least their choices cannot
> > impact GRUB development too much. And I think that this MBR constra=
int
> > is hindering the project too much at this point. So, as above...
> >
> > Sorry for being blunt...
> >
> It does not. Core doesn't need to have everything and the kitchen sin=
k.
> It's small by design.

I am not saying that. I am saying that limitations of one ancient platf=
orm
should not make development of other platforms more difficult.

Daniel

