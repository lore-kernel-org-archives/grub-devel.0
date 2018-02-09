Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ek7sa-00060u-N4
	for mharc-grub-devel@gnu.org; Fri, 09 Feb 2018 07:34:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59768)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ek7sY-0005z0-EQ
	for grub-devel@gnu.org; Fri, 09 Feb 2018 07:34:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ek7sS-0008JC-GC
	for grub-devel@gnu.org; Fri, 09 Feb 2018 07:34:10 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:35460)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1ek7sR-0008I0-B4
	for grub-devel@gnu.org; Fri, 09 Feb 2018 07:34:04 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w19CVhMB011901; Fri, 9 Feb 2018 12:33:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=+BJ3mo9pJIS8QAtFVPvBcEkRT5mIPCu4ZduHXZz3rtg=;
	b=dj2RVrVpcpBk/x9lMqvNaeGRsIQ9O2QWC5h8WUptaaEm9QG2CNTZakVwM/MMyWywf8jV
	bLUsgFT+K2ViSxw7oBc8TmR+2ORX9UzMF/m3CuUW+fRl7EdGMZHcRC3485JOUuF69IrM
	XVPJQ96yrUWzbavI1eEyGvA1KMkXNVAL1WyeXVekAgmZ9oXGObJk68126VLVKE6DxLyq
	IdkQGlkWB0o25vJQ2REXft5B6lpy70TzT2ldNujoV1xK+gTIJUQ5p69Lp0/NWgIBA50q
	qhnDoDK/WCtl9KfEw3ZsihkdOKVve8ao1q5VK6mooM4JznCaIBE/pntnNZhrNJL8oGbH
	WQ== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2g1bmsg1bd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 09 Feb 2018 12:33:59 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w19CXvoe013914
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Fri, 9 Feb 2018 12:33:58 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w19CXue7019517;
	Fri, 9 Feb 2018 12:33:57 GMT
Received: from olila.local.net-space.pl (/10.175.188.121)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 09 Feb 2018 04:33:56 -0800
Date: Fri, 9 Feb 2018 13:33:52 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH V2] sparc64: fix OF path names for sun4v systems
Message-ID: <20180209123352.GF31868@olila.local.net-space.pl>
References: <1517374188-175569-1-git-send-email-eric.snowberg@oracle.com>
	<20180207115313.GB31868@olila.local.net-space.pl>
	<8E3B6E60-0D25-45AB-8CDC-0EB149FCB95D@oracle.com>
	<20180208151134.GW31868@olila.local.net-space.pl>
	<C6ADE67F-92BC-4542-9FCE-D0E08E0EA6F4@oracle.com>
	<20180209110456.GC31868@olila.local.net-space.pl>
	<49698f66-602e-10c3-6120-7e836b734a80@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49698f66-602e-10c3-6120-7e836b734a80@physik.fu-berlin.de>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8799
	signatures=668665
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=643
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802090161
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 09 Feb 2018 12:34:11 -0000

On Fri, Feb 09, 2018 at 01:10:45PM +0100, John Paul Adrian Glaubitz wrote:
> On 02/09/2018 12:04 PM, Daniel Kiper wrote:
> >>Ok, do you want to remove it?  Or should I send out an updated patch?
> >
> >I will remove it before commit.
>
> Is it going in today? ;-)

Sadly no. I am busy with other stuff. I will apply this and
other outstanding patches next week.

Daniel

