Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iMv7P-0002h9-Oy
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2019 10:26:41 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46754)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iMv7H-0002cm-VB
 for grub-devel@gnu.org; Tue, 22 Oct 2019 10:26:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iMv7G-0003Pb-Dw
 for grub-devel@gnu.org; Tue, 22 Oct 2019 10:26:31 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:57490)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iMv7G-0003Ox-4X
 for grub-devel@gnu.org; Tue, 22 Oct 2019 10:26:30 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9MEJno9041730;
 Tue, 22 Oct 2019 14:26:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=DXWQKsHBc+JtNQeFv7E/BOSbuedh8yputTc+F2uz4xY=;
 b=G44nAnOA5qJVSflsm0/gnNIkrpnUvFvj2lILvJxZRZvvC6wD0HTlH+FwX+y6QLiE2zfx
 UYA08ckDUWecuhxWQ+HxTgsAAwa5H8HbMsn5aQLu6JRQGkSr+xIG5agn+gRCBV68aLJb
 vY6zjxDIoJFP/CjXIDjadP2syGOfRu3fpA+8uzBUGT2H75iMlGcTURrx4XCgfK67LbXC
 Gu5oSLTfpqd76QpFUMiOSXObAwI4uEQegA2X9a3LQGbuP4WqQozf7snyZyVlRWf1bPz8
 PKqnSwIJUAnt09GuCE27x4H9NsPfXE5wO+dEmGqdkY8oOoSIxcPo9P8/BFQxPO+0qQ0t cA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 2vqtepq2gk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2019 14:26:26 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x9MEIgjs070119;
 Tue, 22 Oct 2019 14:26:26 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3020.oracle.com with ESMTP id 2vt2hd3rgk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 22 Oct 2019 14:26:26 +0000
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x9MEQOFS008066;
 Tue, 22 Oct 2019 14:26:25 GMT
Received: from tomti.i.net-space.pl (/10.175.193.241)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Tue, 22 Oct 2019 07:26:23 -0700
Date: Tue, 22 Oct 2019 16:26:19 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>,
 Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Robert Marshall <rmarshall@redhat.com>
Subject: Re: [PATCH v3 5/5] docs: Update info with grub.cfg netboot selection
 order
Message-ID: <20191022142619.fssmpp6aczdik2hh@tomti.i.net-space.pl>
References: <20191022084814.8071-1-javierm@redhat.com>
 <20191022084814.8071-6-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20191022084814.8071-6-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9417
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1910220132
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9417
 signatures=668684
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1910220132
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 22 Oct 2019 14:26:36 -0000

On Tue, Oct 22, 2019 at 10:48:14AM +0200, Javier Martinez Canillas wrote:
> From: Robert Marshall <rmarshall@redhat.com>
>
> Add documentation to the grub info page that specifies the order
> netboot clients use to select a grub configuration file.
>
> Signed-off-by: Robert Marshall <rmarshall@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

Wow! We have a doc! Nice!

>
> ---
>
> Changes in v3:
> - Add a patch documenting the grub.cfg netboot selection order.
>
> Changes in v2: None
>
>  docs/grub.texi | 42 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 42 insertions(+)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 5ac61c09d1b..e7c5b1968b3 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -2486,6 +2486,48 @@ grub-mknetdir --net-directory=/srv/tftp --subdir=/boot/grub -d /usr/lib/grub/i38
>  Then follow instructions printed out by grub-mknetdir on configuring your DHCP
>  server.
>
> +The grub.cfg file is placed in the same directory as the path output by
> +grub-mknetdir hereafter referred to as FWPATH. GRUB will search for its
> +configuration files in order using the following rules where the appended
> +value corresponds to a value on the client machine.
> +
> +@example
> +@group
> +@samp{(FWPATH)}/grub.cfg-@samp{(UUID OF NIC)}

Hmmm... May each NIC have different UUID? I thought that UUID
is assigned to the machine not to the NIC. However, there is
a chance that I am missing something...

> +@samp{(FWPATH)}/grub.cfg-@samp{(MAC ADDRESS OF NIC)}
> +@samp{(FWPATH)}/grub.cfg-@samp{(IPv4 OR IPv6 ADDRESS)}
> +@samp{(FWPATH)}/grub.cfg
> +@end group
> +@end example
> +
> +The client will only attempt to look up an IPv6 address config once, however,
> +it will try the IPv4 multiple times. The concrete example below shows what
> +would happen under the IPv4 case.
> +
> +@example
> +@group
> +UUID: 7726a678-7fc0-4853-a4f6-c85ac36a120a
> +MAC:  52:54:00:ec:33:81
> +IPV4: 10.0.0.130 (0A000082)
> +@end group
> +@end example
> +
> +@example
> +@group
> +@samp{(FWPATH)}/grub.cfg-7726a678-7fc0-4853-a4f6-c85ac36a120a
> +@samp{(FWPATH)}/grub.cfg-52-54-00-ec-33-81
> +@samp{(FWPATH)}/grub.cfg-0A000082
> +@samp{(FWPATH)}/grub.cfg-0A00008
> +@samp{(FWPATH)}/grub.cfg-0A0000
> +@samp{(FWPATH)}/grub.cfg-0A000
> +@samp{(FWPATH)}/grub.cfg-0A00
> +@samp{(FWPATH)}/grub.cfg-0A0
> +@samp{(FWPATH)}/grub.cfg-0A
> +@samp{(FWPATH)}/grub.cfg-0
> +@samp{(FWPATH)}/grub.cfg
> +@end group
> +@end example
> +

Is it possible to assign both IPv6 and IPv4 addresses at once to the NIC?
What will happen if both are assigned? And first of all: does GRUB at
this point support IPv6?

Daniel

