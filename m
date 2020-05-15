Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jZYs2-0007Ws-3i
	for mharc-grub-devel@gnu.org; Fri, 15 May 2020 07:51:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jZYrz-0007Wl-8k
 for grub-devel@gnu.org; Fri, 15 May 2020 07:51:16 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:38028)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jZYru-0002yB-VV
 for grub-devel@gnu.org; Fri, 15 May 2020 07:51:14 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04FBWuVY045673;
 Fri, 15 May 2020 11:50:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=ISHbIjI7hzwKueCMzbJ4q2TvmDy1poq8cl/6jxV4/wk=;
 b=XjDVislis5vU5XIMn3HbyqW7kJPYZ9e2YrpJQDfQBlIuS0FBscwYRnUO3edOXxKMXKVY
 roAsbstR+Dls6escupIjrA5HpwYUR5gFCOEa/QrLDeIPyWXZXN+rKjqtEbJKx5wMnDJK
 X09h5x56HQ5TZ36rsoL+6bSqAhbmC3qfVcsWeh6kg6VaT0F7FJuzJ1PTuOdjFWabWIrM
 l/yx99z13108Dz3H3UCxnM/REIGNrdUe6jpNvYVFDsd06JA2WxvOSKxFxb/X1Gz/FfLE
 iWVz8m+AZdKl9b/X9CiZGw3ByZeBWI8ELkTdyH2f+TRobAuLi7zGpRNOzCC4VST5o2JL 0w== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 3100xwtffy-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Fri, 15 May 2020 11:50:46 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04FBn2rH167540;
 Fri, 15 May 2020 11:50:45 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by aserp3020.oracle.com with ESMTP id 310vjw314n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 15 May 2020 11:50:45 +0000
Received: from abhmp0005.oracle.com (abhmp0005.oracle.com [141.146.116.11])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 04FBob3T018094;
 Fri, 15 May 2020 11:50:37 GMT
Received: from tomti.i.net-space.pl (/10.175.169.105)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 15 May 2020 04:50:36 -0700
Date: Fri, 15 May 2020 13:50:32 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif@nuviainc.com>
Cc: grub-devel@gnu.org, eschwartz@archlinux.org, floppym@gentoo.org,
 glaubitz@physik.fu-berlin.de, javierm@redhat.com, olaf@aepfle.de,
 phcoder@gmail.com, pjones@redhat.com
Subject: Re: [PATCH v3 0/5] Various build and doc fixes
Message-ID: <20200515115032.fynkdnyi4yanp6s7@tomti.i.net-space.pl>
References: <20200513120251.9861-1-daniel.kiper@oracle.com>
 <20200513124959.GP21486@vanye>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200513124959.GP21486@vanye>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9621
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 bulkscore=0 phishscore=0
 spamscore=0 mlxlogscore=872 malwarescore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2004280000
 definitions=main-2005150102
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9621
 signatures=668687
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 lowpriorityscore=0
 suspectscore=0 mlxlogscore=910 clxscore=1015 cotscore=-2147483648
 mlxscore=0 phishscore=0 adultscore=0 impostorscore=0 bulkscore=0
 malwarescore=0 priorityscore=1501 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2004280000 definitions=main-2005150101
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=daniel.kiper@oracle.com; helo=aserp2120.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/15 07:51:07
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 15 May 2020 11:51:16 -0000

On Wed, May 13, 2020 at 01:49:59PM +0100, Leif Lindholm wrote:
> On Wed, May 13, 2020 at 14:02:46 +0200, Daniel Kiper wrote:
> > Hey,
> >
> > As in subject... Please review...
>
> Hi Daniel,
>
> This looks good to me.

Great!

> For the series:
> Reviewed-by: Leif Lindholm <leif@nuviainc.com>

Thanks for review. It looks that patch #2 breaks builds with clang.
So, I will do not push it this time. I will wait for a fix.

Daniel

