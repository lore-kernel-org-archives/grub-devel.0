Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pP2lv-0002ux-DA
	for mharc-grub-devel@gnu.org; Mon, 06 Feb 2023 09:47:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1pP2lt-0002uh-Pd
 for grub-devel@gnu.org; Mon, 06 Feb 2023 09:47:05 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1pP2lq-0003fA-Dk
 for grub-devel@gnu.org; Mon, 06 Feb 2023 09:47:05 -0500
Received: from pps.filterd (m0098396.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 316Ej6Xf005036; Mon, 6 Feb 2023 14:46:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 mime-version : subject : to : cc : references : from : in-reply-to :
 content-type : content-transfer-encoding; s=pp1;
 bh=mHVBZoqAAtvuFuVxcp3xI+t6opwAj9bgJ5hwNjXXmXo=;
 b=lr/SMtqdsERPl1TSjUYkmdqKVByk3edBIGAGe8ZBSsLGQkdinsV/eAyKCqUamhGhN1MU
 mRJ6jD1TCBkVf3smOgAfxLKthY9sIJz9v0kl5JZE0bb/5PvFu5RvQbEewjbFz1kdanX+
 p/bvo6+znM3ZdqAPY9mnDibI1NJTFImeVLcUE1Ru7YuuZmI8hpDAgbqTnEMrZfDWHrdY
 t82kHaguPwus/DqYHwaSESSZx1OwCcorRb/1eX9TyA+XWVNFOKdgHL2MxBgbpNYDuAIN
 ae6a337BPztW0m0hoCC/MC/gLaJAur+d2HNzEeQb16XYUcB/FVpguy9TUBbOOvNosYis bQ== 
Received: from ppma03wdc.us.ibm.com (ba.79.3fa9.ip4.static.sl-reverse.com
 [169.63.121.186])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3nk3hu04aa-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 06 Feb 2023 14:46:56 +0000
Received: from pps.filterd (ppma03wdc.us.ibm.com [127.0.0.1])
 by ppma03wdc.us.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id 316BtbER006170;
 Mon, 6 Feb 2023 14:46:54 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([9.208.130.97])
 by ppma03wdc.us.ibm.com (PPS) with ESMTPS id 3nhf06u6qm-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Mon, 06 Feb 2023 14:46:54 +0000
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com
 [10.241.53.105])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 316Ekrsf30212522
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Mon, 6 Feb 2023 14:46:53 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id B7C5758059;
 Mon,  6 Feb 2023 14:46:53 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 4229658043;
 Mon,  6 Feb 2023 14:46:53 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Mon,  6 Feb 2023 14:46:53 +0000 (GMT)
Message-ID: <9d645397-c3e3-710a-57dd-2640862055a4@linux.ibm.com>
Date: Mon, 6 Feb 2023 09:46:52 -0500
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.7.1
Subject: Re: [PATCH v3 5/6] Add memtool module with memory allocation
 stress-test
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Glenn Washburn <development@efficientek.com>
Cc: dkiper@net-space.pl, diegodo@linux.vnet.ibm.com, dja@axtens.net,
 sudhakar@linux.ibm.com, nasastry@in.ibm.com,
 Daniel Kiper <daniel.kiper@oracle.com>
References: <20230130191621.3518274-1-stefanb@linux.ibm.com>
 <20230130191621.3518274-6-stefanb@linux.ibm.com>
 <20230201161125.755e7b78@crass-HP-ZBook-15-G2>
Content-Language: en-US
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20230201161125.755e7b78@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: oqh3tPnFamyWrw-mFczPVYzHC0WmGFCg
X-Proofpoint-ORIG-GUID: oqh3tPnFamyWrw-mFczPVYzHC0WmGFCg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-06_07,2023-02-06_03,2022-06-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0
 phishscore=0 suspectscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 clxscore=1015 mlxlogscore=999 lowpriorityscore=0 malwarescore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2302060125
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -30
X-Spam_score: -3.1
X-Spam_bar: ---
X-Spam_report: (-3.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-1.148, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Mon, 06 Feb 2023 14:47:06 -0000



On 2/1/23 17:14, Glenn Washburn wrote:
> On Mon, 30 Jan 2023 14:16:20 -0500
> Stefan Berger <stefanb@linux.ibm.com> wrote:

>> +
>> +#ifdef MM_DEBUG
> 
> Since you added the line "condition = COND_MM_DEBUG;" to
> grub-core/Makefile.core.def above. Are these "#ifdef MM_DEBUG" lines in
> this file needed? And if they still are needed, why? I think we should
> try to get rid of them.

Yes, correct. Fixed in v4.

Thanks,
     Stefan


