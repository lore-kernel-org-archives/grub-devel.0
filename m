Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gDTXF-000082-Iy
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2018 08:05:45 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59448)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDTXD-00006P-3s
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:05:43 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gDTX9-00071h-SF
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:05:42 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:57890)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gDTX7-0006qF-CT
	for grub-devel@gnu.org; Fri, 19 Oct 2018 08:05:38 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9JC4A9O114280; Fri, 19 Oct 2018 12:05:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=GctT3a28iGP0NsSliH1UKCnLKL4YrwLcywerPF/n8BU=;
	b=D0yfPOO2j5CfM6cCGMhvpNfjoWv7uIOnsd5wiChCYUpPOzVgdnqq58zBask7H2wk7A8i
	E6WiyrpBW2HCmVX/KOYgWPji0IQR3Fe+ICtcaClcj7Sb3++dLrky8rmwMB4irdrvzyVG
	k3z1TdEIv+FypCb2O8/Nb2qSdJwOhbyayDxhpGb6MOUybttt384UucJoJVfvyECelzCl
	Bzg3xxLY8j3BrjgujdmMJMEOAOUFIgWXR3WJU78d7wRkg9N80MUH3ktIaLYyM0LHyEsd
	+QV7Uc0ILhcm4yRJoD+gvJSX+VOL9qaoOnwnEPRvVhlfGE4Vl5wS/VquR2QHGlrHRmwQ
	LA== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2n38nqkkmy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 19 Oct 2018 12:05:31 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9JC5U30001752
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 19 Oct 2018 12:05:30 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w9JC5UPY023643;
	Fri, 19 Oct 2018 12:05:30 GMT
Received: from olila.i.net-space.pl (/10.175.180.66)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 19 Oct 2018 05:05:29 -0700
Date: Fri, 19 Oct 2018 14:05:25 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 08/18] xen: add basic hooks for PVH in current code
Message-ID: <20181019120525.GE4422@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-9-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181009110317.6022-9-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9050
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=714
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810190109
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
X-List-Received-Date: Fri, 19 Oct 2018 12:05:44 -0000

On Tue, Oct 09, 2018 at 01:03:07PM +0200, Juergen Gross wrote:
> Add the hooks to current code needed for Xen PVH.

I am not against the code itself but it would be nice to know why you
add, AIUI, just stubs here which will be filled with proper code later.

Daniel

