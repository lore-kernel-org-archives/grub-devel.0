Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2HyO-0004WR-Lr
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 11:03:48 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2HyM-0004WE-Ba
	for grub-devel@gnu.org; Fri, 08 Mar 2019 11:03:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2HyL-0004H1-K3
	for grub-devel@gnu.org; Fri, 08 Mar 2019 11:03:46 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:52624)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h2HyL-0004FC-Af
	for grub-devel@gnu.org; Fri, 08 Mar 2019 11:03:45 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x28G3Xmr087561; Fri, 8 Mar 2019 16:03:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=NjjnLf9rroIvxLlIBxZh4A4HgkENOY0PChfXEHEnEMo=;
	b=Lt2Jm3WsEmCsaR0sXG7zBZW+2y/g/XIWkSbA1YiBchbVh0z4vQE8dYIygVxF6Y9woina
	RsR+aEhZ34gRGYPOtRVTIUEi4mB8AXHZncrsKU0tJCaIjhsf1mR0MSZ7ZcN3ZSGzTMHm
	MZ9Ieyj9bmcf+Fsr0XxGHbeiaV9JsJqfT2hOzeu1fCIFox612aaHT+08KfO64EFmspqg
	b9UMz+ID3aMu+979plwdU3h3INnttfT5z1QoHpxyiUO27BTDnxiQ8pd5u4cp25Wm0WTq
	7p3+YtCcAlEuhU9GnavVfr5ZaaSmsNVLkJpIVLSlzej+C6WwQhijS4HiuBruPaeFMm0I
	ug== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2qyh8us2gt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 08 Mar 2019 16:03:39 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x28G3dAn015108
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 8 Mar 2019 16:03:39 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x28G3ce4019813;
	Fri, 8 Mar 2019 16:03:38 GMT
Received: from tomti.i.net-space.pl (/10.175.206.91)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Mar 2019 08:03:38 -0800
Date: Fri, 8 Mar 2019 17:03:34 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 00/10] net: bootp: add native DHCPv4 support
Message-ID: <20190308160334.lrw7554x2jqge745@tomti.i.net-space.pl>
References: <20190307151416.49014-1-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190307151416.49014-1-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9189
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903080111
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
X-List-Received-Date: Fri, 08 Mar 2019 16:03:47 -0000

On Thu, Mar 07, 2019 at 03:14:06PM +0000, Andre Przywara wrote:
> A minor rework compared to v2, addressing Daniel's comments on the list.
> The former patch 2/9 has been split up to first refactor the
> parse_dhcp_vendor() function, then later introduce the OVERLOAD
> functionality. The other minor nits should be fixed as well, also I
> added Daniel's Reviewed-by: tags.
> Again tested against a modern DHCP-only server and some legacy bootpd
> version.

Patchset LGTM. If there are no objections I will apply it next week.

Thank you for doing the work!

Have a nice weekend,

Daniel

