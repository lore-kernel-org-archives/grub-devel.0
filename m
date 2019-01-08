Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ggtt8-0005Uz-H6
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2019 11:05:58 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42328)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ggtt4-0005SV-Lh
	for grub-devel@gnu.org; Tue, 08 Jan 2019 11:05:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1ggtt3-0006pE-N6
	for grub-devel@gnu.org; Tue, 08 Jan 2019 11:05:54 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:45794)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1ggtsm-0005bp-4f
	for grub-devel@gnu.org; Tue, 08 Jan 2019 11:05:53 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	x08FwZpi072774; Tue, 8 Jan 2019 16:05:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=aeHNmrtqDTCuEDnSWhpq/17WqgSvrpqIGeOQZdhkUus=;
	b=gcZhTLjp/1YjPZI3f/BPUxdz9nxdIy5ZVS6dsaYZZ+tahS/JEwWamYPN6bbTHES2fZHG
	mTItjL2s2FDP7+3JxBW2fLtdMj5I20AKAdl6hdrp+ZlIWI/CVMndY8FCZoe13vZ0avl5
	I/8jGU+sUaK4lER2W9sf+G21yrxAGVMIyMk3vPa3Sbkhaxk8g6NBfKCDQ+y9BrCAetuP
	SPYhPPPjGWF3X8HZkdL31U05NOwg9mf4Z51nYllLmftjbwOnCkSmwWNA7Ewvh1aIH026
	1NG+10anxTst/HG3JlVCo7vYoNyAbyNp7rgr3r8rAOSpK48BJ/c8kFDldjBPF4iXYrlE
	NA== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2ptj3dvmkq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 08 Jan 2019 16:05:17 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x08G5FGi006497
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 8 Jan 2019 16:05:16 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x08G5Fmc031794;
	Tue, 8 Jan 2019 16:05:15 GMT
Received: from [10.39.247.222] (/10.39.247.222)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 08 Jan 2019 08:05:15 -0800
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: Current status of [PATCH v2] ieee1275: obdisk driver
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190108110702.5dyorjpouqor3hw5@tomti.i.net-space.pl>
Date: Tue, 8 Jan 2019 09:05:12 -0700
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <0822E3F5-A4FE-42D9-BEFA-DC2C1C313727@oracle.com>
References: <affc0904-d420-581b-0a20-e60518bf4a90@physik.fu-berlin.de>
	<20190108110702.5dyorjpouqor3hw5@tomti.i.net-space.pl>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9129
	signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=854
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1901080131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Tue, 08 Jan 2019 16:05:56 -0000


> On Jan 8, 2019, at 4:07 AM, Daniel Kiper <daniel.kiper@oracle.com> =
wrote:
>=20
> Hey,
>=20
> On Tue, Jan 08, 2019 at 11:49:02AM +0100, John Paul Adrian Glaubitz =
wrote:
>> Hello!
>>=20
>> I was wondering what the current status of the new obdisk driver for =
GRUB
>> was and whether there is still a chance for the driver to be merged?
>=20
> AFAICT Eric is busy with other stuff but he is going to post new =
version.
> I am not sure when it can happen. Eric?

There were quite a few modifications requested in the V2 patch I sent.  =
Specifically the request to drop the code around =
replace_escaped_commas().  I have not had time to come up with a =
solution yet to do this another way.  When I do, I will post a V3.


