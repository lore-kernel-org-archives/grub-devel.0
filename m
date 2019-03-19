Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6E1v-0007pK-RE
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2019 08:39:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41209)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6E1t-0007nw-L7
	for grub-devel@gnu.org; Tue, 19 Mar 2019 08:39:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h6E1t-0007Bu-15
	for grub-devel@gnu.org; Tue, 19 Mar 2019 08:39:41 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:50614)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h6E1s-00079F-JR
	for grub-devel@gnu.org; Tue, 19 Mar 2019 08:39:40 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x2JCYMXB127004; Tue, 19 Mar 2019 12:39:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=from : to : cc :
	subject : date : message-id; s=corp-2018-07-02;
	bh=ichUGlB493i+EM5vp18F2iuQ2WOjaqBo9JYK0sCRsr8=;
	b=Wqysm71UnlyhuSh1WtnShQ6inqPrnhpx9XR7YPfxvlEaCzFuQ2Zm/OFI2qjqkdVYtyfR
	65Vh3fS+qyYSrXDQmRv1IPeidEulIIGiF8hJQT09HoAqOF/jXLltjUKRF2rx49jF7VQb
	bQ4FLa2MfAmevIVLvEuahlSpDW44h+P4hRJXf0RoA/TRCl5nDXruUA7d9dSQxakEJt0m
	OA68d8mcpbY53O2gYPc/4HtHYLOzEEw+DmelAnnQKn1wRHfxzp0M4Hhdsfl6dfgdzlXa
	bHTia1oBP5894V3k5TnCikHHmm3fNUqboIk6mYKxYeHTFrlVLF9PAGFvfc7hqP6FVyEO
	eQ== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2r8ssrc7xx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 19 Mar 2019 12:39:37 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id x2JCdaSu007100
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Tue, 19 Mar 2019 12:39:36 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x2JCdaS3032590;
	Tue, 19 Mar 2019 12:39:36 GMT
Received: from tomti.i.net-space.pl (/10.175.211.126)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 19 Mar 2019 05:39:35 -0700
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: alexander.burmashev@oracle.com, eric.snowberg@oracle.com,
	leif.lindholm@linaro.org, phcoder@gmail.com, ross.philipson@oracle.com
Subject: [PATCH 0/5] Various GRUB build fixes
Date: Tue, 19 Mar 2019 13:39:13 +0100
Message-Id: <20190319123918.19267-1-daniel.kiper@oracle.com>
X-Mailer: git-send-email 2.11.0
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9199
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=1 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=920
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903190093
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Tue, 19 Mar 2019 12:39:42 -0000

Hey,

As in subject... I am CC-ing folks who were somehow involved in
doing/reviewing patches touching broken files. If I missed somebody
then sorry about that. Anyway, please take a look.

There are still broken builds which I am going to fix soon. However,
fortunately most of our targets build without any issue right now.

Daniel

 grub-core/kern/compiler-rt.c              | 5 +++--
 grub-core/loader/ia64/efi/linux.c         | 3 +--
 grub-core/loader/mips/linux.c             | 2 +-
 grub-core/loader/powerpc/ieee1275/linux.c | 4 ++--
 include/grub/compiler-rt.h                | 4 +++-
 5 files changed, 10 insertions(+), 8 deletions(-)

Daniel Kiper (5):
      verifiers: IA-64 fallout cleanup
      verifiers: PowerPC fallout cleanup
      verifiers: MIPS fallout cleanup
      mips: Enable __clzsi2()
      sparc: Enable __clzsi2() and __clzdi2()


