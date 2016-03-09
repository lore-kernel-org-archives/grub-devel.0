Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1addhd-0000mo-O4
	for mharc-grub-devel@gnu.org; Wed, 09 Mar 2016 07:59:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43113)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1adbfp-0001CH-91
	for grub-devel@gnu.org; Wed, 09 Mar 2016 05:49:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1adbfl-0002mS-5O
	for grub-devel@gnu.org; Wed, 09 Mar 2016 05:49:01 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:21607)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1adbfk-0002mO-Tz
	for grub-devel@gnu.org; Wed, 09 Mar 2016 05:48:57 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u29Amk4x022279
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Mar 2016 10:48:46 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u29AmkCV002014
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Wed, 9 Mar 2016 10:48:46 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u29Amjwn017159;
	Wed, 9 Mar 2016 10:48:45 GMT
Received: from olila.local.net-space.pl (/10.175.200.144)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 09 Mar 2016 02:48:44 -0800
Date: Wed, 9 Mar 2016 11:48:38 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: xen-devel@lists.xenproject.org, grub-devel@gnu.org
Subject: Re: [GRUB2 PATCH v3 0/4] multiboot2: Add two extensions
Message-ID: <20160309104838.GK3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
X-Mailman-Approved-At: Wed, 09 Mar 2016 07:58:59 -0500
Cc: jgross@suse.com, eric.snowberg@oracle.com, arvidjaar@gmail.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	cardoe@cardoe.com, pgnet.dev@gmail.com, roy.franz@linaro.org,
	ning.sun@intel.com, david.vrabel@citrix.com, jbeulich@suse.com,
	phcoder@gmail.com, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com,
	fu.wei@linaro.org, seth.goldberg@oracle.com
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
X-List-Received-Date: Wed, 09 Mar 2016 10:49:02 -0000

On Wed, Mar 02, 2016 at 05:51:36PM +0100, Daniel Kiper wrote:
> Hi,
>
> This patch series:
>   - enables EFI boot services usage in loaded images
>     by multiboot2 protocol,
>   - add support for multiboot2 protocol compatible
>     relocatable images.
>
> Earlier versions of this patch series are extensively tested
> and used internally at least in Oracle. It should be mentioned
> that this release does not change any functionality introduced
> by earlier releases. It just takes into account comments posted
> by various people.
>
> Hmmm... Ugh... Cough... Is it possible to get this stuff
> into 2.02 train?

Andrei, Vladimir, ping?

Daniel

