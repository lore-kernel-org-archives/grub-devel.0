Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gVEeG-0004fW-PK
	for mharc-grub-devel@gnu.org; Fri, 07 Dec 2018 06:50:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50984)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gVEeE-0004fI-J4
	for grub-devel@gnu.org; Fri, 07 Dec 2018 06:50:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gVEeB-0007WY-B1
	for grub-devel@gnu.org; Fri, 07 Dec 2018 06:50:22 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:56252)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gVEe8-0007Ta-Ie
	for grub-devel@gnu.org; Fri, 07 Dec 2018 06:50:18 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wB7Arb2N164821; Fri, 7 Dec 2018 11:50:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	content-transfer-encoding : in-reply-to; s=corp-2018-07-02;
	bh=gCiQjATdecJLoTZukCdLADVUMd1gOmIgc3eaEciV3yI=;
	b=K7a9AuXt9ls1S3jR2FDxCTsPd920nxT13rqpaN3067hBLYbo4c4KnEw7zQwHjIGBM4uf
	aOsP88o1DKFjhfS76/rU+uO7ITFnBzvfqHsY4A0HszSsgK+1ZoZgFVo5aRtcz+PCGzJC
	2IH/1k+3iaojgVp0PggNc0oaFi26WN/pYCteeIt0qktn2m4xVnHSrC4VayoJkWtjuOYD
	LTBFuytIANq3Ri7JSfF3JHDE2up6d43yQrq1YWwGEqL8hf+CYoYdGl75KOC1lUKAytLV
	3wpwC2BBBMJMNQrq59oMD2ZtsBfwVzDBL84O1LhF+wHfToDwA9ZPoWMwEZwRcvaAYptx
	mQ== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2p3hqudj3s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 07 Dec 2018 11:50:12 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wB7Bo6Qe019290
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 7 Dec 2018 11:50:07 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wB7Bo4LY029359;
	Fri, 7 Dec 2018 11:50:04 GMT
Received: from tomti.i.net-space.pl (/10.175.204.95)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 07 Dec 2018 03:50:04 -0800
Date: Fri, 7 Dec 2018 12:50:00 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH v6.1 09/20] xen: add basic hooks for PVH in current code
Message-ID: <20181207115000.etujj6usmuog3bnl@tomti.i.net-space.pl>
References: <20181207073526.13686-1-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
In-Reply-To: <20181207073526.13686-1-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9099
	signatures=668679
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=993
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1812070095
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2130.oracle.com id
	wB7Arb2N164821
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
X-List-Received-Date: Fri, 07 Dec 2018 11:50:23 -0000

On Fri, Dec 07, 2018 at 08:35:26AM +0100, Juergen Gross wrote:
> Add the hooks to current code needed for Xen PVH. They will be filled
> with code later when the related functionality is being added.
>
> loader/i386/linux.c needs to include machine/kernel.h now as it needs
> to get GRUB_KERNEL_USE_RSDP_ADDR from there. This in turn requires to
> add an empty kernel.h header for some i386 platforms (efi, coreboot,
> ieee1275, xen).
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> V3: xenpvh->xen_pvh (Daniel Kiper)
>     adjust copyright date (Roger Pau Monn=E9)
> V5: update commit message (Daniel Kiper)
>     move including xen/hvm/start_info.h to the sources really needing
>       it (Daniel Kiper)
> V6.1: add empty kernel.h headers for i386 platforms

After this patch "xen_pvh: add build runes for grub-core" does not apply
any longer. May I ask you to rebase whole patch series on latest master
and resend it as v7?

>     It should be noted that i386_efi build is broken even without this
>     patch, but this is clearly beyond the scope of this series.

Could you tell me how exactly building fails?

Have you tested x86_64 efi and xen builds?

Daniel

