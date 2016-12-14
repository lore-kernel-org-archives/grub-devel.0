Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cH9Uw-0004n8-Cq
	for mharc-grub-devel@gnu.org; Wed, 14 Dec 2016 08:21:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34342)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cH9Uu-0004lt-OR
	for grub-devel@gnu.org; Wed, 14 Dec 2016 08:21:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cH9Up-0001Lg-Sv
	for grub-devel@gnu.org; Wed, 14 Dec 2016 08:21:28 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:41979)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cH9Up-0001Kj-JS
	for grub-devel@gnu.org; Wed, 14 Dec 2016 08:21:23 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id uBEDLH7e016787
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 14 Dec 2016 13:21:17 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.13.8/8.14.4) with ESMTP id uBEDLHSb027926
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 14 Dec 2016 13:21:17 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id uBEDLEvd025580;
	Wed, 14 Dec 2016 13:21:15 GMT
Received: from olila.local.net-space.pl (/10.175.170.104)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 14 Dec 2016 05:21:14 -0800
Date: Wed, 14 Dec 2016 14:21:09 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org, xen-devel@lists.xenproject.org
Cc: andrew.cooper3@citrix.com, arvidjaar@gmail.com, eric.snowberg@oracle.com, 
	jgross@suse.com, konrad.wilk@oracle.com, phcoder@gmail.com,
	seth.goldberg@oracle.com, tsoome@me.com, cardoe@cardoe.com
Subject: Re: [MULTIBOOT2 DOC PATCH v3 00/13] multiboot2: Update documentation
Message-ID: <20161214132109.GM25118@olila.local.net-space.pl>
References: <1481064781-16949-1-git-send-email-daniel.kiper@oracle.com>
	<20161209125713.GC19156@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20161209125713.GC19156@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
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
X-List-Received-Date: Wed, 14 Dec 2016 13:21:29 -0000

On Fri, Dec 09, 2016 at 01:57:13PM +0100, Daniel Kiper wrote:
> On Tue, Dec 06, 2016 at 11:52:48PM +0100, Daniel Kiper wrote:
> > Hi,
> >
> > This updated patch series adds description of the Multiboot2 protocol new
> > features and fixes some issues found here and there.
> >
> > It applies to multiboot2 branch in GRUB2 git tree.
> >
> > Here is short list of changes since v2:
> >   - new patches: 01, 02,
> >   - changed patches: 07.
>
> If there are no more objections then I will apply this patch series at
> the beginning of next week.

Applied! Happy reading...

Daniel

