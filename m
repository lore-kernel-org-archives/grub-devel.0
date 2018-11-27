Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gRjZT-0006si-Ej
	for mharc-grub-devel@gnu.org; Tue, 27 Nov 2018 15:02:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRjZR-0006rU-My
	for grub-devel@gnu.org; Tue, 27 Nov 2018 15:02:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gRjZN-0000fi-LM
	for grub-devel@gnu.org; Tue, 27 Nov 2018 15:02:57 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:39488)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gRjZN-0000fN-Bx
	for grub-devel@gnu.org; Tue, 27 Nov 2018 15:02:53 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wARK2WSo096161; Tue, 27 Nov 2018 20:02:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=9jOQj2c44XGEzg8z1pnF7nHGJFMvYWpaToTB5TxXBeU=;
	b=bR0LJbG7sfCQGcYkaJUuxGqNGHbwSAI3c1vjPi9AuF8Je72+qqmpJ3+/YOM+jSJ2ncYb
	vNl9HRmobRzZ8CgGcjdDeIgPFVhOZKANKwEePBaylFJ3q4KbWt+XHPn3J+lV1tb+DIZl
	f12+7X6b2iPEfauk+lGx6k7O6ota2pkHR98Ej5T6VfRC0HbCdvvYRl7yx5CteHj7u8U2
	mr3PU+qFIQYP0nI9Nmq5Wwd3HpHKGyI0Stz1cAH1+TgYPJMDHpsse/9RFug8J8GeE75s
	043f0ZsktzjiNcCITtAm65NjEBE21hcNjbL13cLoAptzI32VpMzVjpao+wJUZyjh0x5h
	0g== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2130.oracle.com with ESMTP id 2nxx2u6agf-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 27 Nov 2018 20:02:50 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wARK2nb9028582
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 27 Nov 2018 20:02:49 GMT
Received: from abhmp0017.oracle.com (abhmp0017.oracle.com [141.146.116.23])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id wARK2mRd012095;
	Tue, 27 Nov 2018 20:02:48 GMT
Received: from tomti.i.net-space.pl (/10.175.171.161)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 27 Nov 2018 12:02:47 -0800
Date: Tue, 27 Nov 2018 21:02:44 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	roger.pau@citrix.com, hans@knorrie.org
Subject: Re: [PATCH v5 07/20] xen: modify grub_xen_ptr2mfn() for xen-pvh
Message-ID: <20181127200244.sog5tlmc73vkuxty@tomti.i.net-space.pl>
References: <20181121142855.13537-1-jgross@suse.com>
	<20181121142855.13537-8-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20181121142855.13537-8-jgross@suse.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9090
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=583
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811270170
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
X-List-Received-Date: Tue, 27 Nov 2018 20:02:58 -0000

On Wed, Nov 21, 2018 at 03:28:42PM +0100, Juergen Gross wrote:
> grub_xen_ptr2mfn() returns the machine frame number for a given pointer
> value. For Xen-PVH guests this is just the PFN. Add the PVH specific
> variant.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

