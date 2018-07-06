Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbSEI-0007E5-Km
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 11:01:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53428)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSED-0007DY-S0
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:01:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbSEB-0000Zm-5t
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:00:57 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:43236)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbSEA-0000YW-Td
	for grub-devel@gnu.org; Fri, 06 Jul 2018 11:00:55 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66EwiPZ098386; Fri, 6 Jul 2018 15:00:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=P/lliaaYD3MI2vbAgMpUrq2iVZXr3QFhSazh7utmNVQ=;
	b=Z9NtuH9nN0+XdrWXZ5VHj5UaZO9HmmW8N3hHW7JCKSLsSMG/DX11+Rh+c6+SFjq2LbMh
	I+7b5gJ3gT5IQWfh4AuJUrsYBSMd/9o7wEHhi/ApNpKHBjGMaCmsFgiodHfH8Nj+Wc3+
	u/tnU9blsyODCJgjZgNIvdJD0Y+Uf9PPvJu4UN1Hog2ISHaCMbTeWg89eL9Bgv6RdaWj
	1Kwn5F5TtKkD2a6zwidtD35rZRD3fogRXWMVVK0TiAhicn1tcndvuehmblvkV3fgqpXH
	SyXUmnS4vv54gzhKB9JJHqnR0F9jbTAYn6i5bF7vYLga6C7x74UKtGhAbmBzdsG1AFFN
	hQ== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2k0dnta35s-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 15:00:50 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w66F0nJJ020611
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 15:00:50 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w66F0n65024531;
	Fri, 6 Jul 2018 15:00:49 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 08:00:48 -0700
Date: Fri, 6 Jul 2018 17:00:45 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/6] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20180706150045.GM26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-2-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180627171720.27028-2-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=696
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060165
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
X-List-Received-Date: Fri, 06 Jul 2018 15:01:01 -0000

On Wed, Jun 27, 2018 at 06:17:15PM +0100, Leif Lindholm wrote:
> There are several implementations of this function in the tree.
> Add a central version in grub-core/efi/mm.c.

I am happy with the code itself but I am not sure why you are
not replacing these "several implementations of this function"
in the existing code. I would like to see a patch which does that.

Daniel

