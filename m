Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fiIyj-0000Rz-Ml
	for mharc-grub-devel@gnu.org; Wed, 25 Jul 2018 08:33:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fiIyf-0000PG-3V
	for grub-devel@gnu.org; Wed, 25 Jul 2018 08:33:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fiIyc-0001do-3c
	for grub-devel@gnu.org; Wed, 25 Jul 2018 08:33:13 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:43428)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fiIyb-0001ZC-Pf
	for grub-devel@gnu.org; Wed, 25 Jul 2018 08:33:10 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w6PCTaRV028558; Wed, 25 Jul 2018 12:33:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=4T+tN5+qPPi/OL5uJCyW96RbU2aWFirrG9mTf7Af+T0=;
	b=drm1t1ZqWHYoK0UtV1zkLQrvxiz1TA6o48jWwQHe8wAIDuOxGEW0zeNY4pDBWgtF0BAZ
	zzsFPQGyerCQhUUPzG4Bd2myp7WBSTmNVgYhjzGOKeotvCLvx3QXx+yi46o9KkiRcsMK
	5rsGWFiwzDy6ac97ndK8t5RxVYj2qkeF1GLS7K5Nd1rAA1e4/um31AoP/3fVxwi7yLtE
	2Y52JP77BHPiOVM5F1Soy9zzJP590Zl7qPEs1WqceYY+GUTXX/jo6PI9m2PEM2F2PXQM
	p/LffTjY6g/d4N63OAIeIK0yl6ujOsoKYQCj2XzOVzNAuIka8TucPW/fnazlvEjMrolT
	/w== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2kbv8t56ex-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 25 Jul 2018 12:33:06 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w6PCX6Me025351
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 25 Jul 2018 12:33:06 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w6PCX61S019764;
	Wed, 25 Jul 2018 12:33:06 GMT
Received: from olila.i.net-space.pl (/10.175.188.127)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 25 Jul 2018 05:33:05 -0700
Date: Wed, 25 Jul 2018 14:33:01 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180725123301.GG4642@olila.i.net-space.pl>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
	<20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
	<20180712114436.GU26572@olila.local.net-space.pl>
	<20180712115249.4pm6m2orcyv4htcg@bivouac.eciton.net>
	<20180713112708.GY26572@olila.local.net-space.pl>
	<20180713125352.d7yyhgjuws5mgsok@bivouac.eciton.net>
	<20180713135938.GC26572@olila.local.net-space.pl>
	<20180713144657.hxcluubca6gvdrbc@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180713144657.hxcluubca6gvdrbc@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8964
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807250135
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Wed, 25 Jul 2018 12:33:16 -0000

On Fri, Jul 13, 2018 at 03:46:57PM +0100, Leif Lindholm wrote:
> On Fri, Jul 13, 2018 at 03:59:38PM +0200, Daniel Kiper wrote:
> > On Fri, Jul 13, 2018 at 01:53:52PM +0100, Leif Lindholm wrote:
> > > On Fri, Jul 13, 2018 at 01:27:08PM +0200, Daniel Kiper wrote:
> > > > > > > (i386_)ieee1275 implements its own grub_reboot(), so that should be
> > > > > > > fine. (This does mean that i386_ieee1275 may currently be unable to
> > > > > > > load the reboot module on master.)
> > > > > >
> > > > > > Hmmm... So, it looks that your solution is safer. Then
> > > > > >
> > > > > > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> > > > > >
> > > > > > If there are no objections I will apply this in a week or so.
> > > > >
> > > > > In that case, I think it may be worth extending the test to
> > > > >
> > > > > #if !defined (GRUB_MACHINE_EFI) && !defined (GRUB_MACHINE_IEEE1275)
> > > > >
> > > > > I had not noticed that bit when I sent the original patch.
> > > > >
> > > > > But this is theorising based on looking at source code without
> > > > > testing.
> > > >
> > > > Do you think about lib/ieee1275/reboot.c? It is used on PowerPC and SPARC only.
> > > > So, It seems to me that we do not need "!defined (GRUB_MACHINE_IEEE1275)" here.
> > >
> > > Oh, right.
> > >
> > > Then I think we still have a problem with I386_IEEE1275, but am less
> > > sure how to deal with it.
> >
> > I have just build the i386-ieee1275 platform. It looks that the platform
> > uses standard i386 reboot mechanism. So, I would put #ifndef GRUB_MACHINE_EFI
> > like it was in original patch.
>
> Yes, you are correct. This is handled (as you said) by i386_ieee1275
> not including lib/ieee1275/reboot.c.
>
> And indeed, since these are both in the reboot module (which I had
> somehow managed to miss), it would have triggered a build-time fault
> if it had been an issue.

So, I have pushed original version.

> Apologies for the noise.

Not a problem. Thanks for posting the patch.

Daniel

