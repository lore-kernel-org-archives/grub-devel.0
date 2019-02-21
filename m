Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwwZV-0004hA-TO
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 17:12:01 -0500
Received: from eggs.gnu.org ([209.51.188.92]:44373)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwwZT-0004gj-Uo
	for grub-devel@gnu.org; Thu, 21 Feb 2019 17:12:00 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gwwZT-0004zu-7h
	for grub-devel@gnu.org; Thu, 21 Feb 2019 17:11:59 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:46846)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gwwZS-0004pQ-To
	for grub-devel@gnu.org; Thu, 21 Feb 2019 17:11:59 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x1LM9poK007416; Thu, 21 Feb 2019 22:11:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=KhfrByFgRv+3vVa0CjNuKsf8V+R0SJUaJhcr1dapTfQ=;
	b=l26w3ObSMX9lS1agrlbgzKStL8dWY7Ej+FUX4QdV+NT1sjBLmI6m98TsSIvhIwo07ZwG
	zFInQy0BHHtQtyshTR+3lvPjaOqBS4APUTKZ++T5w1f2qKkrLAoajpvQzykrHPrYCpPC
	tTYJhkkQVYHh6WdRzD8UBOcibDlkmVUXp7U+pq+wYUjTIhZaXu8NgYlESIAOPwDMKwUv
	cUYTJ6XVEEfMy64R8dGAmSTnq9KqIpzGlVJ7tChvj8TgkELGqzFxizOJxsqjrLbVAC7q
	hPcROQW87htcC6exJpaGMJPqXreyx7ETkG/ivLagROEf91H79Ujz9sZhgfN+7h8hjUIk
	cg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp2130.oracle.com with ESMTP id 2qp9xub6dp-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 21 Feb 2019 22:11:29 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x1LMBS1F026227
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 21 Feb 2019 22:11:28 GMT
Received: from abhmp0007.oracle.com (abhmp0007.oracle.com [141.146.116.13])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x1LMBS5D004262;
	Thu, 21 Feb 2019 22:11:28 GMT
Received: from tomti.i.net-space.pl (/10.175.187.233)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 21 Feb 2019 14:11:27 -0800
Date: Thu, 21 Feb 2019 23:11:23 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v2 7/9] net: dhcp: allow receiving DHCP OFFER and ACK
	packets
Message-ID: <20190221221123.cotmllqus5riiybc@tomti.i.net-space.pl>
References: <20190212174700.184741-1-andre.przywara@arm.com>
	<20190212174700.184741-8-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190212174700.184741-8-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9174
	signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=857
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1902210151
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Thu, 21 Feb 2019 22:12:00 -0000

On Tue, Feb 12, 2019 at 05:46:58PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> In respone to a BOOTREQUEST packet a BOOTP server would answer with a
> BOOTREPLY packet, which ends the conversation for good.
> DHCP uses a 4-way handshake, where the initial server respone is an OFFER,
> which has to be answered with REQUEST by the client again, only to be
> completed by an ACKNOWLEDGE packet from the server.
>
> Teach the grub_net_process_dhcp() function to deal with OFFER packets,
> and treat ACK packets the same es BOOTREPLY packets.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

