Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWM2x-0000jX-8W
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 05:42:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58989)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWM2v-0000hY-8u
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:42:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWM2s-0002LC-2E
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:42:53 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:20576)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWM2r-0002L5-PI
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:42:49 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1IAgh0h003015
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 18 Feb 2016 10:42:43 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1IAgh0Q028085
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 18 Feb 2016 10:42:43 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u1IAgVE7013752;
	Thu, 18 Feb 2016 10:42:42 GMT
Received: from olila.local.net-space.pl (/10.175.243.210)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Feb 2016 02:42:31 -0800
Date: Thu, 18 Feb 2016 11:42:27 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v3 06/10] xen: factor out allocation of special pages
	into separate function
Message-ID: <20160218104227.GB3482@olila.local.net-space.pl>
References: <1455729577-23702-1-git-send-email-jgross@suse.com>
	<1455729577-23702-7-git-send-email-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1455729577-23702-7-git-send-email-jgross@suse.com>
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
X-List-Received-Date: Thu, 18 Feb 2016 10:42:54 -0000

On Wed, Feb 17, 2016 at 06:19:33PM +0100, Juergen Gross wrote:
> Do the allocation of special pages (start info, console and xenbus
> ring buffers) in a separate function. This will allow to do the
> allocation at different times of the boot preparations depending on
> the features the kernel is supporting.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

