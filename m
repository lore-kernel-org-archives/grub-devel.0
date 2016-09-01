Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bfZtP-0001eW-Rz
	for mharc-grub-devel@gnu.org; Thu, 01 Sep 2016 17:51:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33118)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bfZtN-0001e8-F7
	for grub-devel@gnu.org; Thu, 01 Sep 2016 17:51:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bfZtJ-00075M-9Y
	for grub-devel@gnu.org; Thu, 01 Sep 2016 17:51:24 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:35334)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1bfZtJ-000758-0j
	for grub-devel@gnu.org; Thu, 01 Sep 2016 17:51:21 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u81LpABW001043
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 1 Sep 2016 21:51:10 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u81Lp99C025335
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 1 Sep 2016 21:51:09 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u81Lp8Fk025824;
	Thu, 1 Sep 2016 21:51:08 GMT
Received: from olila.local.net-space.pl (/10.175.168.49)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 01 Sep 2016 14:51:07 -0700
Date: Thu, 1 Sep 2016 23:51:03 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Julien Grall <julien.grall@arm.com>
Cc: grub-devel@gnu.org, fu.wei@linaro.org, linaro-uefi@lists.linaro.org,
	xen-devel@lists.xensource.com, jcm@redhat.com,
	leif.lindholm@linaro.org, sstabellini@kernel.org
Subject: Re: [PATCH v6 0/4] arm64, xen: add xen_boot support into grup-mkconfig
Message-ID: <20160901215103.GI20645@olila.local.net-space.pl>
References: <1469524423-7082-1-git-send-email-fu.wei@linaro.org>
	<5ecbd508-55b6-affe-73d9-8624b5b46b59@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5ecbd508-55b6-affe-73d9-8624b5b46b59@arm.com>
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
X-List-Received-Date: Thu, 01 Sep 2016 21:51:26 -0000

Hey Julien,

On Thu, Sep 01, 2016 at 01:47:05PM +0100, Julien Grall wrote:
> Hi Daniel,
>
> I have heard you became co-maintainer of GRUB. Congratulations for that :).

Thanks a lot!

> We have a couple series (this series and [1]) to allow grub booting
> Xen on ARM that have been waiting on the GRUB ML for a while to be
> pushed.
>
> Those patches have been tested and already integrated in some
> distributions. It would be nice to get them in GRUB upstream.

As I can see at least some of them listed here:
https://docs.google.com/document/d/1O6wveo1_WsAyEHMD041xMYvhDTDp3jQYzmqkgBx57HM/

So, this is good sign. Currently, we are agreeing what should be
taken into 2.02 train. We are considering just most important things
and fixes. Hence, I am not able to promise that we include in 2.02
all ARM patches mentioned by you if they are not on the above list
right now. However, if it does not happen I will put them on the
list for release after 2.02 (assuming that they are OK).

> Would it be possible for you to take a look?

Sure thing. However, I am working on some stuff for Xen 4.8 and as
you may know deadline is quite close. So, I will take care of
GRUB2 things in the second half of September. Stay tuned...

Daniel

