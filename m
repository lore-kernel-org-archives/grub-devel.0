Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRjPb-0001q0-QR
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 14:52:47 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44044)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRjPZ-0001gC-OK
	for grub-devel@gnu.org; Tue, 27 Nov 2018 14:52:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRjPU-0004kN-O7
	for grub-devel@gnu.org; Tue, 27 Nov 2018 14:52:45 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:57454)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gRjPU-0004jA-Ek
	for grub-devel@gnu.org; Tue, 27 Nov 2018 14:52:40 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wARJiFte080460; Tue, 27 Nov 2018 19:52:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=0uodFSvQXltLYFeKWas+uuUG6Y7hiD1twIvWpxxaqKQ=;
	b=iKmtVjc8jFnBid6GBLlMr3pgg/k7TuZJHQ0++IHZRPbAOZkd9RrNA0PGf/svotu1cu3b
	dSEQLykoktBiF5aIHN2iO8+kLw7ArYJahwf/EV3uSvfZUDo05phiHxehQ3KOmLzMRfQi
	jQg4D9TeNDDsVImz0cTGLjosBkaSUGCB0WZA1qXLCrB0mbhb1AN7kPOK9gPCq8Ox23jX
	xWS6IU5VJdhpaN7ZvnSolGnWsorhQdZv0AOdeCM45oQhja5TwdJiuIi94HQ7zUDCz01D
	1Y6VDsx14h93yBMmlYi6q7HlY03nJk8I3xcafxAqDKw3c7d9VXQ9tsO2KdQThT+QLtJh
	Aw== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2nxx2u68vq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Nov 2018 19:52:35 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wARJqYjn032420
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 27 Nov 2018 19:52:35 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wARJqY3K015851;
	Tue, 27 Nov 2018 19:52:34 GMT
Received: from tomti.i.net-space.pl (/10.175.171.161)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Nov 2018 11:52:33 -0800
Date: Tue, 27 Nov 2018 20:52:27 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v5 02/20] loader/linux: support passing rsdp address via
	boot params
Message-ID: <20181127195227.rp7iz2eukgsrlero@tomti.i.net-space.pl>
References: <20181121142855.13537-1-jgross@suse.com>
	<20181121142855.13537-3-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181121142855.13537-3-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=966
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811270168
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
X-List-Received-Date: Tue, 27 Nov 2018 19:52:46 -0000

On Wed, Nov 21, 2018 at 03:28:37PM +0100, Juergen Gross wrote:
> Xen PVH guests will have the RSDP at an arbitrary address. Support that
> by passing the RSDP address via the boot parameters to Linux.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

