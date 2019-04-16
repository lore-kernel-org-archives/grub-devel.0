Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGTjm-00005S-RR
	for mharc-grub-devel@gnu.org; Tue, 16 Apr 2019 15:27:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36576)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hGTjk-0008Sv-5G
	for grub-devel@gnu.org; Tue, 16 Apr 2019 15:27:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1hGTji-0007Vf-Ui
	for grub-devel@gnu.org; Tue, 16 Apr 2019 15:27:20 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:38508)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1hGTji-0007Uz-H1
	for grub-devel@gnu.org; Tue, 16 Apr 2019 15:27:18 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3GJOKAt001551; Tue, 16 Apr 2019 19:27:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=BeMemH4NTGzZantp/+b+EW+VctxQ2chtJ62R6teYweY=;
	b=TfDnLMe3elQUDmwGmyynyaPmFvqBNELUAN22LCJp2Rf5NLSAdl+MvctRu2AvwoVYbUDS
	nk4g+XTYXInXNazwJYyVBaFMRkxcJ4G0FNd0pobf+CQ+yR3nx3G7AaxzPCfO9fZ10Ovk
	UI13F0bcRtxIGvreVybdVVgI8sphOKVp4h7TO9PkK0CNxxyvGDfNuLLspl4CYcBTDj1e
	ZE7NGTmK+HH6u/7oda/U7TJtUx0hUuu1DMedYfvMPtW6c6uoHRULwoyo+Q3ROCiYu4S+
	nHFePZZIUZUbpN6KTEakzfMi5W0v67TyqydGkSwGkaP0GJ4hVDmuNcTvFYbhYPronkZw
	fQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
	by userp2130.oracle.com with ESMTP id 2rvwk3pv96-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 16 Apr 2019 19:27:16 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
	by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3GJQ841107712; Tue, 16 Apr 2019 19:27:15 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserp3020.oracle.com with ESMTP id 2rv2tuy0eb-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 16 Apr 2019 19:27:15 +0000
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x3GJRDHE030622;
	Tue, 16 Apr 2019 19:27:15 GMT
Received: from [10.39.241.134] (/10.39.241.134)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 16 Apr 2019 12:27:13 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: GRUB fails to load kernel on linux-sparc64
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
Date: Tue, 16 Apr 2019 13:27:10 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9229
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904160120
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9229
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904160120
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Tue, 16 Apr 2019 19:27:21 -0000


> On Apr 16, 2019, at 9:15 AM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> Hi!
>=20
> I have been doing some RC testing with GRUB 2.04~rc1 and actually
> ran into a problem on sparc64 after updating from 2.02 (debian)
> to 2.04~rc1.
>=20
> GRUB itself starts fine, but it fails to load the kernel with the
> following error:
>=20
> Loading Linux 4.19.0-4-sparc64-smp ...
> error: premature end of file /boot/vmlinuz-4.19.0-4-sparc64-smp.
> Loading initial ramdisk ...
> error: you need to load the kernel first.
>=20
> Press any key to continue...
>=20
> I have tried reinstalling the kernel package but that didn't help.
>=20
> Does anyone have a clue?

Is your kernel compressed?

>=20
> @Eric: Does GRUB 2.04~rc1 work fine for you on sparc64?

I boot with an uncompressed kernel and do not see a problem. If I try =
with a compressed kernel I do see the error you have above.  But this is =
a known platform limitation: =
https://www.gnu.org/software/grub/manual/grub/grub.html#Platform-limitatio=
ns



