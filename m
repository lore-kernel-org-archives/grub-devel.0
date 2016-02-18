Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aWLu3-0003Sa-RU
	for mharc-grub-devel@gnu.org; Thu, 18 Feb 2016 05:33:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56802)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWLu0-0003Mp-GN
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:33:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWLtx-00085a-87
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:33:40 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:20040)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aWLtx-00085U-16
	for grub-devel@gnu.org; Thu, 18 Feb 2016 05:33:37 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1IAXZ8R008739
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 18 Feb 2016 10:33:36 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1IAXZKY005379
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 18 Feb 2016 10:33:35 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1IAXZTA024976;
	Thu, 18 Feb 2016 10:33:35 GMT
Received: from olila.local.net-space.pl (/10.175.243.210)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Feb 2016 02:33:35 -0800
Date: Thu, 18 Feb 2016 11:33:31 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v3 04/10] xen: synchronize xen header
Message-ID: <20160218103331.GZ3482@olila.local.net-space.pl>
References: <1455729577-23702-1-git-send-email-jgross@suse.com>
	<1455729577-23702-5-git-send-email-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1455729577-23702-5-git-send-email-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Thu, 18 Feb 2016 10:33:42 -0000

On Wed, Feb 17, 2016 at 06:19:31PM +0100, Juergen Gross wrote:
> Get actual version of include/xen/xen.h from the Xen repository in
> order to be able to use constants defined there.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

