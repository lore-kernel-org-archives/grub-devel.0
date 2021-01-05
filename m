Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kwg9S-00026H-RZ
	for mharc-grub-devel@gnu.org; Tue, 05 Jan 2021 01:49:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54460)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1kwg9R-000246-Ly
 for grub-devel@gnu.org; Tue, 05 Jan 2021 01:49:05 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1]:9762)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jejb@linux.ibm.com>)
 id 1kwg9O-000214-WE
 for grub-devel@gnu.org; Tue, 05 Jan 2021 01:49:05 -0500
Received: from pps.filterd (m0098410.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 10562mAR063230; Tue, 5 Jan 2021 01:48:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : subject :
 from : reply-to : to : cc : date : in-reply-to : references : content-type
 : mime-version : content-transfer-encoding; s=pp1;
 bh=/B13V0jbf6dXggy3zMcYNeORZWyo3GBpTiw+HH6whKw=;
 b=Qb4HsDBFdURHz4AIwgqtXHNiS6cYEsTm82FVRaK9irRyjsT76hTPpv6SxtHgKzwTg/NH
 jbnwGcG/0wdDFlX57EVE47dEjGE9mZMLQgpMwQD8tuogCcxAVnKMopmfu1X1xjOh6bbO
 SfmwteOZpwpqDYW426rTTwk4g1tCE8Q9aJkUGzoiPZSryU94j2cgWCHZPYEumWprwdDV
 LEo8eR2Xe/0ApDUAM1uMOKb0HNz9AAPtXXmxsIvJKNpySGOatL47Zu34vu1sf9BKgpG7
 AjaQRwRHbXvHL9k+/ez2UdVgXqxTz6xmfJHs8RmeP9fYHVrs205cf1ywvZi1qDy/GtMR 2g== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com with ESMTP id 35vfbw4vaw-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 05 Jan 2021 01:48:58 -0500
Received: from m0098410.ppops.net (m0098410.ppops.net [127.0.0.1])
 by pps.reinject (8.16.0.36/8.16.0.36) with SMTP id 1056cuHl037129;
 Tue, 5 Jan 2021 01:48:58 -0500
Received: from ppma02dal.us.ibm.com (a.bd.3ea9.ip4.static.sl-reverse.com
 [169.62.189.10])
 by mx0a-001b2d01.pphosted.com with ESMTP id 35vfbw4vak-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 05 Jan 2021 01:48:58 -0500
Received: from pps.filterd (ppma02dal.us.ibm.com [127.0.0.1])
 by ppma02dal.us.ibm.com (8.16.0.42/8.16.0.42) with SMTP id 1056lhhr030006;
 Tue, 5 Jan 2021 06:48:57 GMT
Received: from b03cxnp07028.gho.boulder.ibm.com
 (b03cxnp07028.gho.boulder.ibm.com [9.17.130.15])
 by ppma02dal.us.ibm.com with ESMTP id 35tgf98kjk-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Tue, 05 Jan 2021 06:48:57 +0000
Received: from b03ledav004.gho.boulder.ibm.com
 (b03ledav004.gho.boulder.ibm.com [9.17.130.235])
 by b03cxnp07028.gho.boulder.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 1056mr0L26935668
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Tue, 5 Jan 2021 06:48:53 GMT
Received: from b03ledav004.gho.boulder.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 73A3A78060;
 Tue,  5 Jan 2021 06:48:53 +0000 (GMT)
Received: from b03ledav004.gho.boulder.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 12A5A7805C;
 Tue,  5 Jan 2021 06:48:50 +0000 (GMT)
Received: from jarvis.int.hansenpartnership.com (unknown [9.85.172.80])
 by b03ledav004.gho.boulder.ibm.com (Postfix) with ESMTP;
 Tue,  5 Jan 2021 06:48:50 +0000 (GMT)
Message-ID: <2eb69a4bab0ce70879b7bcf4535f04f00e596226.camel@linux.ibm.com>
Subject: Re: [PATCH v3 1/3] cryptodisk: make the password getter and
 additional argument to recover_key
From: James Bottomley <jejb@linux.ibm.com>
Reply-To: jejb@linux.ibm.com
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>, thomas.lendacky@amd.com, 
 ashish.kalra@amd.com, brijesh.singh@amd.com, david.kaplan@amd.com,
 jon.grimm@amd.com, tobin@ibm.com, frankeh@us.ibm.com,
 "Dr . David Alan Gilbert" <dgilbert@redhat.com>,
 dovmurik@linux.vnet.ibm.com, Dov.Murik1@il.ibm.com
Date: Mon, 04 Jan 2021 22:48:49 -0800
In-Reply-To: <20210102194348.5b0fa62f@crass-HP-ZBook-15-G2>
References: <20201231173618.20751-1-jejb@linux.ibm.com>
 <20201231173618.20751-2-jejb@linux.ibm.com>
 <20210102194348.5b0fa62f@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset="UTF-8"
User-Agent: Evolution 3.34.4 
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.343, 18.0.737
 definitions=2021-01-05_01:2021-01-04,
 2021-01-05 signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1011
 phishscore=0 mlxscore=0 malwarescore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 mlxlogscore=997
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2009150000 definitions=main-2101050036
Received-SPF: pass client-ip=148.163.156.1; envelope-from=jejb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 05 Jan 2021 06:49:05 -0000

On Sat, 2021-01-02 at 19:45 -0600, Glenn Washburn wrote:
> James,
> 
> I like the improvements here. However, I've been thinking more about
> this and other improvements that deal with passing parameters to
> modules used by cryptomount. I have some ideas that I've not had the
> time to fully investigate or code up proof of concepts. One idea is
> that we shouldn't be changing the function declaration of recover
> key, that is to say adding new parameters. Instead we should be
> adding the parameters to grub_cryptodisk_t and setting them in
> grub_cryptodisk_scan_device_real. This would satisfy needs of this
> patch series as well as the key file, detached header, sending
> password as cryptomount arg, and master key features without
> cluttering the function signature.

Keeping large amounts of shared state between caller and callee can be
a debugger's nightmare.  In this case the only consumer of the password
callback is the recover function, so it seems appropriate it should be
an argument to that function.

> So, I don't think this is the right approach.

The thing this patch demonstrates is that altering the function
signatures is fairly easy, so it would be a simple patch to alter them
again if the password callback were decided to be an essential
component of the cryptodisk device ... but it should really driven the
need which isn't apparent yet.

James



