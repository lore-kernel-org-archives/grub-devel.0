Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwtHE-00055y-EV
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 13:40:56 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48431)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwtHC-00052H-94
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:40:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwtGy-0006Qz-42
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:40:43 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:58724)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gwtGw-0005C2-AO
	for grub-devel@gnu.org; Thu, 21 Feb 2019 13:40:39 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x1LIXhFs010454; Thu, 21 Feb 2019 18:40:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=vI1Vx3GqjnKkFIrzGgpNOuWRtZ27eGXIM5vd7IlYTVs=;
	b=OVS2WjqpFI7TpEvC0m36PBpnMS26RKJLCmqq4Ho/sJaeqk/8UJZOi7MQxGbJ2RszV7xT
	GtmBRLSE7qQ9YyvhvsrAwpSZ0qH7gWDynqXqkb6Y7CfFmBfT2tFAGpDdFxFxL3xbG4fw
	QP88ywGxFj8MAxRnjj1z4Y1vsfK/sxzKHBadoopFgLMpHPnG7Mvcj1EYqgs8bMag37gv
	ri46UocdNbX6biz51Xlbn6HEaBg4RhUcCJ/dZ9Yrxy+ThM8iiGf/WlQBErFviHyNAj5i
	r/KvbIacxgoEErAitHDwta9WnCOq8Wuk2Ht+qOEHT9DwSKQ0itAyIPndhe9Ym6cDiVij
	8g== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2qp9xu9ywu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 21 Feb 2019 18:40:18 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x1LIeH8o030363
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 21 Feb 2019 18:40:17 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x1LIeFRY032317;
	Thu, 21 Feb 2019 18:40:16 GMT
Received: from tomti.i.net-space.pl (/10.175.187.233)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 21 Feb 2019 10:40:15 -0800
Date: Thu, 21 Feb 2019 19:40:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 5/9] net: dhcp: introduce per-interface timeout
Message-ID: <20190221184010.6hkwrextpjhyudai@tomti.i.net-space.pl>
References: <20190212174700.184741-1-andre.przywara@arm.com>
	<20190212174700.184741-6-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190212174700.184741-6-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9174
	signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1902210130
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
X-List-Received-Date: Thu, 21 Feb 2019 18:40:55 -0000

On Tue, Feb 12, 2019 at 05:46:56PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> Currently we have a global timeout for all network cards in the
> BOOTP/DHCP discovery process.
>
> Make this timeout a per-interface one, so better accommodate the
> upcoming 4-way DHCP handshake and to also cover the lease time limit a
> DHCP offer will come with.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

