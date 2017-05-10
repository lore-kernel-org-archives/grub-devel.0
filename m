Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8UTx-0003BB-TD
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 12:28:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59665)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <brad.mouring@ni.com>) id 1d8UTv-0003Ap-Ly
	for grub-devel@gnu.org; Wed, 10 May 2017 12:28:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <brad.mouring@ni.com>) id 1d8UTs-0006Xy-GY
	for grub-devel@gnu.org; Wed, 10 May 2017 12:28:55 -0400
Received: from mx0a-00010702.pphosted.com ([148.163.156.75]:49912
	helo=mx0b-00010702.pphosted.com)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <brad.mouring@ni.com>) id 1d8UTs-0006Xu-6s
	for grub-devel@gnu.org; Wed, 10 May 2017 12:28:52 -0400
Received: from pps.filterd (m0098780.ppops.net [127.0.0.1])
	by mx0a-00010702.pphosted.com (8.16.0.20/8.16.0.20) with SMTP id
	v4AGQUkx016330
	for <grub-devel@gnu.org>; Wed, 10 May 2017 11:28:49 -0500
Received: from ni.com (skprod2.natinst.com [130.164.80.23])
	by mx0a-00010702.pphosted.com with ESMTP id 2a9c0pyje4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256
	verify=NOT) for <grub-devel@gnu.org>; Wed, 10 May 2017 11:28:49 -0500
Received: from us-aus-exch1.ni.corp.natinst.com
	(us-aus-exch1.ni.corp.natinst.com [130.164.68.11])
	by us-aus-skprod2.natinst.com (8.16.0.17/8.16.0.17) with ESMTPS id
	v4AGSm0r032485
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Wed, 10 May 2017 11:28:48 -0500
Received: from us-aus-exhub2.ni.corp.natinst.com (130.164.68.32) by
	us-aus-exch1.ni.corp.natinst.com (130.164.68.11) with Microsoft SMTP
	Server (TLS) id 15.0.1156.6; Wed, 10 May 2017 11:28:46 -0500
Received: from ni.com (130.164.49.7) by us-aus-exhub2.ni.corp.natinst.com
	(130.164.68.32) with Microsoft SMTP Server id 15.0.1156.6 via Frontend
	Transport; Wed, 10 May 2017 11:28:47 -0500
Received: by ni.com (sSMTP sendmail emulation); Wed, 10 May 2017 11:28:46 -0500
Date: Wed, 10 May 2017 11:28:46 -0500
From: Brad Mouring <brad.mouring@ni.com>
To: <grub-devel@gnu.org>
Subject: Re: [PATCH v6 2/2] Add a module for retrieving SMBIOS information
Message-ID: <20170510162846.GA29960@zardoz.amer.corp.natinst.com>
References: <mailman.35.1494432008.24579.grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <mailman.35.1494432008.24579.grub-devel@gnu.org>
User-Agent: Mutt/1.6.1 (2016-04-27)
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2017-05-10_12:, , signatures=0
X-Proofpoint-Spam-Details: rule=outbound_policy_notspam policy=outbound_policy
	score=30
	priorityscore=1501 malwarescore=0 suspectscore=4 phishscore=0
	bulkscore=0
	spamscore=0 clxscore=1011 lowpriorityscore=0 impostorscore=0
	adultscore=0
	classifier=spam adjust=30 reason=mlx scancount=1
	engine=8.0.1-1703280000 definitions=main-1705100112
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 148.163.156.75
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
X-List-Received-Date: Wed, 10 May 2017 16:28:56 -0000

> Hi,
> 
> Bumping this thread, since it looks like new features are being
> applied again, and the patch still seems to apply cleanly.  Is there
> still interest in this module?  I didn't see any changes requested
> with v6, but let me know if you'd like me to resend it (or the small
> patch 1/2 for defining the UUID).
> 
> Thanks.
> 
> David

We're currently using the patch, so

Tested-by: Brad Mouring <brad.mouring@ni.com>

Thanks David

