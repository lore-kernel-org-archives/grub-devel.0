Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAZ2b-0008NE-8R
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2019 08:26:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53097)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZ2Y-0008KA-Bk
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:26:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZ2W-000741-Px
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:26:33 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:43688)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iAZ2W-00072D-J1
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:26:32 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICNuFA144322;
 Wed, 18 Sep 2019 12:26:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=7IvgI8whPoOtH1MROMz9kQbpZFCd7TCvR8A0sJaDjxQ=;
 b=D3QVsQk3vUutcSXTiL53dBAyJQ8sVrSTSHSBx5QaV87RyMmpxZ+sy+mSp/DTZcivRBMu
 9L0Zp1HDdHAYZVDt5Mb3yWeXGpwE0xylwVdUlY4Zn9WYa7A4NjnUHgnduqkZplWRzRHM
 oLiFRtuYj25cYQHWvi8Bm+BXujbH92jClWh5zWZKqwhstd7H9xH89FHO1IyvGotjl7Rp
 a2lHv7GB0j5nsEkQ8hm1N4mxrjzC2y5AJcD2JP61cGf82wT/XD7jGijfZZYGh6dcub2F
 4Jo8epqFoZkgLe5f+z6CAOs4NTY2i3URUzPz9NhCrEPIhMveLHIYMqlzZmCjm5b8eHO1 wA== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by aserp2120.oracle.com with ESMTP id 2v385e3e5k-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:26:25 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICMhYq096371;
 Wed, 18 Sep 2019 12:24:24 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by userp3020.oracle.com with ESMTP id 2v37ma91ye-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:24:24 +0000
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x8ICOMYM005997;
 Wed, 18 Sep 2019 12:24:22 GMT
Received: from tomti.i.net-space.pl (/10.175.215.175)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 18 Sep 2019 05:24:21 -0700
Date: Wed, 18 Sep 2019 14:24:18 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Gustavo Luiz Duarte <gustavold@linux.vnet.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Fix crash on http
Message-ID: <20190918122418.y3jhgz336muzwlfc@tomti.i.net-space.pl>
References: <20190917154458.31932-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190917154458.31932-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909180126
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909180126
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
X-List-Received-Date: Wed, 18 Sep 2019 12:26:35 -0000

On Tue, Sep 17, 2019 at 05:44:58PM +0200, Javier Martinez Canillas wrote:
> From: Gustavo Luiz Duarte <gustavold@linux.vnet.ibm.com>
>
> Don't free file->data on receiving FIN flag since it is used all over
> without checking. http_close() will be called later to free that memory.
>
> https://bugzilla.redhat.com/show_bug.cgi?id=860834
>
> Signed-off-by: Gustavo Luiz Duarte <gustavold@linux.vnet.ibm.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will push that patch, together with the
patches reviewed this week and earlier, on the beginning of next week.
Well, sounds weird but I hope that you know what I mean... :-)))

Daniel

