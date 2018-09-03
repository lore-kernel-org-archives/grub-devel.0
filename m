Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fwoYt-0005ef-Fs
	for mharc-grub-devel@gnu.org; Mon, 03 Sep 2018 09:06:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44244)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fwoYs-0005eY-2c
	for grub-devel@gnu.org; Mon, 03 Sep 2018 09:06:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fwoYm-0004v0-KS
	for grub-devel@gnu.org; Mon, 03 Sep 2018 09:06:34 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:35680)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fwoYm-0004tx-AX
	for grub-devel@gnu.org; Mon, 03 Sep 2018 09:06:28 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w83D4Wug055351; Mon, 3 Sep 2018 13:06:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=PJu+sYZNQGhkqmiywjcgah5hCHHny+Um9ar8Mtdn0Iw=;
	b=RtQp2seZ9RFg8qB9iLstGQehZEU2Na1L/WlKjaT2hf7qIS0xLP3BdEZ6ISCIhrV25Mip
	RvuCjsTINyXZMMSojl/wQiOhlkQ/By1WUcOsrFlgVXwpEkqTmYkx8/JeR+sNOVwDX0gV
	AAd1PF9YllDPwEdSu7wznUPoaoig8ZplXYc8h2Q9Yg5adVu0PVFeif/JkXUUNauNqaYf
	5qh7b6ktq2G4JFU1Ohpqy6P2tg1jxcRMLgSXSJ9LNsoFejyoIYjBmDUmzPIGPCumjXuM
	pEhihwjrpvDPo1UDv8ltAzZIqQ6ZzlW1zXKkNPjR9/ni+QCyR7Jr6ernBDE16rs9aUcV
	7A== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2120.oracle.com with ESMTP id 2m7jqp7vqh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 03 Sep 2018 13:06:26 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w83D6LRc031578
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 3 Sep 2018 13:06:21 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w83D6LRB013179;
	Mon, 3 Sep 2018 13:06:21 GMT
Received: from olila.i.net-space.pl (/10.175.220.79)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 03 Sep 2018 06:06:21 -0700
Date: Mon, 3 Sep 2018 15:06:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Peter Jones <pjones@redhat.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] Fix an 8 year old typo.
Message-ID: <20180903130611.GE4609@olila.i.net-space.pl>
References: <20180801162843.16107-1-pjones@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180801162843.16107-1-pjones@redhat.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9004
	signatures=668708
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=742
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1809030139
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
X-List-Received-Date: Mon, 03 Sep 2018 13:06:34 -0000

On Wed, Aug 01, 2018 at 12:28:43PM -0400, Peter Jones wrote:
> Signed-off-by: Peter Jones <pjones@redhat.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

