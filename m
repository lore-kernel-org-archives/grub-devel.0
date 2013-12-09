Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VpzUS-0006Jq-1M
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 06:59:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42511)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1VpzUI-00066d-0b
	for grub-devel@gnu.org; Mon, 09 Dec 2013 06:59:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1VpzU8-0005uR-6Y
	for grub-devel@gnu.org; Mon, 09 Dec 2013 06:58:57 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:22539)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1VpzU7-0005uK-Vp
	for grub-devel@gnu.org; Mon, 09 Dec 2013 06:58:48 -0500
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id rB9BwiZb006078
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 9 Dec 2013 11:58:45 GMT
Received: from userz7021.oracle.com (userz7021.oracle.com [156.151.31.85])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	rB9Bwg9R008052
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Mon, 9 Dec 2013 11:58:43 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by userz7021.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	rB9Bwf8W001406; Mon, 9 Dec 2013 11:58:41 GMT
Received: from olila.local.net-space.pl (/89.174.63.77)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 09 Dec 2013 03:58:41 -0800
Date: Mon, 9 Dec 2013 12:58:36 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko"
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] [PATCH, RFC] Allow running with non-terminated boot
	services in multiboot2
Message-ID: <20131209115836.GE3916@olila.local.net-space.pl>
References: <52A302C1.2080202@gmail.com>
	<20131209084003.GA32680@router-fw-old.local.net-space.pl>
	<52A58BD1.90008@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <52A58BD1.90008@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	rB9BwiZb006078
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
	Daniel Kiper <dkiper@net-space.pl>,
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
X-List-Received-Date: Mon, 09 Dec 2013 11:59:06 -0000

On Mon, Dec 09, 2013 at 10:22:25AM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> On 09.12.2013 09:40, Daniel Kiper wrote:
> > On Sat, Dec 07, 2013 at 12:13:05PM +0100, Vladimir '??-coder/phcoder'=
 Serbinenko wrote:
> >> Patch to spec and GRUB attached.
> >> @ xen: don't forget to put wlan card to sleep when you finish boot s=
ervices
> >
> > Thank you for your work. At first sight it looks quite nice but I am =
not able
> > to do tests right now. I am going to continue my work on GRUB2/EFI st=
uff for
> > Xen at the beginning of next year.
> >
> Can you confirm that that's what you want? I'd like it to make into 2.0=
2
> release but it would be useless if it's not what you want.

Just one nitpick. FinishBootServices() should be replaced by ExitBootServ=
ices()
in doc/multiboot.texi file.

Yes, it is what I want but I think that it will be nice to test this new =
feature.
However, I am busy right now and I am not able to do that. When are you
going to make 2.02 release?

Daniel

