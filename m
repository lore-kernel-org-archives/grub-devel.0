Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kFy1Z-0003AE-UE
	for mharc-grub-devel@gnu.org; Wed, 09 Sep 2020 07:12:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55594)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1kFy1Y-00039m-HE
 for grub-devel@gnu.org; Wed, 09 Sep 2020 07:12:24 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:38018)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <daniel.kiper@oracle.com>)
 id 1kFy1W-0004bc-IQ
 for grub-devel@gnu.org; Wed, 09 Sep 2020 07:12:24 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 089B9gA2063186;
 Wed, 9 Sep 2020 11:12:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=/7MgY9FOsy6IXmtmjyfTrjFCnr/lP1a318SXz2D46YE=;
 b=vEB1gR2M2vah1ekzDl9LEUwBlM/jLVHqnHTPrjDLGmgkrpDqVzGBHCePXiJnpoJfIkf7
 awDtwmu/6sTyKpThZj0HVDbR/EJGJyYgRGmnd07MRidDwK2p7xUbk8PwBMPCGQ3R56mH
 k9ImBKTDfbCfgcKmtEvh0V5sgXgpTcUllqfHTEmMSTwbx2PZ6LWO2GRiaKXnKuqJd/BE
 Q+m8vgki39o3VCK//cb9ZBBv9/nmIYVzoLwbvkPWaYZnfvn4jwmE6Fm2kzZ6vZNiVMfW
 33iVtVefiHUb+0QBMVfKmmN2Wc7LbS9BQyzkyGANN1s2uqpS9CQP1nfMNZIEKUzto3LM HA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 33c23r13sq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
 Wed, 09 Sep 2020 11:12:20 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 089B5qYV049672;
 Wed, 9 Sep 2020 11:12:19 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 33dackb3cn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 09 Sep 2020 11:12:19 +0000
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 089BCI1S015709;
 Wed, 9 Sep 2020 11:12:18 GMT
Received: from tomti.i.net-space.pl (/10.175.189.45)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 09 Sep 2020 04:12:17 -0700
Date: Wed, 9 Sep 2020 13:12:13 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>, Peter Jones <pjones@redhat.com>,
 Alexey Makhalov <amakhalov@vmware.com>
Subject: Re: [PATCH] tftp: roll-over block counter to prevent data packets
 timeouts
Message-ID: <20200909111213.tkrcstuyg42dq3k2@tomti.i.net-space.pl>
References: <20200901123035.1048013-1-javierm@redhat.com>
 <20200907193609.vc7otpx73kztropt@tomti.i.net-space.pl>
 <0d1ae251-dc6b-11b8-d82f-0104663a9acc@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0d1ae251-dc6b-11b8-d82f-0104663a9acc@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9738
 signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxlogscore=999
 malwarescore=0
 bulkscore=0 phishscore=0 adultscore=0 suspectscore=0 spamscore=0
 mlxscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2006250000 definitions=main-2009090099
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9738
 signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 priorityscore=1501
 mlxlogscore=999 mlxscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 clxscore=1011
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2006250000 definitions=main-2009090099
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=daniel.kiper@oracle.com; helo=userp2130.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/09 07:12:21
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_PASS=-0.001,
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
X-List-Received-Date: Wed, 09 Sep 2020 11:12:24 -0000

Hey Javier,

On Wed, Sep 09, 2020 at 12:47:20PM +0200, Javier Martinez Canillas wrote:
> Hello Daniel,
>
> Thanks for the review.
>
> On 9/7/20 9:36 PM, Daniel Kiper wrote:
> > On Tue, Sep 01, 2020 at 02:30:35PM +0200, Javier Martinez Canillas wrote:
> >> Commit 781b3e5efc3 ("tftp: Do not use priority queue") caused a regression
> >
> > Please drop the quotes.
> >
>
> Sure, I can do that but I wonder why you don't want the quotes.
> That's the convention used in many other projects.

I think quotes are superfluous if you have parentheses.

> [snip]
>
> >>
> >> Fixes: 781b3e5efc3 ("tftp: Do not use priority queue")
> >
> > Please drop this line.
> >
>
> Same question here. I think is important information, specially for
> downstream since they could allow people to decide whether they need
> to backport this patch or not.

You duplicate the information which is above. Additionally, IMO "Fixes:"
should contain bug number, CVE number, link to the bug, etc. not the
commit id.

Daniel

