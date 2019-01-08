Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ggpEC-0002hw-Fh
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2019 06:07:24 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ggpE9-0002gu-Kd
	for grub-devel@gnu.org; Tue, 08 Jan 2019 06:07:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ggpE0-0005i5-92
	for grub-devel@gnu.org; Tue, 08 Jan 2019 06:07:19 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:37938)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1ggpDz-0005an-VS
	for grub-devel@gnu.org; Tue, 08 Jan 2019 06:07:12 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	x08B3Vlo020504; Tue, 8 Jan 2019 11:07:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=4NKVrsfWTzGYZWoZ0NkBCt4BPBUsS7qK2GWC4kdkXgU=;
	b=MsbZ01wFJspk9kRU6Xl7d/X8hXtLJj3HHYxhOfLPLt2hO8y0s41CGktZOwC6U7DWOYq3
	9oGNyHoa9Pt7PfIGiDOW43sa39TLhrKrIncAh+GfbAGcorveBLAkyPxwr/boLpHUZpGy
	UmUevnRKtoBFhbrc04/RNTLh1tmAZpWlxWZhXT4frZhlICuk3jzzlGu7hDID1rNe5ihE
	vxYt5D5xmRieywI+qttkzuQw3Tc8ykuqYRkurnP0bfN/Yx9ggehengcTNPOIty/V9DGl
	dDMUVut+6IJ88VHTsuWhutd1FpCUKP392hJqaKnKTfWMoKV6sclgCJMIZB8JvXxPz33N
	uQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2ptj3du399-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 08 Jan 2019 11:07:07 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x08B76tH013381
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 8 Jan 2019 11:07:06 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x08B75Ai012579;
	Tue, 8 Jan 2019 11:07:06 GMT
Received: from tomti.i.net-space.pl (/10.175.191.241)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 08 Jan 2019 03:07:05 -0800
Date: Tue, 8 Jan 2019 12:07:02 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: Eric Snowberg <eric.snowberg@oracle.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Current status of [PATCH v2] ieee1275: obdisk driver
Message-ID: <20190108110702.5dyorjpouqor3hw5@tomti.i.net-space.pl>
References: <affc0904-d420-581b-0a20-e60518bf4a90@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <affc0904-d420-581b-0a20-e60518bf4a90@physik.fu-berlin.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9129
	signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=892
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1901080092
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
X-List-Received-Date: Tue, 08 Jan 2019 11:07:23 -0000

Hey,

On Tue, Jan 08, 2019 at 11:49:02AM +0100, John Paul Adrian Glaubitz wrote:
> Hello!
>
> I was wondering what the current status of the new obdisk driver for GRUB
> was and whether there is still a chance for the driver to be merged?

AFAICT Eric is busy with other stuff but he is going to post new version.
I am not sure when it can happen. Eric?

> I know that Oracle is slowing down on SPARC work, but both in Debian and Gentoo,
> people are still actively working on Linux for SPARC so it would be great
> if pending improvements for GRUB on SPARC could still be integrated.
>
> FWIW, I will be around at FOSDEM, so I would be happy to meet for a chat.

I will be there too. You can find me at GRUB stand or during
presentation about the GRUB at Distro devroom.

Daniel

