Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1knNEJ-0008W2-5F
	for mharc-grub-devel@gnu.org; Thu, 10 Dec 2020 09:47:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:49826)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diegodo@imap.linux.ibm.com>)
 id 1knMFA-00075U-G2
 for grub-devel@gnu.org; Thu, 10 Dec 2020 08:44:28 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5]:15922
 helo=mx0a-001b2d01.pphosted.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diegodo@imap.linux.ibm.com>)
 id 1knMF8-0000x7-RA
 for grub-devel@gnu.org; Thu, 10 Dec 2020 08:44:28 -0500
Received: from pps.filterd (m0098416.ppops.net [127.0.0.1])
 by mx0b-001b2d01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 0BAD2KQv071294
 for <grub-devel@gnu.org>; Thu, 10 Dec 2020 08:23:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=mime-version :
 content-type : content-transfer-encoding : date : from : to : cc : subject
 : reply-to : message-id; s=pp1;
 bh=hYLaKXBHXYmcfllEF/YJwmH9dKzNjCVBZUBvIQ68Bko=;
 b=g8zRRbABrEbS5Is9WgWwDD2J3aVQ9R/ZtsJ/vbjgrYwkdQaEm1yvnqO1aG1wJMy3DQH+
 Ei+BC3lWgg6WIDgi9jsAgFMQvL1/etVUYIVCMwvzTRV+gwtKMvzniakOrJDqPxxSCKc3
 yq/tdaTAdEP8oxYqfJgkl5ZJBs5xidFnq4st1mT4YgVZaPSGlYspG88qHlw9FNLrPc2P
 wE3Ml/4bcIloBuAhP/33tzW6NFdVUABjG3X5L5mxj9//zykhdXOg+vMi6aE+P13DKbyX
 KwEPkbYv52w24JwmTfq/0g3IobCtuQoMJxFZzLnJJjY385+1jdYUh+kCZ1EbiDaQHCtl JQ== 
Received: from ppma01dal.us.ibm.com (83.d6.3fa9.ip4.static.sl-reverse.com
 [169.63.214.131])
 by mx0b-001b2d01.pphosted.com with ESMTP id 35bksbhg7v-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 10 Dec 2020 08:23:56 -0500
Received: from pps.filterd (ppma01dal.us.ibm.com [127.0.0.1])
 by ppma01dal.us.ibm.com (8.16.0.42/8.16.0.42) with SMTP id 0BADI1wB004917
 for <grub-devel@gnu.org>; Thu, 10 Dec 2020 13:23:55 GMT
Received: from b03cxnp07028.gho.boulder.ibm.com
 (b03cxnp07028.gho.boulder.ibm.com [9.17.130.15])
 by ppma01dal.us.ibm.com with ESMTP id 3581u9sku3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 10 Dec 2020 13:23:55 +0000
Received: from b03ledav003.gho.boulder.ibm.com
 (b03ledav003.gho.boulder.ibm.com [9.17.130.234])
 by b03cxnp07028.gho.boulder.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 0BADNsSU19005708
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Thu, 10 Dec 2020 13:23:54 GMT
Received: from b03ledav003.gho.boulder.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 38E5B6A047;
 Thu, 10 Dec 2020 13:23:54 +0000 (GMT)
Received: from b03ledav003.gho.boulder.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EFD136A04D;
 Thu, 10 Dec 2020 13:23:53 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.10.229.42])
 by b03ledav003.gho.boulder.ibm.com (Postfix) with ESMTP;
 Thu, 10 Dec 2020 13:23:53 +0000 (GMT)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
Date: Thu, 10 Dec 2020 10:23:53 -0300
From: diegodo <diegodo@imap.linux.ibm.com>
To: diegodo@imap.linux.ibm.com
Cc: grub-devel@gnu.org
Subject: Re: [PATCH] ieee1275: Avoiding many unecessary open/close
Reply-To: 20201119142431.21097-1-diegodo@linux.vnet.ibm.com
Mail-Reply-To: 20201119142431.21097-1-diegodo@linux.vnet.ibm.com
Message-ID: <7291966690c0d7e7376119e58d4d001e@imap.linux.ibm.com>
X-Sender: diegodo@imap.linux.ibm.com
User-Agent: Roundcube Webmail/1.1.12
X-TM-AS-GCONF: 00
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.343, 18.0.737
 definitions=2020-12-10_05:2020-12-09,
 2020-12-10 signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=1
 mlxlogscore=593 bulkscore=0 priorityscore=1501 spamscore=0 clxscore=1011
 impostorscore=0 mlxscore=0 malwarescore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2012100082
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=diegodo@imap.linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2020 09:47:37 -0500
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
X-List-Received-Date: Thu, 10 Dec 2020 13:44:28 -0000

Hello folks,

any luck to advance with this patch?

I would like to have a feedback in how we can implement this change on 
grub.

Let me know if any work is needed from my side.

Thanks

