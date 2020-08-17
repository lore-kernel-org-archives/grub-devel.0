Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k7fsF-0006UP-L4
	for mharc-grub-devel@gnu.org; Mon, 17 Aug 2020 10:12:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33890)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1k7fsE-0006U6-7x
 for grub-devel@gnu.org; Mon, 17 Aug 2020 10:12:30 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:41266)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1k7fsC-0002oi-Ea
 for grub-devel@gnu.org; Mon, 17 Aug 2020 10:12:29 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 07HEBPJU038055;
 Mon, 17 Aug 2020 14:12:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=gjv6De9VzPlAujSQY97RzdaXcFx1nqefZWjcpcOQyc4=;
 b=NxCN07bCcd53f/HQ9fXoaq4zXyyToCavJUonIto+r6KylJoj1mudRPwRNpnbHH0rHNoT
 27iwjpGQdHDsaDbdCZpZPgOvn1aHcDJmksXzVS2aDqYlghr+ggguWxIJgOEbRmoxN6SM
 w3Yaki7F/YupnwUIU/zw9lw4qeTKkZy8Q5KWhBowDU2kqP9wvkeVOnKnqypVscgA+sEM
 NAVwKPgipPqqzj3avmUnLPfoJFvaGbhhMPs1TdY7DLAgV2uV6FjPFFJQuqMZtwVnalIt
 ettCEM6BzPYNl3MbA1enrViMq0f4ZsPawz5GlMWBNKSQgW5svdYkFNkKF8K/vTeOEhnQ gw== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 32x74qy4bm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Mon, 17 Aug 2020 14:12:19 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 07HE86f6119073;
 Mon, 17 Aug 2020 14:12:18 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3030.oracle.com with ESMTP id 32xs9krnmj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 17 Aug 2020 14:12:18 +0000
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 07HECHAH012419;
 Mon, 17 Aug 2020 14:12:17 GMT
Received: from tomti.i.net-space.pl (/10.175.210.10)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Mon, 17 Aug 2020 07:12:17 -0700
Date: Mon, 17 Aug 2020 16:12:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Cao jin <caoj.fnst@cn.fujitsu.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] i386/relocator_common.S: drop empty #ifdef
Message-ID: <20200817141213.fwogj6tkt2d57tnx@tomti.i.net-space.pl>
References: <20200812092814.18450-1-caoj.fnst@cn.fujitsu.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200812092814.18450-1-caoj.fnst@cn.fujitsu.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9715
 signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 adultscore=0 spamscore=0
 mlxscore=0 mlxlogscore=999 suspectscore=0 malwarescore=0 bulkscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2006250000
 definitions=main-2008170108
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9715
 signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 impostorscore=0
 mlxlogscore=999
 priorityscore=1501 phishscore=0 spamscore=0 mlxscore=0 adultscore=0
 suspectscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 clxscore=1011
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2006250000
 definitions=main-2008170109
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/17 10:12:25
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -63
X-Spam_score: -6.4
X-Spam_bar: ------
X-Spam_report: (-6.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Mon, 17 Aug 2020 14:12:30 -0000

On Wed, Aug 12, 2020 at 05:28:14PM +0800, Cao jin wrote:
> Signed-off-by: Cao jin <caoj.fnst@cn.fujitsu.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

