Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUIyM-0001n8-42
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2016 14:01:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34775)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aUIyI-0001mY-Od
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:01:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aUIyF-0007aY-Gq
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:01:38 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:33115)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aUIyF-0007ZR-AC
	for grub-devel@gnu.org; Fri, 12 Feb 2016 14:01:35 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1CJ1Qh9028680
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 12 Feb 2016 19:01:27 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id u1CJ1QNN010197
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Fri, 12 Feb 2016 19:01:26 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1CJ1QDr019935;
	Fri, 12 Feb 2016 19:01:26 GMT
Received: from olila.local.net-space.pl (/10.175.239.208)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 12 Feb 2016 11:01:25 -0800
Date: Fri, 12 Feb 2016 20:01:19 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko"
	<phcoder@gmail.com>
Subject: Re: [PATCH v2 2/6] relocator: Do not use memory region if its starta
	is smaller than size
Message-ID: <20160212190119.GK3482@olila.local.net-space.pl>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-3-git-send-email-daniel.kiper@oracle.com>
	<56BDF2F7.8040908@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <56BDF2F7.8040908@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp1040.oracle.com id
	u1CJ1Qh9028680
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org, ian.campbell@citrix.com,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com, wei.liu2@citrix.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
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
X-List-Received-Date: Fri, 12 Feb 2016 19:01:40 -0000

On Fri, Feb 12, 2016 at 03:57:59PM +0100, Vladimir '=CF=86-coder/phcoder'=
 Serbinenko wrote:
> Applied, thanks

Thanks but here http://lists.gnu.org/archive/html/grub-devel/2015-07/msg0=
0100.html
Andrei and later here http://lists.gnu.org/archive/html/grub-devel/2015-1=
1/msg00110.html
you expressed concerns that patch is wrong and it should be fixed. Does a=
nything have changed?

Daniel

