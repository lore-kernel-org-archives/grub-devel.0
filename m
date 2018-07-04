Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fajBK-0007jx-9O
	for mharc-grub-devel@gnu.org; Wed, 04 Jul 2018 10:54:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46652)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fajBI-0007hm-2W
	for grub-devel@gnu.org; Wed, 04 Jul 2018 10:54:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fajBF-0002ix-HO
	for grub-devel@gnu.org; Wed, 04 Jul 2018 10:54:56 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:38672)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fajBF-0002hx-7P
	for grub-devel@gnu.org; Wed, 04 Jul 2018 10:54:53 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w64EmsPc063804; Wed, 4 Jul 2018 14:54:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=G+t4mQ3aAvUXFOkCauST37+ZZ4dE7gfOWREGaw/Ohyc=;
	b=cHhHahf1gBfJajhF2JBY/fwhTDCP8G3PyxxQhw+ONsZkHdxFp/QsBmCTirdl2bVPGCMJ
	0MCcVoHkZu7b4rbNvRGHjfiGdTuB/PiY19wWfXxhM6mfuD41E+nOezl6e6bUdC/PR1kT
	LiOLd/nO0pdNolneuTrTZKwwyzSSUvmLKG/Uk9K6ug6RSMBJKKul/+Ahm7pb+ncyrUz1
	hMmDPclaYu+1ggFDP9NKTeBbb1l7THbMnQWacp1g63ZD9QGGJSiuWhrdjbv7J1zmBW33
	UoKbm52UX8y8wyh/8mSQzJtySNpgE4GVDGl0UsPAoGIwTj6OHsULH0fx6szhrc8yBedc
	Uw== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2k0dnjk3n8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 04 Jul 2018 14:54:51 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w64EsoDu024555
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 4 Jul 2018 14:54:50 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w64EsoFS021224;
	Wed, 4 Jul 2018 14:54:50 GMT
Received: from olila.local.net-space.pl (/10.175.166.148)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 04 Jul 2018 07:54:49 -0700
Date: Wed, 4 Jul 2018 16:54:46 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] use arm*/linux.h for file command
Message-ID: <20180704145446.GD26572@olila.local.net-space.pl>
References: <20180625170129.23106-1-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180625170129.23106-1-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8943
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=780
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807040171
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Wed, 04 Jul 2018 14:54:57 -0000

On Mon, Jun 25, 2018 at 06:01:27PM +0100, Leif Lindholm wrote:
> We now have pretty, architecture-safe, structs and macros for
> kernel image headers and magic values. Use this to get rid of
> some hardcoding in the "file" command.

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply both patches in a week or so.

Daniel

