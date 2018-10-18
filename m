Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD94n-0007X6-Rz
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 10:15:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59232)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD94l-0007Wn-Sg
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:15:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD94h-0002jZ-Sp
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:14:59 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:42130)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD94a-0002dT-3i
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:14:50 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IEEiCV046548; Thu, 18 Oct 2018 14:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=UlcdDTyk252FdWwMImuouJhJ0BZqHfaUYf+HKIH5qqA=;
	b=m5GB6NeYpxjKUQE1zaZ3wBsWMH8FWejdalchYIkKiwSxlvfH9BzlJLL+2uU7wYXbHVFS
	eMvRfDmmcHPx9jb6rVebIzVmlC11Znm8YzDRP/+oUHaTPvqwjdYCMnkucli39s649dEw
	x2up9ZgDeetybFuYNGYVRpYfR1tOoppXWw+7M6Kj+ojg1OWYhsEKiinadFFB0F4RILSc
	2dFxpJDrTD9Tsm39hK+iWl2ZFgwu4uJsCXtworLC6mcUdHkuMU9O5oKkj3z9oIlEXwPm
	rfA7Dm0INPsNwbpayJrAak7qkJlUTlIjoGwuqVpxFxLXWL0BS/N8dJyPxyTmx5C3rt46
	9Q== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2n39brpn3j-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 14:14:44 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IEEawo004994
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 14:14:36 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9IEEZUG000604;
	Thu, 18 Oct 2018 14:14:35 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 07:14:35 -0700
Date: Thu, 18 Oct 2018 16:14:31 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, hans@knorrie.org,
	phcoder@gmail.com, xen-devel@lists.xen.org
Subject: Re: [PATCH v2 01/18] xen: add some xen headers
Message-ID: <20181018141431.GC4549@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-2-jgross@suse.com>
	<20181018134516.GA4549@olila.i.net-space.pl>
	<5857515d-5e5b-85a4-e3d2-da616ea6fb66@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5857515d-5e5b-85a4-e3d2-da616ea6fb66@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=925
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180124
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
X-List-Received-Date: Thu, 18 Oct 2018 14:15:00 -0000

On Thu, Oct 18, 2018 at 04:04:04PM +0200, Juergen Gross wrote:
> On 18/10/2018 15:45, Daniel Kiper wrote:
> > On Tue, Oct 09, 2018 at 01:03:00PM +0200, Juergen Gross wrote:
> >> In order to support grub2 in Xen PVH environment some additional Xen
> >> headers are needed as grub2 will be started in PVH mode requiring to
> >> use several HVM hypercalls and structures.
> >>
> >> Add the needed headers from Xen 4.10 being the first Xen version with
> >> full (not only experimental) PVH guest support.
> >
> > Should not we use the latest one? 4.11?
>
> Hmm, that shouldn't really matter here. All used interfaces are
> stable, so in case we don't need any later add-ons (which we don't)
> using the 4.10 ones must be fine.

OK, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

