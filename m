Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jbOah-0007b5-4W
	for mharc-grub-devel@gnu.org; Wed, 20 May 2020 09:16:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46950)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jbOae-0007aG-Lv
 for grub-devel@gnu.org; Wed, 20 May 2020 09:16:56 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:48338)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1jbOab-00084T-SY
 for grub-devel@gnu.org; Wed, 20 May 2020 09:16:56 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04KDBQpX092640;
 Wed, 20 May 2020 13:16:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=hNCsF3+jQ1SPTwa+U6Wm3lqxEvby41wn7eJYcWwjiwk=;
 b=WVyj1J4mI0K7dOA+u80TZ7HlB0Lg/dhHGI9qpUH1Lr2BaTs8BzEDmbW1Jq2TV1LLi9B9
 MPmhK7tWzxFLisYxLmgVWY7TIR3vBeFA3J2deKtc6XZJg8HcRGLV7PfI7xdt5aMLdoq9
 /YQXMPoSJQaD03RQy98V0tJUYucD+A+nemM0f0gee+GYYVP+ZMqcwaJsCz3Xd9LlNEAR
 ZKL8iz4YMDGdwhTdaZy5oByX9Yor+l+7D23LtJxzGfjlAWVeANjEK6Htz6RCwmGnT1rD
 ge85Wv1MxhRUCnwLDVfFbi3D1zj64sC8Cxx55G3EWw6lN0U5GV003lYkN1SEA0TgCg6i pQ== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2120.oracle.com with ESMTP id 31501r9j9y-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Wed, 20 May 2020 13:16:49 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 04KDCRds017514;
 Wed, 20 May 2020 13:16:48 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by userp3030.oracle.com with ESMTP id 314gm72fq2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 20 May 2020 13:16:46 +0000
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 04KDGjsa002921;
 Wed, 20 May 2020 13:16:46 GMT
Received: from tomti.i.net-space.pl (/10.175.186.121)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 20 May 2020 06:16:45 -0700
Date: Wed, 20 May 2020 15:16:41 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif@nuviainc.com>
Cc: Javier Martinez Canillas <javierm@redhat.com>, grub-devel@gnu.org,
 Daniel Axtens <dja@axtens.net>
Subject: Re: [PATCH v2] net: break out nested function
Message-ID: <20200520131641.mmmginrauppj4lud@tomti.i.net-space.pl>
References: <20200519155303.1516941-1-javierm@redhat.com>
 <20200519161811.GD1923@vanye>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20200519161811.GD1923@vanye>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9626
 signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxlogscore=999
 adultscore=0 phishscore=0 mlxscore=0 spamscore=0 suspectscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2004280000 definitions=main-2005200114
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9626
 signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 lowpriorityscore=0 spamscore=0
 mlxlogscore=999 clxscore=1011 priorityscore=1501 cotscore=-2147483648
 impostorscore=0 bulkscore=0 adultscore=0 malwarescore=0 phishscore=0
 mlxscore=0 suspectscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2004280000 definitions=main-2005200114
Received-SPF: pass client-ip=156.151.31.85;
 envelope-from=daniel.kiper@oracle.com; helo=userp2120.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/20 09:16:50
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
X-List-Received-Date: Wed, 20 May 2020 13:16:56 -0000

On Tue, May 19, 2020 at 05:18:11PM +0100, Leif Lindholm wrote:
> On Tue, May 19, 2020 at 17:53:03 +0200, Javier Martinez Canillas wrote:
> > Nested functions are not supported in C, but are permitted as an extension
> > in the GNU C dialect. Commit cb2f15c5448 ("normal/main: Search for specific
> > config files for netboot") added a nested function which caused the build
> > to break when compiling with clang.
> >
> > Break that out into a static helper function to make the code portable
> > again.
>
> Works for me.
> Acked-by: Leif Lindholm <leif@nuviainc.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

