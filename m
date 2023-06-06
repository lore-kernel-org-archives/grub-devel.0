Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1q6Vih-0005Ev-3a
	for mharc-grub-devel@gnu.org; Tue, 06 Jun 2023 08:23:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1q6Vic-0005C9-ES
 for grub-devel@gnu.org; Tue, 06 Jun 2023 08:23:23 -0400
Received: from mx0b-001b2d01.pphosted.com ([148.163.158.5])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1q6ViZ-00057k-EK
 for grub-devel@gnu.org; Tue, 06 Jun 2023 08:23:22 -0400
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 356BI1vp011697; Tue, 6 Jun 2023 12:02:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=mime-version : date :
 from : to : cc : subject : in-reply-to : references : message-id :
 content-type : content-transfer-encoding; s=pp1;
 bh=cc4DQGZ8kOGaug3u/ERps3UnV8IE+Qpgc/0tNALf/3A=;
 b=dBTVNDAZXwdqUmxGzp3p5PW6stQEG1yhQxPdHWLc3Ah6ySB5V654g3LTkeCMQaTRG+9r
 6miMhhlyLqIOSozFQgrmQhBR++c0QD+JO0PsvnQAB1iBkBoDgbJh1miKnvkpNKT1CpaL
 RkMvbu5sn2iAfGafAlwQfWncfrIzsyUI2gcz/4VAcUtJo39lqm6G5TCNjGYiifUPMasR
 gVNu3lFJYCZXer0/bYamjWBmTm/nrStMhOKUIaKac3d+7Tqv7g5ozH1OwkGmFsKsbXAv
 UT9c5HR4nzMQPgFPgyN+a1qCnIngp/eHZEorhYMZfsHeDHv37o6eUz+RR5QIVT51DSWP kw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3r23t597sa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 06 Jun 2023 12:02:00 +0000
Received: from m0356516.ppops.net (m0356516.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 356C0Gwu000444;
 Tue, 6 Jun 2023 12:01:59 GMT
Received: from ppma02dal.us.ibm.com (a.bd.3ea9.ip4.static.sl-reverse.com
 [169.62.189.10])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3r23t597rg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 06 Jun 2023 12:01:59 +0000
Received: from pps.filterd (ppma02dal.us.ibm.com [127.0.0.1])
 by ppma02dal.us.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id 356A47EB026083;
 Tue, 6 Jun 2023 12:01:58 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([9.208.130.102])
 by ppma02dal.us.ibm.com (PPS) with ESMTPS id 3qyxnvpj5r-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 06 Jun 2023 12:01:58 +0000
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com
 [10.39.53.232])
 by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 356C1vZA58720572
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 6 Jun 2023 12:01:57 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id E36775805D;
 Tue,  6 Jun 2023 12:01:56 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 2B61E58043;
 Tue,  6 Jun 2023 12:01:56 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Tue,  6 Jun 2023 12:01:56 +0000 (GMT)
MIME-Version: 1.0
Date: Tue, 06 Jun 2023 17:31:55 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Avnish Chouhan <avnish@linux.vnet.ibm.com>, grub-devel@gnu.org,
 meghanaprakash@in.ibm.com, brking@linux.vnet.ibm.com,
 mchauras@linux.vnet.ibm.com, mamatha4@linux.vnet.ibm.com,
 rharwood@redhat.com, mlewando@redhat.com
Subject: Re: [PATCH 0/6] NVMeoFC support on Grub
In-Reply-To: <20230510122759.kx74elty5ylqatxd@tomti.i.net-space.pl>
References: <20230508135840.47765-1-avnish@linux.vnet.ibm.com>
 <20230510122759.kx74elty5ylqatxd@tomti.i.net-space.pl>
Message-ID: <c89ea31d454a1808ad4af011248f0eef@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 1Rj-QNfPpSHVCLH6sumAZjxFJtBqfLz1
X-Proofpoint-GUID: WIYAsR5Z30jdgW13NnUHzqR0S7EGxMTb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.254,Aquarius:18.0.957,Hydra:6.0.573,FMLib:17.11.176.26
 definitions=2023-06-06_08,2023-06-06_02,2023-05-22_02
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0
 malwarescore=0 impostorscore=0 phishscore=0 lowpriorityscore=0
 mlxlogscore=814 priorityscore=1501 clxscore=1034 adultscore=0 mlxscore=0
 spamscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2304280000 definitions=main-2306060097
Received-SPF: none client-ip=148.163.158.5;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0b-001b2d01.pphosted.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 06 Jun 2023 12:23:24 -0000

On 2023-05-10 17:57, Daniel Kiper wrote:
> On Mon, May 08, 2023 at 07:28:34PM +0530, Avnish Chouhan wrote:
>> This patch series adds support of NVMeoFC on grub. It consists of six
>> patches.
>> 
>> Patch 1/6 
>> (0001-ieee1275-powerpc-implements-fibre-channel-discovery-.patch):
>> grub-ofpathname doesn't work with fibre channel because there is no
>> function currently implemented for it.
>> This patch enables it by prividing a function that looks for the port
>> name, building the entire path for OF devices.
>> 
>> Patch 
>> 2/6(0002-ieee1275-powerpc-enables-device-mapper-discovery.patch):
>> This patch enables the device mapper discovery on ofpath.c. Currently,
>> when we are dealing with a device like /dev/dm-* the ofpath returns 
>> null
>> since there is no function implemented to handle this case.
>> This patch implements a function that will look into /sys/block/dm-*
>> devices and search recursively inside slaves directory to find the 
>> root
>> disk.
>> 
>> Patch 
>> 3/6(0003-ieee1275-implement-FCP-methods-for-WWPN-and-LUNs.patch):
>> This patch enables the fcp-targets and fcp-luns methods which are
>> responsible to get WWPNs and LUNs for fibre channel devices.
>> Those methods are specially necessary if the boot directory and grub
>> installation are in different FCP disks, allowing the dev_iterate()
>> to find the WWPNs and LUNs when called by searchfs.uuid tool.
>> 
>> Patch 4/6(0004-change-partition-parser.patch):
>> Usually grub will parse the PFW arguments by searching for the first 
>> occurence of the character ':'.
>> However, we can have this char more than once on NQN.
>> This patch changes the logic to find the last occurence of this char 
>> so we can get the proper values
>> for NVMeoFC
>> 
>> Patch 5/6(0005-ieee1275-add-support-for-NVMeoFC.patch):
>> This patch implements the functions to scan and discovery of NVMeoFC.
>> 
>> Patch 
>> 6/6(0006-ieee1275-ofpath-enable-NVMeoF-logical-device-transla.patch):
>> This patch add code to enable the translation of logical devices to 
>> the of NVMeoFC paths.
> 
> We are nearing to the code freeze and I am stopping getting new 
> features
> which were not approved/reviewed by the GRUB maintainers earlier. So,
> please do not except any reviews from me in the following weeks. Though
> I will certainly will take a look at the series after the GRUB 
> release...
> 
> Daniel

Hi Daniel,
How are you!

Did you get a chance to look NVMeoFC patch series?
Thank you!


Regards,
Avnish Chouhan

