Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hBJz0-000546-WB
	for mharc-grub-devel@gnu.org; Tue, 02 Apr 2019 10:01:47 -0400
Received: from eggs.gnu.org ([209.51.188.92]:54413)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hBJyz-00053C-7U
	for grub-devel@gnu.org; Tue, 02 Apr 2019 10:01:46 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hBJyy-0004ha-6E
	for grub-devel@gnu.org; Tue, 02 Apr 2019 10:01:45 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:39528)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hBJyx-0004f3-QR
	for grub-devel@gnu.org; Tue, 02 Apr 2019 10:01:44 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x32Dtk9F082656; Tue, 2 Apr 2019 14:01:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=6X+z4hLoH6fkvUBl0Tn2JwvoWoonD7Y7WTGGTXGbk7w=;
	b=NyrVUad7hZl+zrPGLOKB1PVavO/sp3Eze5rnM5EwMjxfses6J/ASFGJoUw4F7otvSSQw
	ov5ZNhm472cLyvU8mIyCsfbaWcYU0IxOy4o+9o4UF+0eAGGYZcrfYOYJwmqMzaFIWDAQ
	fOMlT0ZxQgQWMfzESArkKFvf0slu8p9+p/e1biGdXgilC7WTQr4DpU5jTmPURhwakNn0
	yRpKWygTJpNyxgbjDm8XX+YQqWj0U3ZVXSGSSoaVFuvfvVw/TnFeGHu2m3evWkXemK2x
	1XfqQoQA2wbHXEC+Vvzzzz9dtcaomS60sjLhLEx8+NIOo9TyitrRwlKa5BEDDBjRvZ6Z
	ew== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
	by aserp2120.oracle.com with ESMTP id 2rj0dng5r7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 02 Apr 2019 14:01:17 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
	by userp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x32DxRKW076726; Tue, 2 Apr 2019 14:01:16 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3030.oracle.com with ESMTP id 2rm8f4gp96-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 02 Apr 2019 14:01:16 +0000
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x32E1FXt015669;
	Tue, 2 Apr 2019 14:01:15 GMT
Received: from tomti.i.net-space.pl (/10.175.170.50)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 02 Apr 2019 07:01:15 -0700
Date: Tue, 2 Apr 2019 16:01:11 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ross Philipson <ross.philipson@oracle.com>
Cc: grub-devel@gnu.org, andrew.jeddeloh@coreos.com, eric.snowberg@oracle.com, 
	konrad.wilk@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] loader/i386/linux: Calculate the setup_header length
Message-ID: <20190402140111.4ohtr7glqzklx3by@tomti.i.net-space.pl>
References: <20190329150954.8099-1-daniel.kiper@oracle.com>
	<b3f92b8c-4356-ede4-0de0-b5a985a9eecb@oracle.com>
	<20190401111008.f7nz6ob6mrfnamwb@tomti.i.net-space.pl>
	<778db73e-41ef-fbe5-975c-329a396452cf@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <778db73e-41ef-fbe5-975c-329a396452cf@oracle.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9214
	signatures=668685
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9214
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 lowpriorityscore=0
	mlxlogscore=918 adultscore=0 classifier=spam adjust=0 reason=mlx
	scancount=1 engine=8.0.1-1810050000 definitions=main-1904020094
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
X-List-Received-Date: Tue, 02 Apr 2019 14:01:46 -0000

On Mon, Apr 01, 2019 at 10:17:46AM -0400, Ross Philipson wrote:
> On 04/01/2019 07:10 AM, Daniel Kiper wrote:
> > On Fri, Mar 29, 2019 at 11:55:12AM -0400, Ross Philipson wrote:
> >> On 03/29/2019 11:09 AM, Daniel Kiper wrote:
> >>> From: Andrew Jeddeloh <andrew.jeddeloh@coreos.com>
> >>>
> >>> Previously the setup_header length was just assumed to be the size of the
> >>> linux_kernel_params struct. The linux x86 32-bit boot protocol says that
> >>> the size of the linux_i386_kernel_header is 0x202 + the byte value at 0x201
> >>> in the linux_i386_kernel_header. Calculate the size of the header, rather
> >>> than assume it is the size of the linux_kernel_params struct.
> >>>
> >>> Additionally, add some required members to the linux_kernel_params
> >>> struct and align the content of linux_i386_kernel_header struct with
> >>> it. New members naming was taken directly from Linux kernel source.
> >>>
> >>> linux_kernel_params and linux_i386_kernel_header structs require more
> >>> cleanup. However, this is not urgent, so, let's do this after release.
> >>> Just in case...
> >>>
> >>> Signed-off-by: Andrew Jeddeloh <andrew.jeddeloh@coreos.com>
> >>> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>

[...]

> So I think you should change the above from size to end an with that:
>
> Reviewed-by: Ross Philipson <ross.philipson@oracle.com>

Updated and pushed. Thank you for review.

Daniel

