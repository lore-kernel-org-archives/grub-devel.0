Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6aA9-0005Xg-41
	for mharc-grub-devel@gnu.org; Wed, 20 Mar 2019 08:17:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:58244)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6aA7-0005Ft-ID
	for grub-devel@gnu.org; Wed, 20 Mar 2019 08:17:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6ZvK-0007YZ-Pl
	for grub-devel@gnu.org; Wed, 20 Mar 2019 08:02:23 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:40972)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h6ZvK-0007XW-DR
	for grub-devel@gnu.org; Wed, 20 Mar 2019 08:02:22 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2KBwbDq103732; Wed, 20 Mar 2019 12:02:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=qa+5yZY6Db1G+Ti7NiQMgSVM7SmfeW2rB7S8+hziD48=;
	b=jzvhIc2kOXFJnOIJG0Hgedjx6UjDBTYCYDw8DyQf0VcZkin8+6OkV3ukqrhuVgo3LiZ8
	C3R+9QBGy3onBhKRypXq2JhRw+tyWCHV1UlJX6DyvtqnP0qV700Fk9f5Xel6xA7cELyx
	+wW0g20Zy4fOhmCDPieMV4a42OXrQknVssO74kv8zv8q8bTAuOSvly2YNmLA/o9Y0f+E
	eaeGZQTL0GbD7tSX49aoJT5SCH8yKoto33acx/hhZrrpU9M4cCHTWcEIE50H2aIkhfWp
	O1PeouTblrVn88RRsw0ZkCtKG2RIFwN0xVomCcpZMaYC8b8UTJB0NfQ9zeqpD5sjlNXf
	ZQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2r8ssrj66p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 20 Mar 2019 12:02:20 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x2KC2J2a006904
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 20 Mar 2019 12:02:19 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2KC2JFZ015281;
	Wed, 20 Mar 2019 12:02:19 GMT
Received: from tomti.i.net-space.pl (/10.175.199.112)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 20 Mar 2019 05:02:18 -0700
Date: Wed, 20 Mar 2019 13:02:14 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ross Philipson <ross.philipson@oracle.com>
Cc: grub-devel@gnu.org, alexander.burmashev@oracle.com,
	eric.snowberg@oracle.com, leif.lindholm@linaro.org, phcoder@gmail.com
Subject: Re: [PATCH 0/5] Various GRUB build fixes
Message-ID: <20190320120214.rdjjvh7ds4kvqbq7@tomti.i.net-space.pl>
References: <20190319123918.19267-1-daniel.kiper@oracle.com>
	<d42f7d83-dc18-1003-61ef-39fceb769e1c@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d42f7d83-dc18-1003-61ef-39fceb769e1c@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9200
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903200095
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Wed, 20 Mar 2019 12:17:40 -0000

On Tue, Mar 19, 2019 at 11:16:52AM -0400, Ross Philipson wrote:
> On 03/19/2019 08:39 AM, Daniel Kiper wrote:
> > Hey,
> >
> > As in subject... I am CC-ing folks who were somehow involved in
> > doing/reviewing patches touching broken files. If I missed somebody
> > then sorry about that. Anyway, please take a look.
> >
> > There are still broken builds which I am going to fix soon. However,
> > fortunately most of our targets build without any issue right now.
> >
> > Daniel
> >
> >  grub-core/kern/compiler-rt.c              | 5 +++--
> >  grub-core/loader/ia64/efi/linux.c         | 3 +--
> >  grub-core/loader/mips/linux.c             | 2 +-
> >  grub-core/loader/powerpc/ieee1275/linux.c | 4 ++--
> >  include/grub/compiler-rt.h                | 4 +++-
> >  5 files changed, 10 insertions(+), 8 deletions(-)
> >
> > Daniel Kiper (5):
> >       verifiers: IA-64 fallout cleanup
>
> It seems like the things fixed in these two would have prevented
> compiling. I guess it was not tried on these platforms?

Nope.

> >       verifiers: PowerPC fallout cleanup
> >       verifiers: MIPS fallout cleanup>       mips: Enable __clzsi2()
> >       sparc: Enable __clzsi2() and __clzdi2()
> >
>
> Anyway, LGTM
>
> Reviewed-by: Ross Philipson <ross.philipson@oracle.com>

Thanks a lot! Patches have been pushed.

Daniel

