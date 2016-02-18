Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWRh0-0004RK-MM
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 11:44:38 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55961)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWRgy-0004OE-2O
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:44:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWRgu-0003HU-2b
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:44:36 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:47799)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWRgt-0003HO-Nb
	for grub-devel@gnu.org; Thu, 18 Feb 2016 11:44:31 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1IGiQRC006053
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 18 Feb 2016 16:44:26 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1IGiQ7Q002432
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 18 Feb 2016 16:44:26 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u1IGiQqL029559;
	Thu, 18 Feb 2016 16:44:26 GMT
Received: from olila.local.net-space.pl (/10.175.243.210)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Feb 2016 08:44:25 -0800
Date: Thu, 18 Feb 2016 17:44:21 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v3 10/10] xen: add capability to load p2m list outside of
	kernel mapping
Message-ID: <20160218164421.GF3482@olila.local.net-space.pl>
References: <1455729577-23702-1-git-send-email-jgross@suse.com>
	<1455729577-23702-11-git-send-email-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1455729577-23702-11-git-send-email-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: grub-devel@gnu.org, phcoder@gmail.com, mchang@suse.com,
	xen-devel@lists.xen.org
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
X-List-Received-Date: Thu, 18 Feb 2016 16:44:37 -0000

On Wed, Feb 17, 2016 at 06:19:37PM +0100, Juergen Gross wrote:
> Modern pvops linux kernels support a p2m list not covered by the
> kernel mapping. This capability is flagged by an elf-note specifying
> the virtual address the kernel is expecting the p2m list to be mapped
> to.
>
> In case the elf-note is set by the kernel don't place the p2m list
> into the kernel mapping, but map it to the given address. This will
> allow to support domains with larger memory, as the kernel mapping is
> limited to 2GB and a domain with huge memory in the TB range will have
> a p2m list larger than this.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

