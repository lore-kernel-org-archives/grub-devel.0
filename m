Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAZ5b-0001H5-Ng
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2019 08:29:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53325)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZ5Z-0001FG-2D
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:29:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZ5Y-0000GW-4N
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:29:40 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:40622)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iAZ5X-0000Fv-Ss
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:29:40 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICT7Ur005578;
 Wed, 18 Sep 2019 12:29:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=XsyCg0iZv2Iy6Zdxw/KHo9JrasHMERtIyXe2Cv1he7o=;
 b=ZBwNGrMywhWbI5fKqhzgGlyeLAuCW981NrmH/Ummgm7fWuivKoG940wh+fkV3BnimBv5
 813ctnKgj1RjTxs4tm9NESKuMV7MGzyYT9lEC0MISj7ioop/lUqv8lZyAj5Xk1Sj7skF
 nb0qzmg+b8UxSwOvJrMCVnrjLseNVEfTlj6FNsnKAxdP6VskmcpJWtZpUGrK7E3wxP7Y
 ztAdpXH/47vhDN52wdVUNcOYk5ApILev6yT6q2ITNVlFhlm/i03bwcS54XS8TrU/8ezz
 uosu1S7wpBAS4B88zu7/NDmgJkmsF4DHmyVj8TI/LG4G+bh1Lb62kGyKnwjk3S+wGr/r DA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2130.oracle.com with ESMTP id 2v385dueem-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:29:37 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICTREV082861;
 Wed, 18 Sep 2019 12:29:36 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3020.oracle.com with ESMTP id 2v37mmgs9q-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:29:31 +0000
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x8ICSpVr029024;
 Wed, 18 Sep 2019 12:28:51 GMT
Received: from tomti.i.net-space.pl (/10.175.215.175)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 18 Sep 2019 05:28:50 -0700
Date: Wed, 18 Sep 2019 14:28:47 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Marcel Kolaja <mkolaja@redhat.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Honor a symlink when generating configuration by
 grub2-mkconfig
Message-ID: <20190918122847.56hgd4ruij6qtgij@tomti.i.net-space.pl>
References: <20190917154736.962-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190917154736.962-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909180127
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909180127
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Wed, 18 Sep 2019 12:29:42 -0000

On Tue, Sep 17, 2019 at 05:47:36PM +0200, Javier Martinez Canillas wrote:
> From: Marcel Kolaja <mkolaja@redhat.com>
>
> Honor a symlink when generating configuration by grub2-mkconfig, so that
> the -o option follows it rather than overwriting it with a regular file.
>
> Signed-off-by: Marcel Kolaja <mkolaja@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

