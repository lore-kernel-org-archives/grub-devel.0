Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d96gj-0006DM-Eq
	for mharc-grub-devel@gnu.org; Fri, 12 May 2017 05:16:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54352)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1d96gh-0006DF-MW
	for grub-devel@gnu.org; Fri, 12 May 2017 05:16:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1d96ge-0003yp-I3
	for grub-devel@gnu.org; Fri, 12 May 2017 05:16:39 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:24062)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1d96ge-0003x5-7a
	for grub-devel@gnu.org; Fri, 12 May 2017 05:16:36 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v4C9GVPZ009987
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 12 May 2017 09:16:31 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.13.8/8.14.4) with ESMTP id v4C9GVxw005746
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 12 May 2017 09:16:31 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v4C9GUwx026179;
	Fri, 12 May 2017 09:16:30 GMT
Received: from olila.local.net-space.pl (/10.175.240.119)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 12 May 2017 02:16:30 -0700
Date: Fri, 12 May 2017 11:16:20 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: [PATCH] sparc64: close cdboot ihandle
Message-ID: <20170512091620.GW30364@olila.local.net-space.pl>
References: <873374165dbf92cae0765dbef1067b633f2fecfa.1494553058.git.eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <873374165dbf92cae0765dbef1067b633f2fecfa.1494553058.git.eric.snowberg@oracle.com>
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
X-List-Received-Date: Fri, 12 May 2017 09:16:40 -0000

On Thu, May 11, 2017 at 06:42:23PM -0700, Eric Snowberg wrote:
> The ihandle is left open with a cd-core image.  This will cause a delay
> booting grub from a virtual cdrom in a LDOM.  It will also cause problems
> as Linux boots, since it expects the ihandle to be closed during init.
>
> Orabug: 25911275
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

