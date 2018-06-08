Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fREo4-00081a-9g
	for mharc-grub-devel@gnu.org; Fri, 08 Jun 2018 06:39:46 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50013)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fREo2-00081N-Dm
	for grub-devel@gnu.org; Fri, 08 Jun 2018 06:39:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fREny-0003Un-7x
	for grub-devel@gnu.org; Fri, 08 Jun 2018 06:39:42 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:35492)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fREnx-0003UK-Tv
	for grub-devel@gnu.org; Fri, 08 Jun 2018 06:39:38 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w58AZkfI173016; Fri, 8 Jun 2018 10:39:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2017-10-26;
	bh=7zPZkJ/TRH+Gu2vUPN0uLGBwXnj5mSNDHUZYIE2YhAU=;
	b=Rsguokl8o0NPR2yK8FQmVx1Z5OgyZj34u1zZ8ZBc5tJhmjgiXiHBNjYmSghFf55MyQHW
	GkIZdbaXkwQ1c3ib2B3hDvpe3vCSWwdHuvc00YDOeBADknN/84me9wVxVbWekI/G2KVc
	EppzxKPtAsMz/987wvOHevdCke7xnGXa/FbmTP/ADh6OfRTq+esGyXfnmVeXc6wIRB9Q
	F3955dwb19/DqGS2dVxUH2cUgMDkxy98gDLcrro2PVrSgvFpYWP4RCJ0YWhyf/Zqzmt3
	qgR61ru0qPGztRaG4nFoonAtOQsTp2NWyW0yTSkjvQfhcZZ8OQvsUetcHHor9gAHnBgH
	WQ== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2jbvypvdxv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 08 Jun 2018 10:39:34 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w58AdXVY025056
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 8 Jun 2018 10:39:33 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w58AdWUA024088;
	Fri, 8 Jun 2018 10:39:32 GMT
Received: from olila.local.net-space.pl (/10.175.218.66)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Jun 2018 03:39:31 -0700
Date: Fri, 8 Jun 2018 12:39:28 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Subject: Re: [PATCH v2] multiboot2: clarify usage of the address tag
Message-ID: <20180608103928.GB20016@olila.local.net-space.pl>
References: <20180607155906.14304-1-roger.pau@citrix.com>
	<20180608093552.GA20016@olila.local.net-space.pl>
	<20180608100822.ignnluc6ampugw6z@mac>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20180608100822.ignnluc6ampugw6z@mac>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8917
	signatures=668702
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1805220000 definitions=main-1806080123
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp2120.oracle.com id
	w58AZkfI173016
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Fri, 08 Jun 2018 10:39:43 -0000

On Fri, Jun 08, 2018 at 12:08:22PM +0200, Roger Pau Monn=E9 wrote:
> On Fri, Jun 08, 2018 at 11:35:52AM +0200, Daniel Kiper wrote:
> > On Thu, Jun 07, 2018 at 05:59:06PM +0200, Roger Pau Monne wrote:
> > > Add a note to spell out that if the address tag is not present the
> > > file should be loaded using the elf header.
> > >
> > > Signed-off-by: Roger Pau Monn=E9 <roger.pau@citrix.com>
> > > ---
> > > Cc: Daniel Kiper <daniel.kiper@oracle.com>
> > > Cc: xen-devel@lists.xenproject.org
> > > ---
> > > Changes since v1:
> > >  - s/elf/@sc{elf}/
> > >  - s/Multiboot/Multiboot2/
> > > ---
> > >  doc/multiboot.texi | 6 ++++++
> > >  1 file changed, 6 insertions(+)
> > >
> > > diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> > > index 2e2d7e74a..3c797787c 100644
> > > --- a/doc/multiboot.texi
> > > +++ b/doc/multiboot.texi
> > > @@ -509,6 +509,12 @@ assumes that no bss segment is present.
> > >
> > >  @end table
> > >
> > > +Note: This information does not need to be provided if the kernel =
image
> > > +is in @sc{elf} format, but it must be provided if the image is in =
a.out
> > > +format or in some other format. Compliant boot loaders must be abl=
e to
> > > +load images that are either in @sc{elf} format or contain the addr=
ess
> > > +tag embedded in the Multiboot2 header.
> > > +
> >
> > Now it is better. However, there is a lack of information that this t=
ag
> > should be preferred over the relevant data provided in the ELF header=
 if
> > both are available in the image. This have to be clear like it is in
> > Multiboot spec.
>
> Would you be OK with adding the following sentence at the end:
>
> "When the address tag is present it must be used in order to load the
> image, regardless of whether an @sc{elf} header is also present."

I would put this as a second sentence in note, just after "... some
other format." However, then probably last sentence should be rephrased
a bit.

Daniel

