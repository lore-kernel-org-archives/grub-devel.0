Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kgBNy-0007CM-Gz
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2020 13:43:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38774)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diegodo@linux.vnet.ibm.com>)
 id 1kgBNx-0007B3-9e
 for grub-devel@gnu.org; Fri, 20 Nov 2020 13:43:53 -0500
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5]:33852)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <diegodo@linux.vnet.ibm.com>)
 id 1kgBNv-0003t2-Fv
 for grub-devel@gnu.org; Fri, 20 Nov 2020 13:43:53 -0500
Received: from pps.filterd (m0127361.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 0AKIXdEF089445
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 13:43:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=from : to : subject :
 date : message-id : mime-version : content-transfer-encoding; s=pp1;
 bh=KgQY+ofEJAUF1sct+WAFahlPHysfvPoZnCvzMwjM/SA=;
 b=RLsEEn7sArGvb9kByeHzloFRZmt3tTfR7lwhK3aZlnbpGTEhi/OPT+3PskxCr9Mn1O6L
 Noxc5I+EqU1DZJaJklzaQbcZg3kGDgJ/5iG3GVSG3CUOq9DUQB5c/PIdXNHtZVpKgCZL
 Zb01jaDIx5iipwMfDKHj7NoOoy/Y/Fx+4IVhkVUnERYlCUgFFrIffyw10bT6OCFV9XHV
 G0imLCKJgaIanrAc4O98QDDhgwtE22jjEfi3G3b1slDpz49VHW6kbNR0MWFFgbt3Mt/w
 vaBPo8hMl1FSB9SncgCg+Lo93PhBThlaq2+vLJC+sQkQSLKXKhQV/yBKDr69kp5eU6YT DQ== 
Received: from ppma01dal.us.ibm.com (83.d6.3fa9.ip4.static.sl-reverse.com
 [169.63.214.131])
 by mx0a-001b2d01.pphosted.com with ESMTP id 34xdt030us-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 13:43:48 -0500
Received: from pps.filterd (ppma01dal.us.ibm.com [127.0.0.1])
 by ppma01dal.us.ibm.com (8.16.0.42/8.16.0.42) with SMTP id 0AKIR6Ks030885
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 18:43:47 GMT
Received: from b01cxnp22036.gho.pok.ibm.com (b01cxnp22036.gho.pok.ibm.com
 [9.57.198.26]) by ppma01dal.us.ibm.com with ESMTP id 34utts9gnn-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 18:43:47 +0000
Received: from b01ledav004.gho.pok.ibm.com (b01ledav004.gho.pok.ibm.com
 [9.57.199.109])
 by b01cxnp22036.gho.pok.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 0AKIhkGP9962178
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 18:43:46 GMT
Received: from b01ledav004.gho.pok.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 80B97112065
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 18:43:46 +0000 (GMT)
Received: from b01ledav004.gho.pok.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id C6587112061
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 18:43:45 +0000 (GMT)
Received: from unknown.ibmuc.com (unknown [9.160.51.162])
 by b01ledav004.gho.pok.ibm.com (Postfix) with ESMTP
 for <grub-devel@gnu.org>; Fri, 20 Nov 2020 18:43:45 +0000 (GMT)
From: Diego Domingos <diegodo@linux.vnet.ibm.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/2] ieee1275/powerpc: implement ofpath to enable hint feature
 for FC and dm devices
Date: Fri, 20 Nov 2020 15:43:42 -0300
Message-Id: <20201120184344.9281-1-diegodo@linux.vnet.ibm.com>
X-Mailer: git-send-email 2.21.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.312, 18.0.737
 definitions=2020-11-20_12:2020-11-20,
 2020-11-20 signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015
 priorityscore=1501 mlxscore=0 spamscore=0 bulkscore=0 suspectscore=1
 adultscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0
 mlxlogscore=543 phishscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.12.0-2009150000 definitions=main-2011200126
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=diegodo@linux.vnet.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Fri, 20 Nov 2020 18:43:53 -0000

The grub-ofpathname and hint feature for ieee1275 are not working since there is no code implemented to get the information needed about fibre channel devices and device mapper.

This patch series implements the codes for both groups of devices and with them we can get the --hint-ieee1275 working properly.


