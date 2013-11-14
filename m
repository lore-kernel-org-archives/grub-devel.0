Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VgsQL-0002Kq-4e
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2013 03:37:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39405)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VgsQF-0002KI-8C
	for grub-devel@gnu.org; Thu, 14 Nov 2013 03:37:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VgsQA-0002Km-UX
	for grub-devel@gnu.org; Thu, 14 Nov 2013 03:37:07 -0500
Received: from smtp02.citrix.com ([66.165.176.63]:19609)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <Ian.Campbell@citrix.com>) id 1VgsQA-0002Kd-Q1
	for grub-devel@gnu.org; Thu, 14 Nov 2013 03:37:02 -0500
X-IronPort-AV: E=Sophos;i="4.93,698,1378857600"; d="scan'208";a="71824857"
Received: from accessns.citrite.net (HELO FTLPEX01CL03.citrite.net)
	([10.9.154.239])
	by FTLPIPO02.CITRIX.COM with ESMTP; 14 Nov 2013 08:37:02 +0000
Received: from ukmail1.uk.xensource.com (10.80.16.128) by smtprelay.citrix.com
	(10.13.107.80) with Microsoft SMTP Server id 14.2.342.4;
	Thu, 14 Nov 2013 03:37:01 -0500
Received: from gateway-cbg.eng.citrite.net ([10.80.16.17] helo=[127.0.0.1])	by
	ukmail1.uk.xensource.com with esmtp (Exim 4.69)	(envelope-from
	<Ian.Campbell@citrix.com>)	id 1VgsQ9-0007Iq-DO;
	Thu, 14 Nov 2013 08:37:01 +0000
Message-ID: <1384418221.7059.30.camel@dagon.hellion.org.uk>
Subject: Re: [Xen-devel] pvgrub2 is merged
From: Ian Campbell <Ian.Campbell@citrix.com>
To: Vladimir =?UTF-8?Q?=27=CF=86-coder/phcoder=27?= Serbinenko
	<phcoder@gmail.com>
Date: Thu, 14 Nov 2013 08:37:01 +0000
In-Reply-To: <5283C406.7010708@gmail.com>
References: <527EA084.6000706@gmail.com>
	<1384360619.29080.0.camel@kazak.uk.xensource.com>
	<5283C406.7010708@gmail.com>
Organization: Citrix Systems, Inc.
Content-Type: text/plain; charset="UTF-8"
X-Mailer: Evolution 3.4.4-4+b1 
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-DLP: MIA1
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 66.165.176.63
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>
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
X-List-Received-Date: Thu, 14 Nov 2013 08:37:11 -0000

On Wed, 2013-11-13 at 19:25 +0100, Vladimir '=CF=86-coder/phcoder' Serbinen=
ko
wrote:
> On 13.11.2013 17:36, Ian Campbell wrote:
> > On Sat, 2013-11-09 at 21:52 +0100, Vladimir '=CF=86-coder/phcoder' Serb=
inenko
> > wrote:
> >> Hello, all. pvgrub2 has just became part of upstream grub as ports i38=
6-xen and x86_64-xen.
> >> http://git.savannah.gnu.org/cgit/grub.git
> >=20
> > I was just talking to some folks here and we thought this might make an
> > interesting topic for a talk at fosdem e.g. in the virt and iaas room.
> > http://lists.xen.org/archives/html/xen-devel/2013-10/msg01824.html
> > http://www.xenproject.org/about/events/viewevent/74-fosdem-2014-virtual=
ization-and-iaas-devroom.html
> >=20
> > I guess you have some interesting war stories from doing a pv port and
> > all the kexec/launching stuff?
> >=20
> Yes, I can give a talk. Even though it's not clear to me what yet what
> the contents will be.

AFAICT you did this port with only a pretty minimal amount of input from
Xen developers, xen-devel, etc which is pretty impressive. I thought you
might have some interesting insights into some of the murkier corners of
the Xen PV architecture, things that were easier/harder than expected,
perhaps some general thoughts or advice on doing a PV OS port etc.

>  Does giving a talk gives right to stay at student
> campus there? (it's the case for some conferences but not all)

I can't find the reference but I seem to remember seeing somewhere that
fosdem offer neither travel not accommodation subsidies.

Also, this is a devroom rather than main track. When I've given a
devroom talk in the past it was never suggested to me, but I also never
asked.

Ian.


