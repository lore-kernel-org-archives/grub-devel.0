Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gEYeZ-0005QZ-WB
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2018 07:45:48 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52063)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYeX-0005PN-Ra
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:45:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gEYeP-00005B-RH
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:45:43 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:44200)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gEYeP-0008VA-EL
	for grub-devel@gnu.org; Mon, 22 Oct 2018 07:45:37 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9MBiE6W114149; Mon, 22 Oct 2018 11:45:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=rv1TjKbUGj7qWoa7PVROOB9kiNc/oU5R7r+Fj2F+tk4=;
	b=nUHTB7jd0N9qTWPW0k60DL3HinZllruR2LzCe899oFxdcjlGuhN44BcJ0KJ+kzdUoTBR
	qcqtrCzTTFpSJjs7CFz5g5tay4fcbKRqt/Vl5KAY6fgJAL1RiyV1tl0n270fXS3dwTXr
	PQapNfjKWTcNRzjXXX8WaD8qI1hyfbBq+KZifNraImannFn50yH+8RQiHL+RkwacvIpF
	0esEVWZQ0QQT6ji5GzIOefc2k3XysXRidiNZUD58mpr1reh071P7cQd4eYGyGfYn1E+8
	GBuBXqzozcftrburBcebkTxLfoRY0hnc/5HtJo3NhO5AzSts6uvsfMpYyZ/W5NwxSYsf
	zQ== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2120.oracle.com with ESMTP id 2n7w0qdugd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 22 Oct 2018 11:45:34 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9MBjXJH032287
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 22 Oct 2018 11:45:34 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9MBjXtv005632;
	Mon, 22 Oct 2018 11:45:33 GMT
Received: from olila.i.net-space.pl (/10.175.186.189)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Oct 2018 04:45:33 -0700
Date: Mon, 22 Oct 2018 13:45:29 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 15/18] grub-module-verifier: Ignore all_video for xenpvh
Message-ID: <20181022114529.GE4548@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-16-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-16-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9053
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810220103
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
X-List-Received-Date: Mon, 22 Oct 2018 11:45:46 -0000

On Tue, Oct 09, 2018 at 01:03:14PM +0200, Juergen Gross wrote:
> From: Hans van Kranenburg <hans@knorrie.org>
>
> This solves the build failing with "Error: no symbol table and no
> .moddeps section"
>
> Also see:
> - 6371e9c10433578bb236a8284ddb9ce9e201eb59
> - https://savannah.gnu.org/bugs/?49012
>
> Signed-off-by: Hans van Kranenburg <hans@knorrie.org>

Except s/xenpvh/xen_pvh/ Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

