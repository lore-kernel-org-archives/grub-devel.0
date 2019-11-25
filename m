Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iZBTt-0000n4-PQ
	for mharc-grub-devel@gnu.org; Mon, 25 Nov 2019 05:20:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:39170)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iZBTr-0000mk-Fo
 for grub-devel@gnu.org; Mon, 25 Nov 2019 05:20:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iZBTp-000584-Vv
 for grub-devel@gnu.org; Mon, 25 Nov 2019 05:20:31 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:50128)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iZBTp-00056T-N3
 for grub-devel@gnu.org; Mon, 25 Nov 2019 05:20:29 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xAPAEYCE011213;
 Mon, 25 Nov 2019 10:20:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : mime-version : content-type :
 content-transfer-encoding; s=corp-2019-08-05;
 bh=N3dGhMjnrRCyBicW+1+gZYD+QErLgNQFsLl8kg6MgPA=;
 b=NxlENdSm6lOJKDcunB0kU6RACIg7PK3SzFqxYWlfMstkwWlHBVWT2UT71U3bZvuuJRGe
 PH+qzNKK+L2lUCoA33rDRTWaC3ZQXLbwxJy5WCkth6ePfDaoo5qEMGw3fC+ZeAL4iPBo
 F+XD+STaNKSN2mPhH9Gy6QsNXXwCqc/YT/XAm2mTgKi+zc6+ZZ5HjUAKOLaujintJiBI
 eSpz/ALqHNc4IbSz0wgJMGoia65u8hZyF2XNIn/3lmq9NpLzJlLnnhEBLzcLV97KCDCT
 UBiXMAtYi9yS/53RkBAqj8w0XdmgDCyw1CZgjEQsZPOUSiztJ0HPHyrQ6pUFextjz4kb yQ== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by userp2130.oracle.com with ESMTP id 2wev6txnup-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2019 10:20:10 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id xAPAIA56159144;
 Mon, 25 Nov 2019 10:20:09 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 2wfex63yvt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 25 Nov 2019 10:20:09 +0000
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id xAPAK1sX031894;
 Mon, 25 Nov 2019 10:20:01 GMT
Received: from tomti.i.net-space.pl (/10.175.205.92)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Mon, 25 Nov 2019 02:20:00 -0800
Date: Mon, 25 Nov 2019 11:19:52 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: piotr.krol@3mdeb.com
Subject: [ANNOUNCEMENT] FOSDEM 2020 Open Source Firmware, BMC and Bootloader
 Devroom Call for Participation
Message-ID: <20191125101952.biqlknjrbkfmk2dx@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9451
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=769
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1911140001 definitions=main-1911250095
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9451
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=850 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1911140001
 definitions=main-1911250095
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by userp2130.oracle.com id
 xAPAEYCE011213
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Mon, 25 Nov 2019 10:20:32 -0000

Hi,

Some of you may already know but we think that it is worth posting this t=
hing
here too. Piotr Kr=F3l from 3mdeb and I are looking for papers for FOSDEM=
 2020
Open Source Firmware, BMC and Bootloader Devroom. If you want to help us
to make this room interesting please send us your proposal until Saturday=
,
1st December 2019 23:59:59 UTC. You can find full CfP here:
  https://lists.fosdem.org/pipermail/fosdem/2019q4/002933.html

We will be more than happy if you forward this email to interesting
parties too.

If you have any questions please do not hesitate to ask us here or
in private.

Daniel & Piotr

