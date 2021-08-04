Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mBGBx-0006Xu-6V
	for mharc-grub-devel@gnu.org; Wed, 04 Aug 2021 08:40:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38544)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1mBGBv-0006XS-6s
 for grub-devel@gnu.org; Wed, 04 Aug 2021 08:40:11 -0400
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1]:11742)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1mBGBt-0003pR-Ai
 for grub-devel@gnu.org; Wed, 04 Aug 2021 08:40:10 -0400
Received: from pps.filterd (m0098404.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.16.0.43/8.16.0.43) with SMTP id
 174CYWIS016282; Wed, 4 Aug 2021 08:40:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=subject : to : cc :
 references : from : message-id : date : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=1tdW45MLaQZYnmx1u+jQK5YzzNWSGP5+Xb0F/6Mh22U=;
 b=JSt+tmlGiieNlXH005aFVg/GuGAFbCJgAxB93PlMQ9SvY0od9NUnSc8OAooEBRNUtyT2
 WbtbbQQFLVLGt5g18q6mO8lAVEdNiQeNWRpTo0x3HUTET/YWC6OKgmM6zPS72JHHdaZJ
 WiWqGud+rlqwB8ubgCy+0XrxGZin90jZBymMCnt5exiAjpDYOyL6td5ZzVs6P/Oud64h
 Sk9ZGkkOjnfuCu/dsd7d1LGTlb3WztaDBk+a1Oy3D3cWedm3WVTClyXa43OtENCkrs4h
 iMqA95/xZQ9JoMOBqRU6CaEad4REzss7GoCPPrl1R4LhbqeHqTy8manxidpItqS9Y55J nA== 
Received: from ppma02wdc.us.ibm.com (aa.5b.37a9.ip4.static.sl-reverse.com
 [169.55.91.170])
 by mx0a-001b2d01.pphosted.com with ESMTP id 3a7t9t1hmj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 04 Aug 2021 08:40:05 -0400
Received: from pps.filterd (ppma02wdc.us.ibm.com [127.0.0.1])
 by ppma02wdc.us.ibm.com (8.16.1.2/8.16.1.2) with SMTP id 174CcYMd003691;
 Wed, 4 Aug 2021 12:40:03 GMT
Received: from b03cxnp07027.gho.boulder.ibm.com
 (b03cxnp07027.gho.boulder.ibm.com [9.17.130.14])
 by ppma02wdc.us.ibm.com with ESMTP id 3a6nhw1huv-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 04 Aug 2021 12:40:03 +0000
Received: from b03ledav006.gho.boulder.ibm.com
 (b03ledav006.gho.boulder.ibm.com [9.17.130.237])
 by b03cxnp07027.gho.boulder.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 174Ce25r27984192
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 4 Aug 2021 12:40:03 GMT
Received: from b03ledav006.gho.boulder.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id D6AA2C6069;
 Wed,  4 Aug 2021 12:40:02 +0000 (GMT)
Received: from b03ledav006.gho.boulder.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 7C74CC606E;
 Wed,  4 Aug 2021 12:40:02 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by b03ledav006.gho.boulder.ibm.com (Postfix) with ESMTP;
 Wed,  4 Aug 2021 12:40:02 +0000 (GMT)
Subject: Re: [PATCH v3 2/4] ieee1275: claim more memory
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <dkiper@net-space.pl>,
 Stefan Berger <stefanb@linux.vnet.ibm.com>
Cc: Daniel Axtens <dja@axtens.net>, ps@pks.im
References: <20210730154540.3085221-1-stefanb@linux.vnet.ibm.com>
 <20210730154540.3085221-3-stefanb@linux.vnet.ibm.com>
 <20210804111911.2zfwccl5zaqngr4v@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
Message-ID: <bc87f13a-9781-061b-db9e-154586de1cdb@linux.ibm.com>
Date: Wed, 4 Aug 2021 08:40:01 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
In-Reply-To: <20210804111911.2zfwccl5zaqngr4v@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: Gub_TL66v51o54KhxBpHNE7a6Dw3T2xB
X-Proofpoint-GUID: Gub_TL66v51o54KhxBpHNE7a6Dw3T2xB
Content-Transfer-Encoding: 8bit
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.391, 18.0.790
 definitions=2021-08-04_03:2021-08-04,
 2021-08-04 signatures=0
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 mlxscore=0 adultscore=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 impostorscore=0
 mlxlogscore=999 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2107140000 definitions=main-2108040066
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.132,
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
X-List-Received-Date: Wed, 04 Aug 2021 12:40:11 -0000


On 8/4/21 7:19 AM, Daniel Kiper wrote:
> CC-ing Patrick.
>
> On Fri, Jul 30, 2021 at 11:45:38AM -0400, Stefan Berger wrote:
>> From: Daniel Axtens <dja@axtens.net>
>>
>> On powerpc-ieee1275, we are running out of memory trying to verify
>> anything. This is because:
>>
>>   - we have to load an entire file into memory to verify it. This is
>>     extremely difficult to change with appended signatures.
>>   - We only have 32MB of heap.
>>   - Distro kernels are now often around 30MB.
>>
>> So we want to claim more memory from OpenFirmware for our heap.
> Stefan, Patrick, Daniel, may I ask one of you to work on the [1]
> proposal. I want to have this solution implemented.

Is the design in [1] correct just that the patches need forward-porting?

   Stefan


>
> Daniel
>
> [1] https://lists.gnu.org/archive/html/grub-devel/2020-06/msg00009.html
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

