Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gMx8G-00054O-HU
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 10:31:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54387)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gMx8C-00052H-EV
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:31:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gMx88-0002WK-KX
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:31:04 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:41628)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gMx86-0002Ju-Kk
	for grub-devel@gnu.org; Wed, 14 Nov 2018 10:31:00 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wAEFO1WI041521; Wed, 14 Nov 2018 15:30:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=jiwvr3SXHAyJ1I26jwdt13kJWI19Arar861yLledCEE=;
	b=x66AgzGxvmp2AOtPM1ZffBLtWOtfSW/VFxGFheaPnlK9rOyfoBSicSczX8jgLizMFK91
	BH4M+BbAyBziy458DjxDZuIG1RcSDxH+mtaiFd48Id3O/Lp3Z8huQCujL+OEx0afbu2J
	ou95Ha0cHf83pFH4s08o3cvNjxV0etEsLw1AiHT9miOZtoR+ey57KyYfoWMQNXVE6zLz
	5cp4O0mc5bLVB0BK+oG7w9r54+qAeuWoStElGqSPAePaQarZScx5Eg+FksspqUy0JOra
	NpXGm4l7z6z2uZwwwiiML3cs6KCrFuXPqZ0eQNdX35wF48ykb0bRtVJpoR8MHKIfgMZs
	TA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2nr7cs45d4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 14 Nov 2018 15:30:41 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wAEFUdge026870
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 14 Nov 2018 15:30:41 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wAEFUb3m002250;
	Wed, 14 Nov 2018 15:30:37 GMT
Received: from tomti.i.net-space.pl (/10.175.215.95)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 14 Nov 2018 07:30:37 -0800
Date: Wed, 14 Nov 2018 16:30:33 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Roger Pau =?iso-8859-1?Q?Monn=E9?= <roger.pau@citrix.com>
Cc: Juergen Gross <jgross@suse.com>, hans@knorrie.org, grub-devel@gnu.org,
	phcoder@gmail.com, xen-devel@lists.xen.org
Subject: Re: [Xen-devel] [PATCH v4 12/19] xen: add PCI MMIO areas to memory map
Message-ID: <20181114153033.nh247pdxrczop6wd@tomti.i.net-space.pl>
References: <20181102123738.16395-1-jgross@suse.com>
	<20181102123738.16395-13-jgross@suse.com>
	<20181109191457.GF4363@olila.i.net-space.pl>
	<20181114124916.7rsijjparzqdc3hr@mac>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20181114124916.7rsijjparzqdc3hr@mac>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9076
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=864
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811140139
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by aserp2120.oracle.com id
	wAEFO1WI041521
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Wed, 14 Nov 2018 15:31:07 -0000

On Wed, Nov 14, 2018 at 01:49:16PM +0100, Roger Pau Monn=E9 wrote:
> On Fri, Nov 09, 2018 at 08:14:57PM +0100, Daniel Kiper wrote:
> > On Fri, Nov 02, 2018 at 01:37:31PM +0100, Juergen Gross wrote:
> > > Add possible PCI space MMIO areas as "Reserved" to the memory map i=
n
> > > order to avoid using those areas for special Xen pages later.
> > >
> > > Signed-off-by: Juergen Gross <jgross@suse.com>
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> but I would like =
to
> > here something from Roger here too.
>
> I've almost missed this one, could you please Cc me next time?

Ahhh, sorry about that. However, I think that it will be much easier if
Juergen will CC you on next version of these patches. Juergen?

Daniel

