Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hH4Q3-0000cq-V7
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 06:37:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:37979)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hH4Q2-0000ch-LO
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:37:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hH4Pz-0005U9-A4
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:37:24 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:45860)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hH4Pv-0005T7-P9; Thu, 18 Apr 2019 06:37:20 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3IAYxr5103795; Thu, 18 Apr 2019 10:37:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=ibYWiPNr7PCDll0KL5U2OmHuNuOUF6krGcZgHlAW3vE=;
	b=PE7+ik2p8PM532KD3hGXNNR4kLJec2OvABw4Qmj6EFVB8sSrQtlpBzVoWjQ7L3UwgQcK
	SQGbxu/thy+ba6vNDv9CICHdZH7aEGHmQdD1eX343c1P/uY8L2TjMuCy0BB6L2tlFI79
	KJ5rehIz+f8dXqp8f9f8q0hSBHN+PXxJGtA7oOlpXfI2mRzMU4+7qh80ThwG0jPRIj7P
	KrANTENSn11q72jv1OWhv3dhKRc4gEDcLOIU2uzO+6QGVirVkTW/aHus4NZ54a0vyHRT
	lKwGEn58ZgxAJ5Wbo7hJbbuzBv4OxfpHJRbgUUWPhu9BFNoCgGtAy9ufL4U69tyqv2NR
	lw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
	by userp2120.oracle.com with ESMTP id 2rusnf6113-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Apr 2019 10:37:13 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
	by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3IAaFO7092531; Thu, 18 Apr 2019 10:37:12 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserp3020.oracle.com with ESMTP id 2rv2tvveff-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Apr 2019 10:37:12 +0000
Received: from abhmp0012.oracle.com (abhmp0012.oracle.com [141.146.116.18])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x3IAbAii011301;
	Thu, 18 Apr 2019 10:37:10 GMT
Received: from tomti.i.net-space.pl (/10.175.212.89)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Apr 2019 03:37:10 -0700
Date: Thu, 18 Apr 2019 12:37:06 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
	Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org
Subject: Re: [PATCH 1/1] efi: avoid NULL dereference if FilePath is NULL
Message-ID: <20190418103706.4xmp3jzewpg3cfro@tomti.i.net-space.pl>
References: <20190416230117.t6y4yf555m5f3lp5@bivouac.eciton.net>
	<20190417051256.2937-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190417051256.2937-1-xypron.glpk@gmx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=888
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904180074
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=917
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904180075
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Thu, 18 Apr 2019 10:37:27 -0000

On Wed, Apr 17, 2019 at 07:12:56AM +0200, Heinrich Schuchardt wrote:
> The UEFI specification allows LoadImage() to be called with a memory
> location only and without a device path. In this case FilePath will not be
> set in the EFI_LOADED_IMAGE_PROTOCOL.
>
> So in function grub_efi_get_filename() the device path argument may be
> NULL. As we cannot determine the device path in this case just return NULL
> from the function.
>
> Signed-off-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

