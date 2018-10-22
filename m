Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEYws-0006tH-L1
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 08:04:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYwn-0006t8-K6
	for grub-devel@gnu.org; Mon, 22 Oct 2018 08:04:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYwW-0000lA-Ud
	for grub-devel@gnu.org; Mon, 22 Oct 2018 08:04:27 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:38024)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gEYwU-0000hG-3c
	for grub-devel@gnu.org; Mon, 22 Oct 2018 08:04:18 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9MC4FrE179213; Mon, 22 Oct 2018 12:04:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Pm5NGfzPp3Tc0OGYOUfKyXyzTXBazNqjyR3WYjV8gI8=;
	b=xPcSI4ZiZ/fKED/7cXQlb+ZRa+BJuj183aR02i/He5k2+8O9jMQFk/+OmNNn8HKMFCfk
	G07yg/6PycxRfs/409KjNEuG/Umyl1ys86zubXrvsnz+97gYBD/4xU/YSwzU9MsgVs0/
	fbtnfRoIBz0hWhSNiE5Ylox5YDiNFM44udpbh33OOZruDiJfLNQ58u42hqdzBOvak5Mw
	LBQOhk6T/aNKBtblJ6aEJDB8HZT0s8zmYKyq7k2K05vwsj7L6MDrvGS+SNGgaJBfRLwY
	cdUFtyMaObZaQ5LUL+OI5vBq11M2kXiCIykOd8r1qRkcXkcyZc8X+pBAi4fBGOR9o31q
	1w== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2n7vapnync-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 22 Oct 2018 12:04:15 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9MC4FOD028642
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 22 Oct 2018 12:04:15 GMT
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9MC4FDN015768;
	Mon, 22 Oct 2018 12:04:15 GMT
Received: from olila.i.net-space.pl (/10.175.186.189)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Oct 2018 05:04:15 -0700
Date: Mon, 22 Oct 2018 14:04:10 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 18/18] xenpvh: add support to configure
Message-ID: <20181022120410.GH4548@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-19-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-19-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9053
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=966
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810220106
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Mon, 22 Oct 2018 12:04:41 -0000

On Tue, Oct 09, 2018 at 01:03:17PM +0200, Juergen Gross wrote:
> Support platform i386/xenpvh in configure.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

+/- XENPVH/xenpvh play still Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

