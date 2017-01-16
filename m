Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cT4HH-0002gu-1q
	for mharc-grub-devel@gnu.org; Mon, 16 Jan 2017 05:12:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60902)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cT4HD-0002gH-Q7
	for grub-devel@gnu.org; Mon, 16 Jan 2017 05:12:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cT4H8-0008Ln-SW
	for grub-devel@gnu.org; Mon, 16 Jan 2017 05:12:35 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:42940)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cT4H8-0008L0-Ib
	for grub-devel@gnu.org; Mon, 16 Jan 2017 05:12:30 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v0GACQ5h017408
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 16 Jan 2017 10:12:26 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v0GACQIN003379
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 16 Jan 2017 10:12:26 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v0GACPAG011816;
	Mon, 16 Jan 2017 10:12:25 GMT
Received: from olila.local.net-space.pl (/10.175.248.12)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 16 Jan 2017 02:12:25 -0800
Date: Mon, 16 Jan 2017 11:12:19 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Lin, Keng-Yu (HPS OE-Linux TDC)" <keng-yu.lin@hpe.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"phcoder@gmail.com" <phcoder@gmail.com>,
	"mchang@suse.com" <mchang@suse.com>,
	"Lin, Ken (HPS OE-Linux TDC)" <ken.lin@hpe.com>,
	"Knippers, Linda" <linda.knippers@hpe.com>,
	"Ruan, Michael (HPS OE-Linux/VMware TDC)" <michael.ruan@hpe.com>,
	"Chang, Clay (HPS OE-Linux TDC)" <clayc@hpe.com>
Subject: Re: [PATCH v2 0/9] Add UEFI HTTP Boot support for IPv4 and IPv6
Message-ID: <20170116101219.GO23864@olila.local.net-space.pl>
References: <1482483252-8710-1-git-send-email-kengyu@hpe.com>
	<TU4PR84MB0254541DEC7F767D9244282BAB7D0@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <TU4PR84MB0254541DEC7F767D9244282BAB7D0@TU4PR84MB0254.NAMPRD84.PROD.OUTLOOK.COM>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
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
X-List-Received-Date: Mon, 16 Jan 2017 10:12:36 -0000

Hi Keng-Yu,

Sorry for late reply but I clearing my backlog after long vacation.

On Mon, Jan 16, 2017 at 09:07:53AM +0000, Lin, Keng-Yu (HPS OE-Linux TDC) wrote:
> Hi there,
>   There has been a while since the patchset is sent. There is no comment so far.
>   Wonder if it is in a good shape and will be merged soon?
>
>     Thanks for the reviewing effort. :-)

Thank you for doing the work. Unfortunately it is too late to put it
into 2.02 release (I hope it will happen at the end of February or at
beginning of March). I am adding this patch set to review after release.
Please be patient.

Daniel

