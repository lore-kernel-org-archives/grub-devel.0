Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAZFn-00070I-G4
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2019 08:40:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55604)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZFk-0006yS-9X
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:40:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZFi-00053b-Mn
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:40:12 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:57084)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iAZFi-00050z-Df
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:40:10 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICcps5157121;
 Wed, 18 Sep 2019 12:40:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=+tWIpyxZ8S8DZoa8G4Do8RzkWENshBjvZszkQi1uSc0=;
 b=NCyUS9W2pzfpTplqkdDG6FKHD6gg4qHv+cdAicZojRPuDYLH7oySz8hyYdmjvUrQ56i6
 kCKL5k80S1fJzBHDYqMEcYwikNZEV+hZi8SMoO2ySmWMU9FEMIG1z/ZWBLsbQBpBtinZ
 1ilyuPkjLYsyPB/hC4n4bGzSKmMj1jLS07uzcat9B7OkkUkWwd5H17BeAKVHZ1IkM1R6
 pJmIEarEqITnZixXYSjkUHqoaLhmZl53A4zSry5KOpHR1afw1IBi055xBmedqLClDujx
 a4AB/6Tc74jt2nfdeKYD50tyXnp+M/p3SK9IzWhX4+NfpK6me6Q+j7yRMgrVgzEMyCf+ Uw== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 2v385e3gmx-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:40:08 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICcjNf107105;
 Wed, 18 Sep 2019 12:40:08 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3020.oracle.com with ESMTP id 2v37mmha51-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:40:08 +0000
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x8ICe7iu010169;
 Wed, 18 Sep 2019 12:40:07 GMT
Received: from tomti.i.net-space.pl (/10.175.215.175)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 18 Sep 2019 05:40:07 -0700
Date: Wed, 18 Sep 2019 14:40:03 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Peter Jones <pjones@redhat.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Mark po/exclude.pot as binary so git won't try to diff
 nonprintables.
Message-ID: <20190918124003.ldawzpwswqo7vrwp@tomti.i.net-space.pl>
References: <20190917155058.3326-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190917155058.3326-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=957
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909180129
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909180129
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Wed, 18 Sep 2019 12:40:13 -0000

On Tue, Sep 17, 2019 at 05:50:58PM +0200, Javier Martinez Canillas wrote:
> From: Peter Jones <pjones@redhat.com>
>
> Signed-off-by: Peter Jones <pjones@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

