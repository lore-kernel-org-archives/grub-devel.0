Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMYeO-0000JK-Ld
	for mharc-grub-devel@gnu.org; Mon, 21 Oct 2019 10:27:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:48041)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iMYeL-0000J2-U1
 for grub-devel@gnu.org; Mon, 21 Oct 2019 10:27:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iMYeK-0001Pk-HR
 for grub-devel@gnu.org; Mon, 21 Oct 2019 10:27:09 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:51220)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iMYeK-0001PO-7w
 for grub-devel@gnu.org; Mon, 21 Oct 2019 10:27:08 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9LEOFcA034053;
 Mon, 21 Oct 2019 14:27:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=4pUzRWJNH58Snd+whn2vksF7nzlUaLgG7nBa7kTOupU=;
 b=AG94r1y2n6Q8r0v3yzv3wQgl0kH89DBLGXT1sn6M5hM1JJnLxUaZUwW2ztAXUxN5oAg3
 CDlIhnYkJgymADSJmOj215eivGVxWKX17ma2ovVmu7mDQ4qsTmCkksYpv1ihCqq7SxS2
 XkLzghGTVGNPz9zLr2Ff4oJttmamQHyFwBAbwhLCMCB/S3jiVwOQWkbwt9zKwh4U2Q/k
 4MgvSVvfJIRS2gYjvpuQG8h9bHlDJqLaeRANEf249vA1qXSwIJNKUuu6C5W/desfupFp
 ITBZ+qda9Hrz0d8dEiXBsGTbC+5Uc8HaTW1nzPt3cDENoIDpwUckX1IGF677VkxwYqBE dw== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
 by userp2120.oracle.com with ESMTP id 2vqu4qfv2g-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Oct 2019 14:27:04 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
 by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9LENUnS155648;
 Mon, 21 Oct 2019 14:27:03 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
 by userp3020.oracle.com with ESMTP id 2vrcmn6jcp-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 21 Oct 2019 14:27:03 +0000
Received: from abhmp0023.oracle.com (abhmp0023.oracle.com [141.146.116.29])
 by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x9LER2BG007005;
 Mon, 21 Oct 2019 14:27:02 GMT
Received: from tomti.i.net-space.pl (/10.175.219.206)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Mon, 21 Oct 2019 14:27:01 +0000
Date: Mon, 21 Oct 2019 16:26:57 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Nicholas Vinson <nvinson234@gmail.com>, grub-devel@gnu.org,
 Peter Jones <pjones@redhat.com>, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH v2] Add GRUB_DISABLE_UUID
Message-ID: <20191021142657.rvdo5ggx3gtvp6ec@tomti.i.net-space.pl>
References: <20190930145912.20375-1-javierm@redhat.com>
 <20191002120955.5qkvrjqsnpmmwcyy@tomti.i.net-space.pl>
 <85453966-4f9d-39c0-ccb7-310dfd23d537@gmail.com>
 <422ba861-a9fc-2f0e-751b-b23326491ce9@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <422ba861-a9fc-2f0e-751b-b23326491ce9@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9416
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=843
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1910210137
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9416
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=921 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1910210137
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Mon, 21 Oct 2019 14:27:11 -0000

On Fri, Oct 04, 2019 at 12:57:44PM +0200, Javier Martinez Canillas wrote:
> Hello Nicolas,
>
> Thanks a lot for the feedback.
>
> On 10/3/19 4:29 AM, Nicholas Vinson wrote:
>
> [snip]
>
> >>>
> >>> +if [ "x${GRUB_DISABLE_UUID}" = "xtrue" ]; then
> >>> +  if [ "x${GRUB_DISABLE_LINUX_UUID}" != "xfalse" ]; then
> >>> +    GRUB_DISABLE_LINUX_UUID="true"
> >>> +  fi
> >>> +  if [ "x${GRUB_DISABLE_LINUX_PARTUUID}" != "xfalse" ]; then
> >>> +    GRUB_DISABLE_LINUX_PARTUUID="true"
> >>> +  fi
> >>> +fi
> >
> > I don't think this logic is exactly consistent with
> > 51be3372ec8ba07ef68a409956ea0eefa89fe7c5.  That commit assumes any value
> > other than 'true' is false.  It also sets the default values for
>
> I'm not sure how we could make it more consistent with the mentioned commit
> while only setting it to 'true' if the user haven't explicitly set the var
> as Dan asked in the previous version of the patch.

It seems to me that it can be easily fixed, e.g.:

if [ -z "${GRUB_DISABLE_LINUX_UUID}" ]; then
  GRUB_DISABLE_LINUX_UUID="true"
fi

Same for GRUB_DISABLE_LINUX_PARTUUID.

Does it make sense?

Daniel

