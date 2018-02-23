Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1epLQm-0004Wv-3z
	for mharc-grub-devel@gnu.org; Fri, 23 Feb 2018 17:03:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60776)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1epLQk-0004Vo-MT
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:03:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1epLQh-0003Pi-KF
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:03:02 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:43248)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1epLQh-0003LP-AO
	for grub-devel@gnu.org; Fri, 23 Feb 2018 17:02:59 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1NM20o0164241; Fri, 23 Feb 2018 22:02:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=fyweLoDthB1PrfakQSjLmmOrg+S3QddGB0CNVbvz/w4=;
	b=fVHbzWlsBs+RYLuFUAbsd23tvvyqTTsRNrSSXIe8wkOBqS+/4iOmOnunqH73jctHIlyL
	xA/x0V3Mzmm2Lu0cVeDKTUYNTHst4YW1xxN93Yw9R2FkylNAW1gxiz6uefNbiQGZIZCU
	BYFNRzrm4ro4ir+YmqO//vMcHKB7Bh59pEISZeaE71v4cpNz4tz7Wpc8+LApZ+dQSUSm
	w09KLLVGaQ/39sPWPh7iXGNSfArzb0fZoUJ0LOXvAlnr0G6pFgTAVkX6iyjK5Zf4k9gB
	gKaRq4BoKehnQMps352BlAMx7k2FxD1UvKtHd82t/VZYkS+MZDUBFDcxhOxkOXM/qmlR
	YA== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2gau5f01we-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 23 Feb 2018 22:02:54 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1NM2sQQ020092
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Fri, 23 Feb 2018 22:02:54 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1NM2rqj006351;
	Fri, 23 Feb 2018 22:02:53 GMT
Received: from olila.local.net-space.pl (/10.175.181.254)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 23 Feb 2018 14:02:52 -0800
Date: Fri, 23 Feb 2018 23:02:49 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH] ieee1275: add nvme support within ofpath
Message-ID: <20180223220249.GH20614@olila.local.net-space.pl>
References: <1519149434-38174-1-git-send-email-eric.snowberg@oracle.com>
	<20180220200105.GR20614@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180220200105.GR20614@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8813
	signatures=668678
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802230267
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
X-List-Received-Date: Fri, 23 Feb 2018 22:03:03 -0000

On Tue, Feb 20, 2018 at 09:01:05PM +0100, Daniel Kiper wrote:
> On Tue, Feb 20, 2018 at 09:57:14AM -0800, Eric Snowberg wrote:
> > Add NVMe support within ofpath.
> >
> > The Open Firmware text representation for a NVMe device contains the
> > Namespace ID. An invalid namespace ID is one whose value is zero or whose
> > value is greater than the value reported by the Number of Namespaces (NN)
> > field in the Identify Controller data structure.  At the moment  only a
> > single Namespace is supported, therefore the value is currently hard coded
> > to one.
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>
> Just one nit pick... I will change this during commit.
>
> Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Applied!

FYI, this is last time when I sent commit confirmation.
If I send one in the future then this will be rather
exception than rule. So, if you receive my reviewed-by
and patch is not committed in a week or two then it means
that it fallen into abyss and you have to ping me.

Have a nice weekend,

Daniel

