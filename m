Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRy4N-0000CJ-Eq
	for mharc-grub-devel@gnu.org; Wed, 28 Nov 2018 06:31:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46161)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRy4K-0000AC-OG
	for grub-devel@gnu.org; Wed, 28 Nov 2018 06:31:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRy4G-0001B6-Ht
	for grub-devel@gnu.org; Wed, 28 Nov 2018 06:31:48 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:49710)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gRy4F-00019f-NK
	for grub-devel@gnu.org; Wed, 28 Nov 2018 06:31:44 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wASBTBR7151233; Wed, 28 Nov 2018 11:31:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Eku0P4xRykLyOgegefby8B3WG4JVFzJQcG9RPCMHiaM=;
	b=deizRLJgi5wZgTII8/LgjFoYr++TvqyuYXLrabIOnyx40shMTfAWFuHuGkwZuQofjIWc
	3MMg3yJm93RdAkSc7iCTo4y69mh9vo7Eldsl6Q54JDDemM9+KPdNOAdEFCHNaiV/diqy
	FAIUmSUq5xWGTrc4tVPGVcNzY0jmeAiKn5y5qAIjtP44EWkImpv6rLyL/Hyi8BajaW8K
	sIey4SujjE6goAQIlYfGA5FZ/ewFx7jcq85Rs73WzKrV2uRMcflY/2tea0qbiM4KKEWt
	psSWj/hpDYuqK6F2q4Rb0ZaFrLes2KujiJsvD7ZdiwsC6i5KJH3xDrDhyUPKMtrKn1Xt
	Pg== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2120.oracle.com with ESMTP id 2nxxkqhkh8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 28 Nov 2018 11:31:32 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id wASBVVIS014226
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 28 Nov 2018 11:31:32 GMT
Received: from abhmp0020.oracle.com (abhmp0020.oracle.com [141.146.116.26])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wASBVVaM025365;
	Wed, 28 Nov 2018 11:31:31 GMT
Received: from tomti.i.net-space.pl (/10.175.222.155)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 28 Nov 2018 03:31:31 -0800
Date: Wed, 28 Nov 2018 12:31:27 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v5 01/20] xen: add some xen headers
Message-ID: <20181128113127.6vej2pzrb4frdzje@tomti.i.net-space.pl>
References: <20181121142855.13537-1-jgross@suse.com>
	<20181121142855.13537-2-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181121142855.13537-2-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=940
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811280104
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
X-List-Received-Date: Wed, 28 Nov 2018 11:31:50 -0000

On Wed, Nov 21, 2018 at 03:28:36PM +0100, Juergen Gross wrote:
> In order to support grub2 in Xen PVH environment some additional Xen
> headers are needed as grub2 will be started in PVH mode requiring to
> use several HVM hypercalls and structures.
>
> Add the needed headers from Xen 4.10 being the first Xen version with
> full (not only experimental) PVH guest support.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

When I apply this patch I get this:

  Applying: xen: add some xen headers
  .git/rebase-apply/patch:723: trailing whitespace.
   *
  .git/rebase-apply/patch:725: trailing whitespace.
   *
  .git/rebase-apply/patch:764: trailing whitespace.
   * Maximum # bits addressable by the user of the allocated region (e.g., I/O
  .git/rebase-apply/patch:765: trailing whitespace.
   * devices often have a 32-bit limitation even in 64-bit systems). If zero
  .git/rebase-apply/patch:766: trailing whitespace.
   * then the user has no addressing restriction. This field is not used by
  warning: squelched 7 whitespace errors
  warning: 12 lines add whitespace errors.

Could you fix this?

Daniel

