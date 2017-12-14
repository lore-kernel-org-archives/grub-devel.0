Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ePRYi-00007z-9x
	for mharc-grub-devel@gnu.org; Thu, 14 Dec 2017 06:20:12 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41847)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ePRYc-0008VR-1s
	for grub-devel@gnu.org; Thu, 14 Dec 2017 06:20:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1ePRYZ-0004NU-CZ
	for grub-devel@gnu.org; Thu, 14 Dec 2017 06:20:06 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:42588)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1ePRYZ-0004Ls-5L
	for grub-devel@gnu.org; Thu, 14 Dec 2017 06:20:03 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.21/8.16.0.21) with SMTP id
	vBEBCtFG182287; Thu, 14 Dec 2017 11:19:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=VpxDBXbqiaux0vSMNyh7pzQ0Bj/q6M/fJLSRD4Gzj+U=;
	b=YxwfWMdYWV2CHKW2O5mHGd/8jK+yKvewm7w/8gs5cRS1W2Bi3Qs2GUj/qZo803nz2/el
	OBe/siJXgftKQUwh4Es+3LqTMuxoavkazHmHZOep8QJIHAmmFykp8clA80ZfBAEQvcs1
	xFdBepQrG5NvvXH/tRQGT3225Z3ZiBeO+mqdMqwjzWbEGhGfJ2G9PMFsa+4ZzZGugtfC
	76fzygmo7lmFnN31AL3/voj/VgIEzB9kNBS6G8pX1hbpUUPPWUFig9fHLXOkWGf81hmG
	7QE9S3oCIVtnSxLzF96VvxmydxwDn77ztILIjJqR0y8Rr20CRjsmUTYTWYEFukoBh3Fs
	CQ== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2euqp505fn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 14 Dec 2017 11:19:59 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vBEBJvHX013486
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 14 Dec 2017 11:19:58 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vBEBJu6S032742;
	Thu, 14 Dec 2017 11:19:56 GMT
Received: from olila.local.net-space.pl (/10.175.190.18)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 14 Dec 2017 03:19:56 -0800
Date: Thu, 14 Dec 2017 12:19:52 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 0/8] xen: add pvh guest support
Message-ID: <20171214111952.GH4531@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171130210309.GC16962@olila.local.net-space.pl>
	<48481317-be7a-f91b-8e88-d8270eeee1eb@suse.com>
	<20171201111250.GF16962@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171201111250.GF16962@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8744
	signatures=668646
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1712140158
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 14 Dec 2017 11:20:11 -0000

On Fri, Dec 01, 2017 at 12:12:50PM +0100, Daniel Kiper wrote:
> On Fri, Dec 01, 2017 at 06:37:37AM +0100, Juergen Gross wrote:
> > On 30/11/17 22:03, Daniel Kiper wrote:
> > > On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
> > >> This patch series adds support for booting Linux as PVH guest.
> > >>
> > >> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> > >> platform grub is booted as a standalone image directly by Xen.
> > >>
> > >> For booting Linux kernel it is using the standard linux kernel
> > >> loader. The only modification of the linux loader is to pass the
> > >> ACPI RSDP address via boot parameters to the kernel, as that table
> > >> might not be located at the usual physical address just below 1MB.
> > >>
> > >> As the related Linux kernel patches are not yet accepted please
> > >> wait for this to happen before applying the series.
> > >
> > > So, may I review the patches or should I hold on? And could you
> > > provide a link to the "Linux kernel patches" mentioned above?
> >
> > Please review!
>
> Will do in a week or so.

Swamped by some urgent internal work. I will try to review this before
Xmas but if it do not happen then I will do it in the first halt of
January. Sorry for delays.

Daniel

