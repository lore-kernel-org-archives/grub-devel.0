Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eMYbo-0004zC-28
	for mharc-grub-devel@gnu.org; Wed, 06 Dec 2017 07:15:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36316)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eMYbm-0004yD-BE
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:15:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eMYbi-00063d-8C
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:15:26 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:38490)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eMYbh-00062l-L2
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:15:22 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.21/8.16.0.21) with SMTP id
	vB6CCIgD154581; Wed, 6 Dec 2017 12:15:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=lagwQir8w3+C3+zUbfjytpk7j4cq6gawUHBOHttqp7U=;
	b=cDhJrR9PgD/rZQH8km122jBiUJwAagaXJ1QJ+mQCi9kCQLa6ojy/QYbuz2HPZQ0vIOfy
	3pK7XX9VZmVLGAl7h9+s0g5+WgGDrzSXO6OoBPQEigUZ+NpBlnyoQmaZs6yaYxnrzhIA
	eMRhVoXMafpu1xO/RdWbYqidcC14mUNy1oUrpiHmID/3XIyParvcmfNM+tdRQ79mp6xQ
	N0bA6pNCSJ50sYCXcU+6JYMR+9mUZiqVk9ydd0uEfCCecB6y6eDfNQujVB8zDezpG+3y
	HczLD4pFTJkp7bfuxpVb/fiUIkpk9+Dssj7u1IVCscsCR7vnkyAQA0J85OetfRWVedfh
	jw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2epcvqgq5m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NOT); Wed, 06 Dec 2017 12:15:20 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vB6CFJ4k007672
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Wed, 6 Dec 2017 12:15:19 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vB6CFJBX013705;
	Wed, 6 Dec 2017 12:15:19 GMT
Received: from olila.local.net-space.pl (/10.175.204.109)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Dec 2017 04:15:18 -0800
Date: Wed, 6 Dec 2017 13:15:15 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Jordan Glover <Golden_Miller83@protonmail.ch>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH resend] Fix grub-mkconfig detecting .sig files as system
	images
Message-ID: <20171206121515.GY16962@olila.local.net-space.pl>
References: <u3BtgpqxWFG4-pGbl5XEh_BeezSvESc9PYzbBUbK48DnGYHUPbbcakSNSDiRUZYDkGdlvWwfTiRNRZyerLlPRnlzfA92oHgg0lCcPXUKAWg=@protonmail.ch>
	<20171130125552.GZ12877@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171130125552.GZ12877@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8736
	signatures=668641
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
	suspectscore=0
	malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 classifier=spam
	adjust=0 reason=mlx scancount=1 engine=8.0.1-1709140000
	definitions=main-1712060178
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
X-List-Received-Date: Wed, 06 Dec 2017 12:15:27 -0000

On Thu, Nov 30, 2017 at 01:55:52PM +0100, Daniel Kiper wrote:
> On Wed, Nov 29, 2017 at 08:35:37AM -0500, Jordan Glover wrote:
> > grub-mkconfig detects detached RSA signatures for kernel images used for signature checking as valid images and adds them to grub.cfg
> > as separate menuentries. This patch adds .sig extension to common blacklist.
> >
> > Signed-off-by: Jordan Glover <Golden_Miller83@protonmail.ch>
>
> LGTM, I will apply this next week.

Pushed!

Thanks,

Daniel

