Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bzlpb-0005GP-0Z
	for mharc-grub-devel@gnu.org; Thu, 27 Oct 2016 10:38:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bzlpY-0005Ek-L3
	for grub-devel@gnu.org; Thu, 27 Oct 2016 10:38:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bzlpU-0006Oc-Le
	for grub-devel@gnu.org; Thu, 27 Oct 2016 10:38:56 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:51988)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1bzlpU-0006NL-FO
	for grub-devel@gnu.org; Thu, 27 Oct 2016 10:38:52 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u9REcm2G011354
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 27 Oct 2016 14:38:48 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id u9REclIO019182
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 27 Oct 2016 14:38:47 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u9REcjps013861;
	Thu, 27 Oct 2016 14:38:46 GMT
Received: from olila.local.net-space.pl (/10.175.192.85)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 27 Oct 2016 07:38:44 -0700
Date: Thu, 27 Oct 2016 16:38:40 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: jgross@suse.com, phcoder@gmail.com, mchang@suse.com,
	xen-devel@lists.xen.org, grub-devel@gnu.org
Subject: Re: [Xen-devel] [PATCH v7 00/11] grub-xen: support booting huge
	pv-domains
Message-ID: <20161027143840.GV24377@olila.local.net-space.pl>
References: <1456997896-14063-1-git-send-email-jgross@suse.com>
	<5734163F.6010801@suse.com> <577A3B6D.7060509@suse.com>
	<20160704105339.GU24249@olila.local.net-space.pl>
	<4ac984e2-9a8a-a2d3-dc49-877337701711@suse.com>
	<20161017065258.GA23035@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20161017065258.GA23035@router-fw-old.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Thu, 27 Oct 2016 14:38:57 -0000

Hi Juergen,

On Mon, Oct 17, 2016 at 08:52:58AM +0200, Daniel Kiper wrote:
> On Tue, Oct 11, 2016 at 04:00:58PM +0200, Juergen Gross wrote:
> > On 04/07/16 12:53, Daniel Kiper wrote:
> > > On Mon, Jul 04, 2016 at 12:33:17PM +0200, Juergen Gross wrote:
> > >> On 12/05/16 07:35, Juergen Gross wrote:
> > >>> Gentle ping...
> > >>
> > >> Okay, now 4 months since posting the last version. Could it please be
> > >> included in a more timely manner?
> > >
> > > Juergen and others, please be patient a bit longer. GNU, current maintainer,
> > > others and I are working on improving GRUB2 maintenance. It will take some
> > > time (2-4 weeks). We will drop more info when everything is established.
> > >
> > > Stay tuned...
> >
> > Okay, 14 weeks have passed since then. Anything new?
>
> I am clearing my backlog and I am going to commit all waiting patches,
> including yours, in 2-3 weeks. Sorry for delays.

Applied... Sorry that you waited so long.

Daniel

