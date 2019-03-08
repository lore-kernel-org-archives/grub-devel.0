Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2DhH-0002aQ-Dc
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 06:29:51 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2DhF-0002ZT-Hg
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:29:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2DhE-0001Sx-Ql
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:29:49 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:60280)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h2DhE-00019r-FO
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:29:48 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x28BTQIJ049695; Fri, 8 Mar 2019 11:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=2D9ifp+5FPfq9zmny15MY9TntJWbFC+R7P01Q5lj3HI=;
	b=E+NLcbgAZilfmCwdvtR+ia9bdXQ+RJuTJ0Y1F7yuX6+da4VzyLNrl626mhrb/hZ2Pctm
	8CyaWesBFccs/jGEesf56FGMHywrt+OEc0OK2MnjGy/A8RdmB7WQGp0ONOesFT1fbT7R
	umHzUrNnLJa7mn/gWjqKLdX+x2P5YJb0l9qFByrnmOZpKu4gO+Ji/g3LqZGt/Tv4Xfpp
	CCC3TQWB2IbiY6BWucfREGlrr+34ArgEa1kD15A889aHL9k7PGx3ClJdSuiCgXwzVzIL
	cQjHMFzVJ9kEAS1UY/IYT77/ZdDMgap4bRxG9dq8GwSMm1NJv2ts6UQO7p90XFO6iW6C
	mA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2qyh8uqt09-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 08 Mar 2019 11:29:40 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x28BTdHM020238
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 8 Mar 2019 11:29:39 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x28BTb2B012148;
	Fri, 8 Mar 2019 11:29:37 GMT
Received: from tomti.i.net-space.pl (/10.175.206.91)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Mar 2019 03:29:36 -0800
Date: Fri, 8 Mar 2019 12:29:31 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 02/10] net: dhcp: replace parse_dhcp_vendor() with
	find_dhcp_option()
Message-ID: <20190308112931.miwenlhdeua3eamd@tomti.i.net-space.pl>
References: <20190307151416.49014-1-andre.przywara@arm.com>
	<20190307151416.49014-3-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190307151416.49014-3-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9188
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903080082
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
X-List-Received-Date: Fri, 08 Mar 2019 11:29:50 -0000

On Thu, Mar 07, 2019 at 03:14:08PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> For proper DHCP support we will need to parse DHCP options from a packet
> more often and at various places.
>
> Refactor the option parsing into a new function, which will scan a
> packet to find *a particular* option field.
> Use that new function in places where we were dealing with DHCP options
> before.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

