Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iBIFH-0005Lb-8B
	for mharc-grub-devel@gnu.org; Fri, 20 Sep 2019 08:42:44 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47777)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iBIF7-0005Gy-Nv
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:42:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iBIF4-0003SF-Ri
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:42:32 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:37970)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iBIF4-0003Oh-B3
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:42:30 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8KCZSeD115706;
 Fri, 20 Sep 2019 12:42:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=ABgyAp7NjMZ4hRansDc72/IPi3B/IOfEsRvrNKOPNE4=;
 b=SRN+FTgn7B32m6zMH0/Doi3j8pk9umlsa00sqRjIemcrc8oaL9eMMcwWSrWZ5ybmmAt6
 N83a5v1xcK/T+TLrDUNWfeS1OazFt2vtYI5tT+71hFlgevZJnqPEh8oWDK5jEu8R2h0n
 wAVpb48114lVYyMOBnOySc5x5UPKpV8de+suOmipKnQUyH/j9RdihT6AgEgk8OiSpSeb
 VKSUJ6VXmzHhVvnIV6S2YAOGZLKfnmKjmL4xM2UsNyq676kQenGJayERaS7/NtKhpjEF
 UgBxmCpJwda/RlhidBRUi5OyyCDEictvPM9B+yG1vLaTl6DP1UA0nkBvX5QoPMnx2RWn Fg== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by aserp2120.oracle.com with ESMTP id 2v3vb4t6jf-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2019 12:42:25 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8KCdWjH117327;
 Fri, 20 Sep 2019 12:42:24 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by userp3030.oracle.com with ESMTP id 2v3vbcy9cr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2019 12:42:24 +0000
Received: from abhmp0022.oracle.com (abhmp0022.oracle.com [141.146.116.28])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x8KCgNRb008463;
 Fri, 20 Sep 2019 12:42:23 GMT
Received: from tomti.i.net-space.pl (/10.175.182.30)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 20 Sep 2019 05:42:23 -0700
Date: Fri, 20 Sep 2019 14:42:19 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: nvinson234@gmail.com, grub-devel@gnu.org, Peter Jones <pjones@redhat.com>, 
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Add GRUB_DISABLE_UUID.
Message-ID: <20190920124219.6gflaua6od6jjexw@tomti.i.net-space.pl>
References: <20190917154845.1937-1-javierm@redhat.com>
 <20190918123909.gkwdjrlqj65jcrkn@tomti.i.net-space.pl>
 <07dd1b5f-797b-627a-d47d-28b0048ac204@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <07dd1b5f-797b-627a-d47d-28b0048ac204@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9385
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909200121
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9385
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909200121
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
X-List-Received-Date: Fri, 20 Sep 2019 12:42:38 -0000

On Thu, Sep 19, 2019 at 02:20:06PM +0200, Javier Martinez Canillas wrote:
> Hello Daniel,
>
> On 9/18/19 2:39 PM, Daniel Kiper wrote:
> > Adding Nicholas...
> >
> > On Tue, Sep 17, 2019 at 05:48:45PM +0200, Javier Martinez Canillas wrote:
> >> From: Peter Jones <pjones@redhat.com>
> >>
> >> This will cause "search --fs-uuid --set=root ..." not to be generated by
> >> grub2-mkconfig, and instead simply attempt to use the grub device name
> >> as it understands it.
> >>
> >> Signed-off-by: Peter Jones <pjones@redhat.com>
> >> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> >
> > We have this functionality in GRUB upstream. Please take a look at
> > commit 51be3372e (templates: Update grub script template files).
> > Could you pick it up in RH/Fedora?
> >
>
> That commit does something different if I'm reading it correctly. It's about
> allowing to set the root kernel command line parameter to a PARTUUID instead
> of a UUID or a device name, by using the grub-probe --target=partuuid option.
>
> But Peter's patch is about setting the root param to a device name instead
> of a UUID.
>
> And also about not adding search commands in the grub.cfg to set the $root
> and $boot grub environment variables by searching using a UUID.
>
> Now digging more I found that there's already a GRUB_DISABLE_LINUX_UUID option

There are two variables: GRUB_DISABLE_LINUX_UUID and GRUB_DISABLE_LINUX_PARTUUID.

> for the first part, so we only need to add an option for the second part.

OK.

> Since this is not about Linux not using a UUID but grub not using it, I think
> that we should add another option as this patch does. So GRUB_DISABLE_LINUX_UUID
> would disable using a UUID for the root param and GRUB_DISABLE_UUID would be
> about disabling using a UUID to set the $root (and $boot) variables in grub.
>
> GRUB_DISABLE_UUID=true probably should imply GRUB_DISABLE_LINUX_UUID=true also

OK but only if GRUB_DISABLE_LINUX_UUID is not set explicitly. And what
about GRUB_DISABLE_LINUX_PARTUUID?

> I think. But I guess is OK to have separate options and the user could set both
> if want to disable using the UUID for Linux and grub.
>
> Another option is to extend GRUB_DISABLE_LINUX_UUID semantics and don't add
> search commands if this is set to true, but I'm not sure if that's correct.

Hmmm... Probably I prefer former approach...

Daniel

