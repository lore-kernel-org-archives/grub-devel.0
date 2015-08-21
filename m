Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZSpr5-0005dy-LW
	for mharc-grub-devel@gnu.org; Fri, 21 Aug 2015 13:11:51 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46337)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZSpr3-0005ct-83
	for grub-devel@gnu.org; Fri, 21 Aug 2015 13:11:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZSpqz-0001Gc-UM
	for grub-devel@gnu.org; Fri, 21 Aug 2015 13:11:49 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:29170)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <konrad.wilk@oracle.com>) id 1ZSpqz-0001GG-NR
	for grub-devel@gnu.org; Fri, 21 Aug 2015 13:11:45 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t7LHBibi032582
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 17:11:44 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id t7LHBima031584
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL)
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 17:11:44 GMT
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id t7LHBiCV019582
	for <grub-devel@gnu.org>; Fri, 21 Aug 2015 17:11:44 GMT
Received: from l.oracle.com (/10.137.176.158)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 21 Aug 2015 10:11:43 -0700
Received: by l.oracle.com (Postfix, from userid 1000)
	id 1954B6A3C36; Fri, 21 Aug 2015 13:11:43 -0400 (EDT)
Date: Fri, 21 Aug 2015 13:11:43 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: GRUB release schedule?
Message-ID: <20150821171142.GM26663@l.oracle.com>
References: <20150720182245.GC14894@redhat.com>
 <55D7585B.7090508@fb.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <55D7585B.7090508@fb.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Fri, 21 Aug 2015 17:11:50 -0000

On Fri, Aug 21, 2015 at 09:56:59AM -0700, Josef Bacik wrote:
> On 07/20/2015 11:22 AM, Peter Jones wrote:
> >Hi everyone,
> >Is there a plan for when upcoming GNU GRUB releases will happen?
> >
> >As far as I can tell, the last official release on
> >ftp://ftp.gnu.org/gnu/grub/ was 2.00 on 28-Jun-2012, and the last beta
> >on http://alpha.gnu.org/pub/gnu/grub/ for the next version was
> >2.02~beta2 on 24-Dec-2013 .  There are (give or take) 471 patches
> >committed since that beta 18 months ago.
> >
> >In the mean time, nearly every Linux distro is shipping a package
> >derived from the 2.02~beta2 release plus some number of patches,
> >some from the upstream repo and some not, and it's cumbersome to rectify
> >which ones aren't upstream vs which ones have been fixed upstream with
> >/nearly/ the same patch, etc., with all the noise of so many patches
> >since the release.
> >
> >I suspect this would be better for a lot of GRUB users if releases
> >happened on a regular schedule, or if, relatively often (say once or
> >twice per year), a release schedule that spans several weeks and
> >organized some kind of alpha->beta->release progression were decided
> >upon and followed.
> >
> >So, can we make a release process that happens according to some regular
> >cadence?  What needs to be done to make regular releases happen?  Going
> >for years with the patch volume GRUB sees without doing a release is
> >really not good for anybody.
> >
> 
> I'd like to +1 this.  I think the tests are important for sure, but there's
> no reason we can't set a release cadence and at least cut an -rc1 and spend
> some time fixing up the test failures.  Facebook is going to be using grub2
> in our provisioning environment, we would like to have official builds
> rather than running from git.  Thanks,

What is the tests that are needed? Surely as different distros we could
pool some hardware together to make this work?

What do GRUB maintainers think are the top tests that are needed and
on what architectures? And do you have any ideas on how to automate it?
> 
> Josef
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

