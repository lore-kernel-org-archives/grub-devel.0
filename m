Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1p0T3y-0000J4-8G
	for mharc-grub-devel@gnu.org; Wed, 30 Nov 2022 14:48:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1p0T3u-0000Gp-Ld
 for grub-devel@gnu.org; Wed, 30 Nov 2022 14:48:07 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1p0T3k-0002UH-0z
 for grub-devel@gnu.org; Wed, 30 Nov 2022 14:48:04 -0500
Received: from pps.filterd (m0098399.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 2AUJg4W7002477; Wed, 30 Nov 2022 19:47:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=PUmd2tksY2zSeUGBbiImEFL1onbFFx7AL3nVLDc9L8g=;
 b=DoVQjigzr7mGO+E+///fGRlqcjQJWKD//Mih6C4KykRtA3F41XisJjInefcKfubzRsWv
 +nfHnD5eTJy3YuzAPSjyiYrPmkwgw7RsOLx29DZcoMJqgIYvy7/vCUiUaIxB0GAsZOA2
 Ec9wRjjmSjMACHIxpLAi1Ow1Yi6u7qNbd1+Xu00f9V0DVvg0RTZDhmxahiGGeb1iAJm/
 nZpwbY2xz0kM6Xh9c3wUXzTxvv1LTVAD5+hSHjLeZEXQUplxwnzV0SMOTZSJbJnOl6p0
 6BjM0p2PWKuKFhfFlSDGoxeb2ZiuSPamKRbRLUKRqOeTE/ZuJBfSOmTydLOeC8x4xQTo 2g== 
Received: from ppma01dal.us.ibm.com (83.d6.3fa9.ip4.static.sl-reverse.com
 [169.63.214.131])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3m6dj8r3vj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Nov 2022 19:47:46 +0000
Received: from pps.filterd (ppma01dal.us.ibm.com [127.0.0.1])
 by ppma01dal.us.ibm.com (8.16.1.2/8.16.1.2) with SMTP id 2AUJZXW6017762;
 Wed, 30 Nov 2022 19:47:45 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([9.208.130.97])
 by ppma01dal.us.ibm.com with ESMTP id 3m3aeadrr2-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 30 Nov 2022 19:47:44 +0000
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com
 [10.241.53.101])
 by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 2AUJlhfB26215126
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 30 Nov 2022 19:47:44 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id DD9B85805A;
 Wed, 30 Nov 2022 19:47:43 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6760F58060;
 Wed, 30 Nov 2022 19:47:43 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Wed, 30 Nov 2022 19:47:43 +0000 (GMT)
Message-ID: <71a82a45-7caa-3149-89a7-7fe11cd01540@linux.ibm.com>
Date: Wed, 30 Nov 2022 14:47:41 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.4.1
Subject: Re: [PATCH 0/6] Dynamic allocation of memory regions and IBM vTPM v2
Content-Language: en-US
To: Daniel Kiper <dkiper@net-space.pl>,
 Diego Domingos <diegodo@linux.vnet.ibm.com>
Cc: grub-devel@gnu.org, dja@axtens.net, sudhakar@linux.ibm.com,
 development@efficientek.com
References: <20220811174104.1148447-1-diegodo@linux.vnet.ibm.com>
 <20221124175624.kicbqsuesqqjxvjd@tomti.i.net-space.pl>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <20221124175624.kicbqsuesqqjxvjd@tomti.i.net-space.pl>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: 2-lGCe_H7lk0tD8DyPBi6SJuU-K-mcZW
X-Proofpoint-GUID: 2-lGCe_H7lk0tD8DyPBi6SJuU-K-mcZW
Content-Transfer-Encoding: 7bit
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.895,Hydra:6.0.545,FMLib:17.11.122.1
 definitions=2022-11-30_04,2022-11-30_02,2022-06-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011
 priorityscore=1501 mlxscore=0 mlxlogscore=999 spamscore=0 suspectscore=0
 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0
 impostorscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2210170000 definitions=main-2211300137
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -22
X-Spam_score: -2.3
X-Spam_bar: --
X-Spam_report: (-2.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.257,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 30 Nov 2022 19:48:08 -0000



On 11/24/22 12:56, Daniel Kiper wrote:
> Hi,
> 
> Adding Sudhakar and Glenn...
> 
> On Thu, Aug 11, 2022 at 02:40:58PM -0300, Diego Domingos wrote:
>> Hello,
>>
>> This is an addition to the series sent from Daniel Axtens (https://lists.gnu.org/archive/html/grub-devel/2022-04/msg00064.html).
>>
>> Patch 'ieee1275: request memory with ibm,client-architecture-support' implements vectors 1-4 of client-architecture-support negotiation
>> However, during some tests, we found this can be a problem if:
>>
>> - we have more than 64 CPUs
>> - Hardware Management Console (HMC) is configured to minimum of CPUs >64 (for example, min of 200 CPUs)
>> - Grub needs to request memory.
>>
>> If vector 5 is not implemented, Power Hypervisor will consider the default value for vector 5 and 64 will bet set as the maximum
>> number of CPUs supported by the OS, causing the machine to fail to init.
>> Today we support 256 CPUs (max) on Power, so we need to implement vector 5 and set the MAX CPUs bits to this value.
>>
>> The patches 11-15 aren't merged to the grub tree yet, so I'm sending those patches again together with my patch to implement vector 5
>> on top of them.
>>
>> The patches 11-15 contains the following:
>>
>> Daniel Axtens (4):
>>    ieee1275: request memory with ibm,client-architecture-support
>>    ieee1275: drop len -= 1 quirk in heap_init
>>    ieee1275: support runtime memory claiming
>>    [RFC] Add memtool module with memory allocation stress-test
>>
>> Stefan Berger (1):
>>    ibmvtpm: Add support for trusted boot using a vTPM 2.0
> 
> I went through all patches and cannot see major problems with them.
> Though there are a lot of minor things which have to be fixed. Sadly due
> to number of them I cannot simply ignore that.
> 
> Here is the list of the issues:
>    - functions calls/sizeof(): e.g. "grub_printf()" should be replaced with "grub_printf ()",
>      add space before "(", in the code; though I am OK with the former in comments and
>      commit messages,
>    - casts: e.g. "*(grub_uint32_t *)data" should be replaced with "*(grub_uint32_t *) data",
>      add space between ")" and "data",
>    - s/__attribute__((packed))/GRUB_PACKED/
>    - if you use grub_err_t type please test for GRUB_ERR_NONE instead of !err or err;
>      please do not use plain numbers, e.g. 0 to substitute GRUB_ERR_NONE,
>    - if you test pointers for NULL please test using NULL constant instead of e.g. !ptr
>    - if you use a value often please define constant for it; good candidate for such
>      change is at least 0x30000000 in the patch #3; if constant definition is an overkill
>      please comment what given numbers/strings mean or at least where they come from,
>    - please do not use "//" for comments,
>    - I am OK with lines a bit longer than 80; so, please do not wrap
>      lines too early,

This is a bit vague but I think I addressed them now.

>    - year in the copyright should be 2022.
> 
> The GRUB coding style is described here [1] and you can find good
> example of coding style in the grub-core/kern/efi/sb.c file.
> 
> Please take into account latest comments from Daniel A. and Glenn too.

I don't know how to support the memtool without --enable-mm-debug at the same time since the module seems to be missing then but the build system still expects it on 'make install'. Unless there's an existing example of how to do it I would not post with this patch.

I can get it to create an empty module with this trick here but don't know whether this helps the cause.

GRUB_MOD_FINI (memtools)
{
#ifdef MM_DEBUG
   grub_unregister_command (cmd_lsmem);
   grub_unregister_command (cmd_lsfreemem);
   grub_unregister_command (cmd_sba);
#else
   (void) grub_unregister_command;
#endif
}



    stefan

> 
> If something is not clear please drop me a line.
> 
> Last but not least, sorry for huge delay. I hope I will be able to
> review much faster next version of this patch set.
> 
> Daniel
> 
> [1] https://www.gnu.org/software/grub/manual/grub-dev/grub-dev.html#Coding-style

