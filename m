Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdybz-0001fc-3z
	for mharc-grub-devel@gnu.org; Fri, 13 Jul 2018 09:59:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55250)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fdybx-0001eI-2S
	for grub-devel@gnu.org; Fri, 13 Jul 2018 09:59:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fdybs-0002vI-6J
	for grub-devel@gnu.org; Fri, 13 Jul 2018 09:59:53 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:45232)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fdybr-0002sw-SQ
	for grub-devel@gnu.org; Fri, 13 Jul 2018 09:59:48 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w6DDxj9c119154; Fri, 13 Jul 2018 13:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=bdBVWH2qf0a04DP6Uvjl6Eoa6kWKatQbQtdryA4YUsQ=;
	b=aADSIQeDzyVW/o6uNGv7zDzUGnTXoPzv3IozN54Nk8mQatD6q40TfYEOZvBOCbBKigWP
	jBIGlMNZAfzkN+yBRkoe0vegbKj/aT3pMLpxCVwHkikyKrpoKuU97SIg1SP3sSb2OaMo
	rUxm3+y98c+KavGX5SogTW1LHSpAxrWeyh30nYkeGNrqlvj8e1NTEIQgGHUjmH/GjtXh
	KwXa5eQlVKRObvyIpiAnGudQqitcbdHAcWoj26DxtU6NxLJtaOAFJ8qqFhLQzHp1PDxM
	SZCEf1zn9IwSCsI6BiU2r3iCCnwLNdEzaH2ZeO889Ljc6Qg8ROrtnmijhnumE+DwRNDl
	YA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2k2p7e7y6t-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 13 Jul 2018 13:59:44 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w6DDxhiS025686
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 13 Jul 2018 13:59:44 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w6DDxgVB029189;
	Fri, 13 Jul 2018 13:59:42 GMT
Received: from olila.local.net-space.pl (/10.175.213.3)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 13 Jul 2018 06:59:42 -0700
Date: Fri, 13 Jul 2018 15:59:38 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180713135938.GC26572@olila.local.net-space.pl>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
	<20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
	<20180712114436.GU26572@olila.local.net-space.pl>
	<20180712115249.4pm6m2orcyv4htcg@bivouac.eciton.net>
	<20180713112708.GY26572@olila.local.net-space.pl>
	<20180713125352.d7yyhgjuws5mgsok@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180713125352.d7yyhgjuws5mgsok@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8952
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807130116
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
X-List-Received-Date: Fri, 13 Jul 2018 13:59:54 -0000

On Fri, Jul 13, 2018 at 01:53:52PM +0100, Leif Lindholm wrote:
> On Fri, Jul 13, 2018 at 01:27:08PM +0200, Daniel Kiper wrote:
> > > > > (i386_)ieee1275 implements its own grub_reboot(), so that should be
> > > > > fine. (This does mean that i386_ieee1275 may currently be unable to
> > > > > load the reboot module on master.)
> > > >
> > > > Hmmm... So, it looks that your solution is safer. Then
> > > >
> > > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > >
> > > > If there are no objections I will apply this in a week or so.
> > >
> > > In that case, I think it may be worth extending the test to
> > >
> > > #if !defined (GRUB_MACHINE_EFI) && !defined (GRUB_MACHINE_IEEE1275)
> > >
> > > I had not noticed that bit when I sent the original patch.
> > >
> > > But this is theorising based on looking at source code without
> > > testing.
> >
> > Do you think about lib/ieee1275/reboot.c? It is used on PowerPC and SPARC only.
> > So, It seems to me that we do not need "!defined (GRUB_MACHINE_IEEE1275)" here.
>
> Oh, right.
>
> Then I think we still have a problem with I386_IEEE1275, but am less
> sure how to deal with it.

I have just build the i386-ieee1275 platform. It looks that the platform
uses standard i386 reboot mechanism. So, I would put #ifndef GRUB_MACHINE_EFI
like it was in original patch.

Daniel

