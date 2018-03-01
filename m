Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1erP0c-0000Av-05
	for mharc-grub-devel@gnu.org; Thu, 01 Mar 2018 09:16:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57388)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1erP0a-00009p-I5
	for grub-devel@gnu.org; Thu, 01 Mar 2018 09:16:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1erP0W-0001NZ-H9
	for grub-devel@gnu.org; Thu, 01 Mar 2018 09:16:32 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:53256)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1erP0W-0001N0-8Z
	for grub-devel@gnu.org; Thu, 01 Mar 2018 09:16:28 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w21EBTVO031091; Thu, 1 Mar 2018 14:16:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=2y+FuMCp5x40A36vYYmZqrV19RpfvGSLc4Pm6fRZjCE=;
	b=VjjqzEpv8zm1graeZUlojlWr8kGhr+iNh35Smllf8B8OE5Ld7K8QYoaOxORcSha/Y5YT
	E7wkddEfqxtSXh8/YrFAM6DoHDTab56R8W6vczuKOT9vMnErBjbczI8XNbxnFrwy9JvI
	UQ53IiWB6GUggyQCgwvBxnGtyXnkWVmH0Eysl62qD7ulotGWuijIJWLGKrJJXYpxdgh7
	3F9A5W5XBNtFJBbfwRHwaBpdsOM+RG5Umm4/9OB3WYu7l53fTuiBXV4NeSuVMlMCfHsK
	AWoCY5zZLh9SQ418xmsnaaAYFARm3JmHfqPZc9oecRE2/Bfiv/u5FmIOpey67nHDtyJf
	yA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2gejrp845k-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 01 Mar 2018 14:16:25 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w21EGNev031937
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 1 Mar 2018 14:16:25 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w21EGNrc002347;
	Thu, 1 Mar 2018 14:16:23 GMT
Received: from olila.local.net-space.pl (/10.175.222.53)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 01 Mar 2018 06:16:22 -0800
Date: Thu, 1 Mar 2018 15:16:18 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org, glaubitz@physik.fu-berlin.de
Subject: Re: [PATCH 0/7] Add additional IEEE1275 methods
Message-ID: <20180301141618.GG20614@olila.local.net-space.pl>
References: <cover.1519694571.git.eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1519694571.git.eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8818
	signatures=668682
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=695
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1803010180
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
X-List-Received-Date: Thu, 01 Mar 2018 14:16:33 -0000

On Mon, Feb 26, 2018 at 05:34:13PM -0800, Eric Snowberg wrote:
> Add additional IEEE1275 methods.  This is in preparation for a follow on patch
> that will make use of all of them.

In general Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com> +/- some
nit picks which I fix during commit. I will do that in a week or so if
there are no objections.

Daniel

