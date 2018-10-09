Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g9rXS-00006d-Sj
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2018 08:55:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43672)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1g9rXR-00006N-3c
	for grub-devel@gnu.org; Tue, 09 Oct 2018 08:55:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1g9rXI-0002fG-1a
	for grub-devel@gnu.org; Tue, 09 Oct 2018 08:54:59 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:47604)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1g9rXC-0002bc-TT
	for grub-devel@gnu.org; Tue, 09 Oct 2018 08:54:47 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w99CshnS104427; Tue, 9 Oct 2018 12:54:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=1X4SmWdwQ5hAvQG8OIWHZrL9H+CKqv1cww0f3Hriv+w=;
	b=N9IczEhFvUohuRZMripJ9hHzQgmQ2YJlqP1Xe0PVtR7yQQg7KHFkdgavRB2DcPzHKmQf
	Z1fpSVJ0OJX1qcPGtcak1WngqSYODlU0V8fAvl5IwG+o4h8u6HzmfhMOpW+teyYDHsWQ
	zgXwNtQNc0FJrrZ4rV04uGpCgGSdCSA1mOorLZWIM/jrjKzmHghOEXJWaGdm8iwWjEiF
	jy4usl5BRq/c8S1meBE3Ebc9JRPUSf9omUxrApt5ljVtbYz5xvt98AST8IyJzWX2T96y
	spUkuiCVrE8TdpT4eHHLUjd6jfFJeEJDjR1Cn4hgmHGRcr9E3k+8Xk0290Iex6j2P3/T
	ag== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2mxn0pw183-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 09 Oct 2018 12:54:42 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w99CsfYl017100
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 9 Oct 2018 12:54:41 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w99CseZL021556;
	Tue, 9 Oct 2018 12:54:40 GMT
Received: from olila.i.net-space.pl (/10.175.174.86)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 09 Oct 2018 12:54:40 +0000
Date: Tue, 9 Oct 2018 14:54:27 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, phcoder@gmail.com,
	xen-devel@lists.xen.org
Subject: Re: [PATCH 0/8] xen: add pvh guest support
Message-ID: <20181009125427.GA4472@olila.i.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20180215120250.GB19041@olila.local.net-space.pl>
	<99628ba5-f300-0d0a-0484-c357b38058c7@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <99628ba5-f300-0d0a-0484-c357b38058c7@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9040
	signatures=668706
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810090128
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
X-List-Received-Date: Tue, 09 Oct 2018 12:55:02 -0000

On Tue, Oct 09, 2018 at 11:35:28AM +0200, Juergen Gross wrote:
> On 15/02/2018 13:02, Daniel Kiper wrote:
> > Hi Juergen,
> >
> > Sorry for huge delay. It looks that I am recovering slowly and
> > probably I will have more time for reviews.
> >
> > On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
> >> This patch series adds support for booting Linux as PVH guest.
> >>
> >> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> >> platform grub is booted as a standalone image directly by Xen.
> >>
> >> For booting Linux kernel it is using the standard linux kernel
> >> loader. The only modification of the linux loader is to pass the
> >> ACPI RSDP address via boot parameters to the kernel, as that table
> >> might not be located at the usual physical address just below 1MB.
> >
> > AIUI PVH is quite generic idea and can be implemented by different
> > virtualization platforms. IIRC Maran Wilson works on PVH for KVM.
> > So, would not it make more sense to have platform independent GRUB2
> > PVH code and then on top of that build Xen and KVM support? Could
> > you do that?
>
> Finally I have some time to work on this series again.

Great! I was a bit afraid that it will never happen...

> I don't think this makes sense now for the following reasons:
>
> - Maran's series is stalled
> - The main work is hypervisor specific and I have no idea right now
>   what would be needed for KVM
> - Maran's series was targeted for a quick boot of the kernel right
>   from qemu without any other boot loader

OK, so, let's leave it aside.

I have seen new patchset. Thanks a lot! I will take a look at it this
or next week.

Daniel

