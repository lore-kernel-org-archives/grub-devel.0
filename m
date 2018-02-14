Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1em1Ly-0004sN-8c
	for mharc-grub-devel@gnu.org; Wed, 14 Feb 2018 13:00:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1em1Lr-0004rM-DP
	for grub-devel@gnu.org; Wed, 14 Feb 2018 13:00:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1em1Lm-0004N0-DN
	for grub-devel@gnu.org; Wed, 14 Feb 2018 13:00:15 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:40944)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1em1Lm-0004MO-4P
	for grub-devel@gnu.org; Wed, 14 Feb 2018 13:00:10 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1EHv4LY115940; Wed, 14 Feb 2018 18:00:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=2KR0isdTNDn0mriQV0lJe21JWM5SMpoPK/BclJ46DZg=;
	b=iLnDmjlzRrYa5nBwSUmWh9DIr5QOUZ2EJtGfjufZKJbrErXGS56Ejy7CgiRYPhJ/l17y
	4IVzEUTzR/tqZLgcjaKZ78nmLUJ3Ihu2oBjiSoQoaSD5xj/wF0zRnzv5K9UDaRS+Td4d
	gEeEupS5ey7X6/htUzcelCLnpESfRJh+XyZHqx4fWt0xoSHPxD57BPmb2zNBLMZVDVVR
	ZVEup27lYdM/f4uI1eXa1rkUtxrEBr3ZHlTgSESLOfIGnb+ZccLBITJpRAXkkGjSv816
	1mE/HaX8VSKA/112oVTcS5o0UWeTt28AjQ1hhFRBxXDroPQF+igw9dKAKDXiZ0bUF1dF
	Wg== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2g4pqc1c4w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 14 Feb 2018 18:00:04 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1EHt0h0009369
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Wed, 14 Feb 2018 17:55:00 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1EHsxJm000713;
	Wed, 14 Feb 2018 17:54:59 GMT
Received: from olila.local.net-space.pl (/10.175.183.161)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 14 Feb 2018 09:54:59 -0800
Date: Wed, 14 Feb 2018 18:54:55 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Eric Snowberg <eric.snowberg@oracle.com>
Subject: Re: [PATCH V2] sparc64: fix OF path names for sun4v systems
Message-ID: <20180214175455.GC19041@olila.local.net-space.pl>
References: <1517374188-175569-1-git-send-email-eric.snowberg@oracle.com>
	<20180207115313.GB31868@olila.local.net-space.pl>
	<8E3B6E60-0D25-45AB-8CDC-0EB149FCB95D@oracle.com>
	<20180208151134.GW31868@olila.local.net-space.pl>
	<C6ADE67F-92BC-4542-9FCE-D0E08E0EA6F4@oracle.com>
	<20180209110456.GC31868@olila.local.net-space.pl>
	<49698f66-602e-10c3-6120-7e836b734a80@physik.fu-berlin.de>
	<20180209123352.GF31868@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180209123352.GF31868@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=612
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802140212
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
X-List-Received-Date: Wed, 14 Feb 2018 18:00:21 -0000

On Fri, Feb 09, 2018 at 01:33:52PM +0100, Daniel Kiper wrote:
> On Fri, Feb 09, 2018 at 01:10:45PM +0100, John Paul Adrian Glaubitz wrote:
> > On 02/09/2018 12:04 PM, Daniel Kiper wrote:
> > >>Ok, do you want to remove it?  Or should I send out an updated patch?
> > >
> > >I will remove it before commit.
> >
> > Is it going in today? ;-)
>
> Sadly no. I am busy with other stuff. I will apply this and
> other outstanding patches next week.

Done!

Daniel

