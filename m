Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eqe6s-0004ne-3D
	for mharc-grub-devel@gnu.org; Tue, 27 Feb 2018 07:11:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eqe6p-0004nN-Ll
	for grub-devel@gnu.org; Tue, 27 Feb 2018 07:11:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eqe6k-0007Gn-LT
	for grub-devel@gnu.org; Tue, 27 Feb 2018 07:11:51 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:46372)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eqe6k-0007GN-3p
	for grub-devel@gnu.org; Tue, 27 Feb 2018 07:11:46 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1RC6XYO131610; Tue, 27 Feb 2018 12:11:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=T7bYcbrPaQE/rX8TXlvibB4wQD/ZUu9I9El7DJWGyeM=;
	b=csTHnO/+psgAATRkByowNg5fUyi5L1hsLAlvJAWhP+vZKHDOqwnSZVbRBE49fSBaNLJN
	335oZcbxn7SvEwTbYXFKRmStIPOWX6L6SzsT65M08C/GM95dLFvdCOXJePHEVsGp+j3i
	WcdWBJRkpOByrcLSL+gBednE/iQUf4jNLJ+Ds7pGUd3WMQiT5hHCBYajmy4muc85bu4x
	hSg7VMNx1cE+456xAHZ7wuS4E795h132kjCG5me6n2OApSX3vly5sT+mo1T0LEEhYMa0
	wLy1VVirQ+K0FR/LDz1fVVzsJgC2OtRHjqjUxDMDPLfNt70ErIIgMmRLxyix/VxS/i9v
	qw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2gd659r8uh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Feb 2018 12:11:45 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1RCBi3v027659
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Tue, 27 Feb 2018 12:11:45 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1RCBiKr025375;
	Tue, 27 Feb 2018 12:11:44 GMT
Received: from olila.local.net-space.pl (/10.175.161.185)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Feb 2018 04:11:44 -0800
Date: Tue, 27 Feb 2018 13:11:40 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 00/10] various cleanup
Message-ID: <20180227121140.GS20614@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180215103418.GR19041@olila.local.net-space.pl>
	<20180223221108.GI20614@olila.local.net-space.pl>
	<20180226131548.4fvpyjrpgwogo7da@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180226131548.4fvpyjrpgwogo7da@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8816
	signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802270152
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Tue, 27 Feb 2018 12:11:52 -0000

On Mon, Feb 26, 2018 at 01:15:49PM +0000, Leif Lindholm wrote:
> On Fri, Feb 23, 2018 at 11:11:08PM +0100, Daniel Kiper wrote:
> > > > 9-10/10 Switches to use the arm/arm64 kernel header structs in the
> > > >         "file" command".
> > >
> > > I am OK, excluding patch 9, with this patch series. If there are no
> > > objections I will apply patches 1-8 and 10 next week.
> >
> > Due to conflicts in patch 10 I have just applied patches 1-8.
> > Please repost patches 9 and 10.
>
> I could re-post them, but they would look identical.
> I'm a bit confused as to what the conflict is, since I can rebase the
> two commits onto current master without issues, and cherry-pick them
> cleanly.
>
> Could you try cherry-picking them from
> https://git.linaro.org/people/leif.lindholm/grub.git/log/?h=linux-cleanup
> ?
>
> If you still have issues, can you show me the conflict?

It looks that I was not clear enough. Sorry about that. I had some comments for
patch 9. So, I decided to skip it and apply patch 10 after 8. Sadly it looks that
patch 10 depends on some changes in patch 9, so, I was not able to apply it. Hence,
please fix patch 9, as I ask for, and repost both patch 9 and 10.

I hope that helps.

Daniel

