Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eyzQa-0008Li-DR
	for mharc-grub-devel@gnu.org; Thu, 22 Mar 2018 08:34:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eyzQU-0008KU-DG
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:34:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eyzQP-00075n-UF
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:34:38 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:34942)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eyzQP-000737-J1
	for grub-devel@gnu.org; Thu, 22 Mar 2018 08:34:33 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w2MCNAtK031329
	for <grub-devel@gnu.org>; Thu, 22 Mar 2018 12:34:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=N8AaVxnL6iI/m1Qut7rec9BzR03sQf5SVmnCrWB1E0U=;
	b=ZLrOR8RHvWou62GG/Jnjf8zVsRBWvF/oe11Zinfjp6A490OTdNlFynaO5dVsru48t4in
	nzRpQEh/u5gl2u9YEvidJrLGgIrhKNV9To0Vzv47bD8pu7JeBBVy7MLlCLb4qlWAAm8y
	qqG54zpU/3AEYqOXAKyaWgAL47QWVPsltVdP3drRl+yNbHhD4+k2GBcxrr9gs0dwt/Fm
	j/F/Jd7A8Zxnec414QjkfLS9S1QmXRLKcbCih/UHWsGWhOj6vMuS4D5OFmS+UHh1hOAs
	IyT8Meq/89Z70ik/EwJApxYlS20V7raM0uG7h0DERglPIm8VcCO6V+uA0/nsNG2YswBj
	lg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2gvcep01pe-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 22 Mar 2018 12:34:30 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w2MCYTFT031809
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 22 Mar 2018 12:34:29 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w2MCYTkS007836
	for <grub-devel@gnu.org>; Thu, 22 Mar 2018 12:34:29 GMT
Received: from olila.local.net-space.pl (/10.175.160.193)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 22 Mar 2018 05:34:28 -0700
Date: Thu, 22 Mar 2018 13:34:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] ieee1275: NULL pointer dereference in
	grub_machine_get_bootlocation
Message-ID: <20180322123418.GE4647@olila.local.net-space.pl>
References: <1521042677-22017-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1521042677-22017-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8839
	signatures=668695
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=798
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803200127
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
X-List-Received-Date: Thu, 22 Mar 2018 12:34:43 -0000

On Wed, Mar 14, 2018 at 08:51:17AM -0700, Eric Snowberg wrote:
> Read from NULL pointer canon in function grub_machine_get_bootlocation.
> Function grub_ieee1275_canonicalise_devname may return NULL.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

