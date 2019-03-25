Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8WZ3-0003Fv-C7
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 16:51:25 -0400
Received: from eggs.gnu.org ([209.51.188.92]:35105)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8WZ0-0003BM-Nd
	for grub-devel@gnu.org; Mon, 25 Mar 2019 16:51:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <eric.snowberg@oracle.com>) id 1h8WPN-0007v3-EQ
	for grub-devel@gnu.org; Mon, 25 Mar 2019 16:41:26 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:59754)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <eric.snowberg@oracle.com>)
	id 1h8WPN-0007sN-11
	for grub-devel@gnu.org; Mon, 25 Mar 2019 16:41:25 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2PKYFDc195721; Mon, 25 Mar 2019 20:41:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=content-type :
	mime-version : subject : from : in-reply-to : date : cc :
	content-transfer-encoding : message-id : references : to;
	s=corp-2018-07-02; bh=RM6kNlKT+67vEJ1tZgLCp7tbzdf37mbYXHD5P94efpY=;
	b=C3YmjaZXl0UK+0vOqDzxwDKzA1bcCH48bGvRIiZwQvS7b856XY8/bYQU1YM1HgDMywrL
	jorQTHWE9SghD50rS9/kJebN62/GHZiS+FIljEGbNINbh57aS6Xlrl8z4Y0K4WRjNPVk
	leIwejFDmkzWF0o0hUdnjZ9KtKC7mv8nde7VotL1umNhkeo7IAEvJOHpvA0mAQTeAvCb
	ckRDsmC4n4zEbiG+qtkl0pscnlZwfGco0kGbMlAHl8MtaLd5tN3YBAqL0emBrT/iecei
	J6AmEYt4vnZ53Y8yHmPkDTMChqkEc0MaSyipvbANEnSFPrqPSqBK4H2Y2hR9nTQKDLkZ
	hA== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2130.oracle.com with ESMTP id 2re6g0xg2f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 25 Mar 2019 20:41:23 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2PKfMlh014070
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Mon, 25 Mar 2019 20:41:22 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2PKfLxJ014125;
	Mon, 25 Mar 2019 20:41:22 GMT
Received: from dhcp-10-65-147-241.vpn.oracle.com (/10.65.147.241)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 25 Mar 2019 13:41:21 -0700
Content-Type: text/plain; charset=utf-8
Mime-Version: 1.0 (Mac OS X Mail 10.3 \(3273\))
Subject: Re: [PATCH] ieee1275: Include a.out header in assembly of sparc64
	boot loader
From: Eric Snowberg <eric.snowberg@oracle.com>
In-Reply-To: <f673a552-f9ce-e144-38a4-9bd5f368fc9d@physik.fu-berlin.de>
Date: Mon, 25 Mar 2019 14:41:22 -0600
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Daniel Kiper <daniel.kiper@oracle.com>
Content-Transfer-Encoding: quoted-printable
Message-Id: <30CF0162-AC22-4FFE-9908-B8E835A43203@oracle.com>
References: <20190322063553.10295-1-glaubitz@physik.fu-berlin.de>
	<20190325114519.eh2rlizprw5hfbos@tomti.i.net-space.pl>
	<D8718D52-AB8F-4B00-BE73-0ECB582AE3BD@oracle.com>
	<f673a552-f9ce-e144-38a4-9bd5f368fc9d@physik.fu-berlin.de>
To: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
X-Mailer: Apple Mail (2.3273)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9206
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=3 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903250147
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
X-List-Received-Date: Mon, 25 Mar 2019 20:51:24 -0000


> On Mar 25, 2019, at 1:21 PM, John Paul Adrian Glaubitz =
<glaubitz@physik.fu-berlin.de> wrote:
>=20
> On 3/25/19 5:20 PM, Eric Snowberg wrote:
>> I tried it out, but on my system it doesn=E2=80=99t fit in the 512 =
byte block?  Am I missing something?
>>=20
>> Before the patch:
>>=20
>> $ grub-install --force --skip-fs-probe /dev/sdb1
>> Installing for sparc64-ieee1275 platform.
>> grub-install: warning: Attempting to install GRUB to a partitionless =
disk or to a partition.  This is a BAD idea..
>> grub-install: warning: Embedding is not possible.  GRUB can only be =
installed in this setup by using blocklists.  However, blocklists are =
UNRELIABLE and their use is discouraged..
>> Installation finished. No error reported.
>>=20
>> $ ls -al /boot/grub/sparc64-ieee1275/boot.img
>> -rw-r--r--. 1 root root 512 Mar 25 12:13 =
/boot/grub/sparc64-ieee1275/boot.img
>>=20
>> After:
>>=20
>> $ grub-install --force --skip-fs-probe /dev/sdb1
>> Installing for sparc64-ieee1275 platform.
>> grub-install: error: the size of =
`/boot/grub/sparc64-ieee1275/boot.img' is not 512.
>>=20
>> $ ls -al /boot/grub/sparc64-ieee1275/boot.img
>> -rw-r--r--. 1 root root 544 Mar 25 12:10 =
/boot/grub/sparc64-ieee1275/boot.img
> Could you tell me what build environment this is?
>=20
> Is this on Solaris? I want to try reproducing it, so I can figure what =
happened.
>=20

I=E2=80=99m using Oracle Linux for SPARC (6.9).


