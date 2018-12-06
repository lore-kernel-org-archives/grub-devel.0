Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gUvlk-0001dE-Ls
	for mharc-grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53557)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUvli-0001bJ-C6
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gUvlf-0008Hn-7H
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:50 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:41040)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gUvle-0008Gn-TM
	for grub-devel@gnu.org; Thu, 06 Dec 2018 10:40:47 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB6FdONg096724; Thu, 6 Dec 2018 15:40:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=FfvDiXTgMygavWc2WbsqlkDspcblyp62F1tKclY2Xo8=;
	b=bEErWARttkKEMfdSoMm7pDUTtDF1dFtEeyWRXIaYfEr7u9Zt/b4VBF0tPXZWA0qp9171
	3oCRQIywztNqXBCxQ5zJxLt5iWBs5s6sQgzLMJi6W8RvWXGRui6nIzz8gLuObEvOIHDR
	7qaeC2xngVDXZvbEhgN5zM8XRPFVa4PKxaHzJ6hxbqnh4FQYkZA5+ok1mrQLbk9FG58O
	VYmo0gzrChLzfuh/YnrCn+t3C1X1vF8Id7SEPIHq3wWbNfn/U4CZ8MzT+CLs88xFtmjP
	ikRIOVqxteun5bU+r7TnPhLz/n3XS5/6Eogban14jqK2xCoI/YbobWWAMqo378ICRbKP
	RQ== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2p3hqu908g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 06 Dec 2018 15:40:41 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wB6Feeuq025981
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 6 Dec 2018 15:40:41 GMT
Received: from abhmp0018.oracle.com (abhmp0018.oracle.com [141.146.116.24])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wB6FeedE026261;
	Thu, 6 Dec 2018 15:40:40 GMT
Received: from tomti.i.net-space.pl (/10.175.168.4)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 06 Dec 2018 07:40:40 -0800
Date: Thu, 6 Dec 2018 16:40:35 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ross Philipson <ross.philipson@oracle.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xenproject.org, farrah.chen@intel.com, 
	fu.wei@linaro.org, julien.grall@arm.com, lee.jones@linaro.org,
	leif.lindholm@linaro.org, phcoder@gmail.com, xudong.hao@intel.com
Subject: Re: [GRUB PATCH 1/2] verifiers: Xen fallout cleanup
Message-ID: <20181206154035.iuqtozijvnt5u5nb@tomti.i.net-space.pl>
References: <20181206134033.19884-1-daniel.kiper@oracle.com>
	<20181206134033.19884-2-daniel.kiper@oracle.com>
	<794ff5c1-2ccd-ace9-3c41-c7b6c08c198e@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <794ff5c1-2ccd-ace9-3c41-c7b6c08c198e@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9098
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812060133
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
X-List-Received-Date: Thu, 06 Dec 2018 15:40:51 -0000

On Thu, Dec 06, 2018 at 10:37:43AM -0500, Ross Philipson wrote:
> On 12/06/2018 08:40 AM, Daniel Kiper wrote:
> > Xen fallout cleanup after commit ca0a4f689 (verifiers: File type for
> > fine-grained signature-verification controlling).
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/loader/i386/xen.c | 14 +++++++-------
> >  1 file changed, 7 insertions(+), 7 deletions(-)
> >
> > diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
> > index 1a99ca72c..8f662c8ac 100644
> > --- a/grub-core/loader/i386/xen.c
> > +++ b/grub-core/loader/i386/xen.c
> > @@ -645,10 +645,10 @@ grub_cmd_xen (grub_command_t cmd __attribute__ ((unused)),
> >
> >    grub_xen_reset ();
> >
> > -  grub_create_loader_cmdline (argc - 1, argv + 1,
> > -			      (char *) xen_state.next_start.cmd_line,
> > -			      sizeof (xen_state.next_start.cmd_line) - 1);
> > -  err = grub_verify_string (xen_state.next_start.cmd_line, GRUB_VERIFY_MODULE_CMDLINE);
> > +  err = grub_create_loader_cmdline (argc - 1, argv + 1,
> > +				    (char *) xen_state.next_start.cmd_line,
> > +				    sizeof (xen_state.next_start.cmd_line) - 1,
> > +				    GRUB_VERIFY_KERNEL_CMDLINE);
>
> How did this compile previously if you were missing an argument to
> grub_create_loader_cmdline?

This is only build if xen platform is enabled. Otherwise this file is
not used.

Daniel

