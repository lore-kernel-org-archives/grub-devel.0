Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1flhMG-0003XQ-HM
	for mharc-grub-devel@gnu.org; Fri, 03 Aug 2018 17:11:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34397)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1flhMF-0003XJ-46
	for grub-devel@gnu.org; Fri, 03 Aug 2018 17:11:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1flhMA-00006S-4j
	for grub-devel@gnu.org; Fri, 03 Aug 2018 17:11:35 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:35076)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1flhM9-00006G-Q2
	for grub-devel@gnu.org; Fri, 03 Aug 2018 17:11:30 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w73L8uvC012180; Fri, 3 Aug 2018 21:11:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=3YBG3VfOkWcTuAGA1StgiXV093XHDzqFIsqafhi0gUc=;
	b=O0WAfy0KTcZ9gYmiPeQpoptY4XE8JnovXkHQfP/auVinSCiMQeJjZdYypKo94fzUQozU
	5eniq0/1HHocjNN8PDwpnCtbtTKgB3kLQleOY/a2jU438Fy+4ZzfLFjVKw3VjSCbP1VC
	7SqDm134RKmloKhtFX+bA4gZvhNvYgnjYWrU8KhH+ohhRMZcB9ZD9PQ2tKmNiYsCvHLp
	652zNEt+fn4kFHeMC4FrU8L6ziUcmpY/xW4HaQt5Lhyyw/F1n7MRmn2xA544vacrxczR
	0FM1Aovk+qjShDykeEGisP4fVFoeId5W7QrHJ6BxjIYvs74hkG8mOUkKj/Cnku1dCTVM
	kg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2kma043vdj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 03 Aug 2018 21:11:27 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w73LBQHO008334
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 3 Aug 2018 21:11:26 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w73LBPV6029808;
	Fri, 3 Aug 2018 21:11:25 GMT
Received: from olila.i.net-space.pl (/10.175.199.23)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 03 Aug 2018 14:11:25 -0700
Date: Fri, 3 Aug 2018 23:11:19 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Matthew Garrett <mjg59@srcf.ucam.org>
Cc: grub-devel@gnu.org, dpsmith.dev@gmail.com, eric.snowberg@oracle.com,
	javierm@redhat.com, jonmccune@google.com, kanth.ghatraju@oracle.com,
	keng-yu.lin@hpe.com, konrad.wilk@oracle.com, leif.lindholm@linaro.org, 
	phcoder@gmail.com, philip.b.tricca@intel.com, ross.philipson@oracle.com
Subject: Re: [PATCH RFC v2 1/5] verifiers: File type for fine-grained
	signature-verification controlling
Message-ID: <20180803211119.GS4608@olila.i.net-space.pl>
References: <1533303598-13233-1-git-send-email-daniel.kiper@oracle.com>
	<1533303598-13233-2-git-send-email-daniel.kiper@oracle.com>
	<20180803205641.GB1432@srcf.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180803205641.GB1432@srcf.ucam.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8974
	signatures=668707
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=845
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1808030228
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Fri, 03 Aug 2018 21:11:35 -0000

On Fri, Aug 03, 2018 at 09:56:41PM +0100, Matthew Garrett wrote:
> On Fri, Aug 03, 2018 at 03:39:54PM +0200, Daniel Kiper wrote:
> > +++ b/grub-core/commands/i386/nthibr.c
>
> Should this be a separate patch? It seems to be unrelated new
> functionality.

Yep, you are right. I will fix it in next version.

Daniel

