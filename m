Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8oHq-0007DU-Oi
	for mharc-grub-devel@gnu.org; Tue, 26 Mar 2019 11:46:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:47409)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8oHi-00073j-8y
	for grub-devel@gnu.org; Tue, 26 Mar 2019 11:46:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8oGF-0001U3-Bw
	for grub-devel@gnu.org; Tue, 26 Mar 2019 11:45:12 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:56912)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h8oGE-0001St-VY
	for grub-devel@gnu.org; Tue, 26 Mar 2019 11:45:11 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2QFe5CM144019; Tue, 26 Mar 2019 15:45:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=L8qgNNIQOytZId6spQEKAnzOnXCVPOv7uIXZGm1loKk=;
	b=l1ucFgHcIxVbQDq53o0NySS/tL3sQntJmloVoorXtq0wdZt93P0A1qcQ7bIk3kSh9sb9
	Lbrp9XcH5IwG+plKYwZtAIn5T0KGqxN5wOUWziiBf2HSeIUCRSlXwqRieIDjoJv/fhry
	o0JrZg3DX4fbvqAfnMc6vOb7EjoQ9rDUqr8Zbz4ZulIOYvH9z2Bs++Z3ZTvXOY//f97A
	dqu1WuiiHlWMJzj8xK2QlwtZA+hDDoDujqMkwDHg6ctvLcI/95NdodvkijUCAgbM6arp
	KzLcbeNgbDb8bSz4C+4K1q8cQ1LLC4DhK6VuvEDHzwp0W1Zbywh+LJud8W8M/d8qzFJV
	jw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2re6g0ua2w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 26 Mar 2019 15:45:08 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2QFj17w011374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 26 Mar 2019 15:45:02 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x2QFj1W6030578;
	Tue, 26 Mar 2019 15:45:01 GMT
Received: from dhcp-10-65-176-98.vpn.oracle.com (/10.65.176.98)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 26 Mar 2019 08:45:01 -0700
Content-Type: text/plain; charset=us-ascii
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH, v6] ieee1275: Include a.out header in assembly of sparc64
	boot loader
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <20190326094715.17586-1-glaubitz@physik.fu-berlin.de>
Date: Tue, 26 Mar 2019 09:45:02 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: quoted-printable
Message-Id: <51E5FE1B-006E-4EC9-AF4E-2C3013E1E243@oracle.com>
References: <20190326094715.17586-1-glaubitz@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9206
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=3 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=978
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903260109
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
X-List-Received-Date: Tue, 26 Mar 2019 15:46:43 -0000


> On Mar 26, 2019, at 3:47 AM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> Recent versions of binutils dropped support for the a.out and COFF
> formats on sparc64 targets. Since the boot loader on sparc64 is
> supposed to be an a.out binary and the a.out header entries are
> rather simple to calculate in our case, we just write the header
> ourselves instead of relying on external tools to do that.
>=20
> Signed-off-by: John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de>

Reviewed-by: Eric Snowberg <eric.snowberg@oracle.com>



