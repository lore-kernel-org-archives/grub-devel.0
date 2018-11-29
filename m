Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSLLD-0006AL-OF
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 07:22:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34224)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLL8-00066d-BA
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:22:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLL4-0004cW-BI
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:22:42 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:46334)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gSLL4-0004Rr-1q
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:22:38 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wATCIxOF121409; Thu, 29 Nov 2018 12:22:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=ilIjR0kwA/ulmhyacM22+ctUzHSQZgI6wv2Hlji6+ss=;
	b=UHzytt5aS2Q6zpRS0AlekeG6QpPJDg5tF8CfHQkJFzyTAN4xspnAF2dyxZTDhsBmq7Xf
	8Dm4hdxzOqKhKK8U39li29K95/KNTp2Qxb/6rdDwVB2FO6clVNYg7NjKYGWWelhbn5tB
	AGcYC0dRivz46/3IxEyauybNCZIii546DeRPRgmt42OKPViIWPknCzreJ3Q6KYwcX4+x
	iQcvpfEMOlZ/I+iTxrId/dL+kL2Rpmng+l2K72neEW1GTxDTaNxv+ucZYKWw94fjYrZn
	nP2lPTupWdaFO0Nj/enR97oStHIiDCsUJwVowMl15YO7IecKB68+ps8mTzX+o01h1K4I
	CA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2nxy9rfu1p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 29 Nov 2018 12:22:34 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wATCMSjQ001478
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 29 Nov 2018 12:22:28 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wATCMRdg031892;
	Thu, 29 Nov 2018 12:22:27 GMT
Received: from tomti.i.net-space.pl (/10.175.193.102)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 29 Nov 2018 04:22:25 -0800
Date: Thu, 29 Nov 2018 13:22:21 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v6 00/20] xen: add pvh guest support
Message-ID: <20181129122221.a4pmp67xfdgvwfxo@tomti.i.net-space.pl>
References: <20181128135530.32545-1-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181128135530.32545-1-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9091
	signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811290106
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
X-List-Received-Date: Thu, 29 Nov 2018 12:22:43 -0000

On Wed, Nov 28, 2018 at 02:55:10PM +0100, Juergen Gross wrote:
> This patch series adds support for booting Linux as PVH guest.
>
> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> platform grub is booted as a standalone image directly by Xen.
>
> For booting Linux kernel it is using the standard linux kernel
> loader. The only modification of the linux loader is to pass the
> ACPI RSDP address via boot parameters to the kernel, as that table
> might not be located at the usual physical address just below 1MB.
>
> The related Linux kernel patches have been accepted for 4.20-rc4

Patch set LGTM. If there are no objections I will apply it in a week
or so.

Hans, may I add "Tested-by: Hans van Kranenburg <hans@knorrie.org>" to
the patches?

Juergen, thank you for doing the work.

Daniel

