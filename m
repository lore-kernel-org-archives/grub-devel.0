Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pjvrY-0006I5-QU
	for mharc-grub-devel@gnu.org; Wed, 05 Apr 2023 01:39:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.vnet.ibm.com>)
 id 1pjvrW-0006Hv-PS
 for grub-devel@gnu.org; Wed, 05 Apr 2023 01:39:14 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5]
 helo=mx0a-001b2d01.pphosted.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchauras@linux.vnet.ibm.com>)
 id 1pjvrR-0006WY-KM
 for grub-devel@gnu.org; Wed, 05 Apr 2023 01:39:14 -0400
Received: from pps.filterd (m0098420.ppops.net [127.0.0.1])
 by mx0b-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3354eNsf016041 for <grub-devel@gnu.org>; Wed, 5 Apr 2023 05:39:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=date : from : to :
 subject : message-id : references : content-type : in-reply-to :
 mime-version; s=pp1; bh=xGNV39L6sdUxjQlBHeIMj6SkgeTJQ7a6c7CMnshEnWs=;
 b=Hfetjt3b7Iyx9ewQQYZeCYyKlwhp/hDLIiERP6HQLzQ9CYFdC5JL/5VW0wtNoMFFoGuL
 zK6EoazOTW5O35/OxrVUGhvmKSJrzbYjrRw/Qmk7Yfo9OP6ff+kmduKWq3ixHOXoo04X
 U06qCGDGJu3PaaJplyXfZyXRHwd5ZoHH8CFBcqse2UHhy2GPx9RVRjwgvqEzQG9QZXMC
 RlD9XN/GpqwdB2J0nlhujoQAuU55Cw239UCukKwWyNGtH2MnnLK6T1h0kr/9+K6W3sMA
 Mm8cVL6Am5zkPM14ilQxlNEIgylxcy1SNY+6k9vmErLqmRpB/rMX7ORbKsqK/y3+Bri3 ig== 
Received: from ppma06ams.nl.ibm.com (66.31.33a9.ip4.static.sl-reverse.com
 [169.51.49.102])
 by mx0b-001b2d01.pphosted.com (PPS) with ESMTPS id 3pryu74epc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 05 Apr 2023 05:39:04 +0000
Received: from pps.filterd (ppma06ams.nl.ibm.com [127.0.0.1])
 by ppma06ams.nl.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id 3341VtMj011741
 for <grub-devel@gnu.org>; Wed, 5 Apr 2023 05:39:03 GMT
Received: from smtprelay03.fra02v.mail.ibm.com ([9.218.2.224])
 by ppma06ams.nl.ibm.com (PPS) with ESMTPS id 3ppbvg31y9-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Wed, 05 Apr 2023 05:39:03 +0000
Received: from smtpav06.fra02v.mail.ibm.com (smtpav06.fra02v.mail.ibm.com
 [10.20.54.105])
 by smtprelay03.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3355d0Aa57409906
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Wed, 5 Apr 2023 05:39:00 GMT
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C985320049
 for <grub-devel@gnu.org>; Wed,  5 Apr 2023 05:39:00 +0000 (GMT)
Received: from smtpav06.fra02v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DBEA520043
 for <grub-devel@gnu.org>; Wed,  5 Apr 2023 05:38:59 +0000 (GMT)
Received: from li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com (unknown
 [9.43.74.72]) by smtpav06.fra02v.mail.ibm.com (Postfix) with ESMTPS
 for <grub-devel@gnu.org>; Wed,  5 Apr 2023 05:38:59 +0000 (GMT)
Date: Wed, 5 Apr 2023 11:08:45 +0530
From: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
To: grub-devel@gnu.org
Subject: UEFI IPV4 PXE Boot Issue.
Message-ID: <ZC0JZWUpUmIfmSvB@li-e1dea04c-3555-11b2-a85c-f57333552245.ibm.com>
References: <mailman.65.1680624045.21825.grub-devel@gnu.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <mailman.65.1680624045.21825.grub-devel@gnu.org>
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 6-_o0lJPsVGmEopb1hG5MAVjyZc1YM8O
X-Proofpoint-GUID: 6-_o0lJPsVGmEopb1hG5MAVjyZc1YM8O
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.942,Hydra:6.0.573,FMLib:17.11.170.22
 definitions=2023-04-05_02,2023-04-04_05,2023-02-09_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0
 mlxlogscore=999 spamscore=0 priorityscore=1501 phishscore=0 adultscore=0
 clxscore=1015 bulkscore=0 impostorscore=0 mlxscore=0 lowpriorityscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2303200000
 definitions=main-2304050051
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=mchauras@linux.vnet.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 Apr 2023 05:39:15 -0000

On Tue, Apr 04, 2023 at 12:00:45PM -0400, grub-devel-request@gnu.org wrote:
> Send Grub-devel mailing list submissions to
> 	grub-devel@gnu.org
> 
> To subscribe or unsubscribe via the World Wide Web, visit
> 	https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
> 	grub-devel-request@gnu.org
> 
> You can reach the person managing the list at
> 	grub-devel-owner@gnu.org
> 
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
> 
> 
> Today's Topics:
> 
>    1. IPV4 UEFI grub2 PXE boot, network unavailable immediately
>       after grub starts (alexander.burmashev@oracle.com)
> 
> 
> ----------------------------------------------------------------------
> 
> Message: 1
> Date: Tue, 4 Apr 2023 17:56:09 +0200
> From: alexander.burmashev@oracle.com
> To: grub-devel@gnu.org, daniel.kiper@oracle.com
> Subject: IPV4 UEFI grub2 PXE boot, network unavailable immediately
> 	after grub starts
> Message-ID: <ce9eeca8-98c2-e7f4-d4c6-3240ab0530fe@oracle.com>
> Content-Type: text/plain; charset=UTF-8; format=flowed
> 
> Hello!
> Per Daniel's suggestion reaching grub-devel, since people might be 
> already working on this.
> For reference: https://savannah.gnu.org/bugs/?63245
> 
> 
> TLDR: during UEFI PXE boot + IPv4 grub drops to cmdline, unable to get 
> grub config, network is not available. We have a huge fleet of machines, 
> and with latest 2.06 we are regularly hitting this bug during PXE boot. 
> https://savannah.gnu.org/bugs/?63245
> I am wondering if someone else is hitting this issue as well and have 
> some ideas/WIP to share.
> 
> It is indeed random, it could be 1 boot out of 1000, or 5 boots in a 
> row. Nature of the bug makes it hard to debug.
> 
> There are multiple machines with identical hardware provisioned at the 
> same time, and it is absolutely random which will be hit by this bug. If 
> you reboot the affected box, most likely it will come back just fine and 
> with no issue.
> 
> i was not able to catch any abnormal traffic before it happens via 
> tcpdump, nothing suspicious in tftp log, though i might have not been 
> trying/checking hard enough. According to grub variables everything is 
> setup correctly, so there is no issue with dhcp traffic ?
> 
> The exact loop grub2 is entering is permacycling over 
> https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/net/drivers/efi/efinet.c#n68
> 
> i was able to reproduce the issue both with RHEL 8 ( rhel-8.7.0 ) grub2 
> patchset and with latest upstream grub2.
> 
> bug filer for https://savannah.gnu.org/bugs/?63245 mentioned in his 
> thread with intel that he was hitting that with one the latest canonical 
> grubs.
> 
Power Arch is facing something similar, not exactly sure if this is same.
A patchset is there to fix this on power arch. you can try something similar
for x86
https://lists.gnu.org/archive/html/grub-devel/2023-03/msg00119.html

Regards,
Mukesh
> 
> 
> ------------------------------
> 
> Subject: Digest Footer
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
> 
> 
> ------------------------------
> 
> End of Grub-devel Digest, Vol 230, Issue 4
> ******************************************

