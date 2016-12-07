Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cEgr2-0003dH-FP
	for mharc-grub-devel@gnu.org; Wed, 07 Dec 2016 13:22:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51478)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cEgr0-0003d3-02
	for grub-devel@gnu.org; Wed, 07 Dec 2016 13:22:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cEgqq-0000V4-No
	for grub-devel@gnu.org; Wed, 07 Dec 2016 13:22:01 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:37336)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cEgqq-0000Um-FK
	for grub-devel@gnu.org; Wed, 07 Dec 2016 13:21:56 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uB7ILlJt030255
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 7 Dec 2016 18:21:48 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id uB7ILlC8022768
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 7 Dec 2016 18:21:47 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id uB7ILkNx007330;
	Wed, 7 Dec 2016 18:21:46 GMT
Received: from olila.local.net-space.pl (/10.175.171.173)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 07 Dec 2016 10:21:45 -0800
Date: Wed, 7 Dec 2016 19:21:40 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org,
	andrew.cooper3@citrix.com, arvidjaar@gmail.com,
	eric.snowberg@oracle.com, jgross@suse.com, phcoder@gmail.com,
	seth.goldberg@oracle.com, tsoome@me.com
Subject: Re: [MULTIBOOT2 DOC PATCH v3 07/13] multiboot2: Add description of
	support for EFI boot services
Message-ID: <20161207182140.GE15286@olila.local.net-space.pl>
References: <1481064781-16949-1-git-send-email-daniel.kiper@oracle.com>
	<1481064781-16949-8-git-send-email-daniel.kiper@oracle.com>
	<20161207143354.GD22961@x230.dumpdata.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20161207143354.GD22961@x230.dumpdata.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Wed, 07 Dec 2016 18:22:07 -0000

On Wed, Dec 07, 2016 at 09:33:55AM -0500, Konrad Rzeszutek Wilk wrote:
> ..snip..
> > --- a/doc/multiboot.texi
> > +++ b/doc/multiboot.texi
> > @@ -528,6 +528,66 @@ The physical address to which the boot loader should jump in order to
> >  start running the operating system.
> >  @end table
> >
> > +@subsection EFI i386 entry address tag of Multiboot2 header
> > +
> > +@example
> > +@group
> > +        +-------------------+
> > +u16     | type = 8          |
> > +u16     | flags             |
>
>
> Would it make sense to describe what 'flags' should contain? Or at least
> if there is nothing yet there mention that the value is ignored and
> should be zero?

'flags' is generic field and it is described earlier in the document.

Daniel

