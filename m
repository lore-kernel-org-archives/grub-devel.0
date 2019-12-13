Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ifnuu-0003eB-KM
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2019 11:35:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56263)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1ifnuq-0003Yk-77
 for grub-devel@gnu.org; Fri, 13 Dec 2019 11:35:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1ifnuo-0002r7-P8
 for grub-devel@gnu.org; Fri, 13 Dec 2019 11:35:43 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:48320)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1ifnuo-0002nR-E5
 for grub-devel@gnu.org; Fri, 13 Dec 2019 11:35:42 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xBDGOaUk088574;
 Fri, 13 Dec 2019 16:35:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=+GAL0LOJHnzvTN7C1Lk1UilGBiG9r//BOkNqM3J4alY=;
 b=kM2NZotE/j0Rzfnfibdv50z5bYr7fqdK1NH/nqTffs+n/KxA5903h2peHhwShsT0Ra81
 sCft6U3IoZ47zs4IR8P/hnT+nwos9DY++gp43y0by7Mf0fK3aDjcrQAlrAqHteVniyWf
 U+Web8GZhho/xaMpzbpymaKwZyG07zBvqOuLdLukLVkRqAgyKlYCl/oFe1pD/id3hAMm
 FXiLXyFe/ka7uC66PS5W1oY4wzWf2DDDM4wPbMoHneNaiDE0kZOiuuo3LIGQo+BvZuMN
 5vU644byakMY7qcFRUU1n/ZNZ2YflO3oEjBuLg3UbZitF/L98WYiWryPZ2eVwUbEvyVp zQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 2wrw4npydu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Dec 2019 16:35:39 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xBDGOTTc168549;
 Fri, 13 Dec 2019 16:35:39 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by aserp3030.oracle.com with ESMTP id 2wvdtuuv21-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 13 Dec 2019 16:35:38 +0000
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id xBDGZbhu031860;
 Fri, 13 Dec 2019 16:35:37 GMT
Received: from tomti.i.net-space.pl (/10.175.213.208)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 13 Dec 2019 08:35:37 -0800
Date: Fri, 13 Dec 2019 17:35:32 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] multiboot2: set min address for mbi allocation to 0x1000
Message-ID: <20191213163532.u23demvga42yjbf3@tomti.i.net-space.pl>
References: <20191213092019.4588-1-lukasz.hawrylko@linux.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191213092019.4588-1-lukasz.hawrylko@linux.intel.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9470
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=917
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1911140001 definitions=main-1912130134
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9470
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=997 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1911140001
 definitions=main-1912130134
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Dec 2019 16:35:46 -0000

On Fri, Dec 13, 2019 at 10:20:19AM +0100, Lukasz Hawrylko wrote:
> In some cases GRUB2 allocates multiboot2 structure at 0 address, that is
> a confusing behavior, so define min address for mbi allocation in x86

Could you explain why this behavior is confusing?

> and x86_64 platforms
>
> Signed-off-by: Lukasz Hawrylko <lukasz.hawrylko@linux.intel.com>

Otherwise LGTM. If you add what I am asking for above then you can add
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> to the next version
of patch.

Daniel

