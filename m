Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dBSZz-0005I8-5l
	for mharc-grub-devel@gnu.org; Thu, 18 May 2017 17:03:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dBSZw-0005Hj-Jt
	for grub-devel@gnu.org; Thu, 18 May 2017 17:03:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1dBSZt-0007oD-Gc
	for grub-devel@gnu.org; Thu, 18 May 2017 17:03:24 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:50309)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1dBSZt-0007nh-7g
	for grub-devel@gnu.org; Thu, 18 May 2017 17:03:21 -0400
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v4IL3HsM030905
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 May 2017 21:03:17 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v4IL3GHf026509
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 May 2017 21:03:17 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v4IL3Gqu003292;
	Thu, 18 May 2017 21:03:16 GMT
Received: from olila.local.net-space.pl (/10.175.244.137)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 May 2017 14:03:16 -0700
Date: Thu, 18 May 2017 23:03:12 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: [PATCH] sparc64: close cdboot ihandle
Message-ID: <20170518210312.GG30364@olila.local.net-space.pl>
References: <873374165dbf92cae0765dbef1067b633f2fecfa.1494553058.git.eric.snowberg@oracle.com>
	<20170512091620.GW30364@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170512091620.GW30364@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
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
X-List-Received-Date: Thu, 18 May 2017 21:03:25 -0000

On Fri, May 12, 2017 at 11:16:20AM +0200, Daniel Kiper wrote:
> On Thu, May 11, 2017 at 06:42:23PM -0700, Eric Snowberg wrote:
> > The ihandle is left open with a cd-core image.  This will cause a delay
> > booting grub from a virtual cdrom in a LDOM.  It will also cause problems
> > as Linux boots, since it expects the ihandle to be closed during init.
> >
> > Orabug: 25911275
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Committed...

Daniel

