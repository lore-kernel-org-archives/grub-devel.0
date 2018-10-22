Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEYCQ-0004Jl-Ti
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 07:16:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYCP-0004Jd-03
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:16:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYCK-0005gB-Vg
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:16:40 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:49414)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gEYCK-0005ZW-Mb
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:16:36 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9MBDfcH090552; Mon, 22 Oct 2018 11:16:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=B5H33yWr1wxSBOwUwnWMLN+fr94Rl9a+tJTuE+V/wMs=;
	b=YzsGEDhQN+nzqeLSlvgnX/5eyboMBnsMSFORZfkBhXUvG84KYSTbTIeNSumeM8vzki1k
	2HfsncpNSE/q+yWtCeZ0NeU/nJQXBD5owFwOLBelIJ6L82E5CEQ60bEy4kcl0B7SCCjE
	RYb4lnUKsaDu1n8CLfLIdx7N97ntHUzqON4SgrXLrVM0nNk5c1fBc8ziSBPZ04FfQWWK
	FrtG5c0KTaCv/OwAr+MH7aN3xoymhI7Cjjv6yH9YrRzqVrRykOv2Rye9PNaT3s7hPjs0
	K/Hr+1oGEXcKR9/qofhmGII5IZ1eZsILyd9Q2X1d1O4mH0clt+Ey9GiZ3/vkFmU7pp4U
	rg== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2n7w0qdqpx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 22 Oct 2018 11:16:27 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w9MBGQxF008332
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 22 Oct 2018 11:16:26 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9MBGM2c030695;
	Mon, 22 Oct 2018 11:16:22 GMT
Received: from olila.i.net-space.pl (/10.175.186.189)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Oct 2018 04:16:21 -0700
Date: Mon, 22 Oct 2018 13:16:09 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>,
	grub-devel@gnu.org, hans@knorrie.org, phcoder@gmail.com,
	xen-devel@lists.xen.org
Subject: Re: [Xen-devel] [PATCH v2 08/18] xen: add basic hooks for PVH in
	current code
Message-ID: <20181022111609.GA4548@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-9-jgross@suse.com>
	<20181019153327.giznmhrlxxjjmjsb@mac.bytemobile.com>
	<f932643f-bdce-7bed-55d2-39addfda50d2@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <f932643f-bdce-7bed-55d2-39addfda50d2@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9053
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=2
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810220100
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2120.oracle.com id
	w9MBDfcH090552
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
X-List-Received-Date: Mon, 22 Oct 2018 11:16:41 -0000

On Fri, Oct 19, 2018 at 05:52:44PM +0200, Juergen Gross wrote:
> On 19/10/2018 17:33, Roger Pau Monn=E9 wrote:
> > On Tue, Oct 09, 2018 at 01:03:07PM +0200, Juergen Gross wrote:
> >> Add the hooks to current code needed for Xen PVH.
> >>
> >> Signed-off-by: Juergen Gross <jgross@suse.com>
> >> ---
> >>  grub-core/kern/i386/xen/pvh.c         | 36 ++++++++++++++++++++++++=
+++++++++++
> >>  grub-core/kern/i386/xen/startup_pvh.S | 29 ++++++++++++++++++++++++=
++++
> >>  grub-core/kern/xen/init.c             |  6 ++++++
> >>  include/grub/i386/xenpvh/kernel.h     | 30 ++++++++++++++++++++++++=
+++++
> >>  include/grub/xen.h                    |  6 ++++++
> >>  5 files changed, 107 insertions(+)
> >>  create mode 100644 grub-core/kern/i386/xen/pvh.c
> >>  create mode 100644 grub-core/kern/i386/xen/startup_pvh.S
> >>  create mode 100644 include/grub/i386/xenpvh/kernel.h
> >>
> >> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen=
/pvh.c
> >> new file mode 100644
> >> index 000000000..182ef95f9
> >> --- /dev/null
> >> +++ b/grub-core/kern/i386/xen/pvh.c
> >> @@ -0,0 +1,36 @@
> >> +/*
> >> + *  GRUB  --  GRand Unified Bootloader
> >> + *  Copyright (C) 2011  Free Software Foundation, Inc.
> >
> > Isn't this header (and the ones below) kind of off at least year
> > wise?
>
> Hmm, only a little bit :-)
>
> Will update.

Please do this for all headers in the patchset

Daniel

