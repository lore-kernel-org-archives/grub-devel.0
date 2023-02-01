Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNG9k-0000rT-Vq
	for mharc-grub-devel@gnu.org; Wed, 01 Feb 2023 11:40:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1pNG9i-0000oy-81
 for grub-devel@gnu.org; Wed, 01 Feb 2023 11:40:18 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <stefanb@linux.ibm.com>)
 id 1pNG9f-0005th-SU
 for grub-devel@gnu.org; Wed, 01 Feb 2023 11:40:18 -0500
Received: from pps.filterd (m0098399.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 311GFTFl003507; Wed, 1 Feb 2023 16:40:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=message-id : date :
 subject : to : cc : references : from : in-reply-to : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=MjKgeug7IcwlpsG6z00Hj1aQ5/ReLN/gIc4i14D2QNc=;
 b=aFAZ03LNaICCrv3ohdjoYDZnkAd1tSPtX+HS16nBBkF3pP4tfycltRpvzHaUv5RihNtO
 ok067pW4+esEQ2lXXaTTydXsVKFO22W1UkdriNXNqH/BKXeW739RdW4y9iVGBo2MtNbO
 CxFXpsk5k+qU/KguthpsgdF/+XF7A5wHQwf0O3uJU7ysGviMc6iETiB98OOLlam+0SNT
 /ADlq4gKdkTIzPcw00OgnMsPtc7jmVKjz9tFrXdz6HnIChLxZSxs2TgrupdpQB+ZeZ9U
 jPse7k0sXqVlFRt5VuZ5I9B6TKyT2BxSDsc/D6xqbNr3chWk3Z48wllmXd5cQltXa0oP uw== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3nfueq0ppt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 01 Feb 2023 16:40:06 +0000
Received: from m0098399.ppops.net (m0098399.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 311GG2qW004649;
 Wed, 1 Feb 2023 16:40:06 GMT
Received: from ppma04wdc.us.ibm.com (1a.90.2fa9.ip4.static.sl-reverse.com
 [169.47.144.26])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3nfueq0pnj-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 01 Feb 2023 16:40:05 +0000
Received: from pps.filterd (ppma04wdc.us.ibm.com [127.0.0.1])
 by ppma04wdc.us.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id 311DSopW028521;
 Wed, 1 Feb 2023 16:40:04 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([9.208.129.119])
 by ppma04wdc.us.ibm.com (PPS) with ESMTPS id 3ncvuyprqq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Wed, 01 Feb 2023 16:40:04 +0000
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com
 [10.39.53.228])
 by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 311Ge1Sq38339244
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 1 Feb 2023 16:40:01 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 5015958066;
 Wed,  1 Feb 2023 16:40:01 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 1D1E158063;
 Wed,  1 Feb 2023 16:40:00 +0000 (GMT)
Received: from [9.47.158.152] (unknown [9.47.158.152])
 by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Wed,  1 Feb 2023 16:39:59 +0000 (GMT)
Message-ID: <5b14e160-6579-f4fb-6b92-353dd27904f1@linux.ibm.com>
Date: Wed, 1 Feb 2023 11:39:59 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.6.0
Subject: Re: [PATCH v3 4/6] ieee1275: implement vec5 for cas negotiation
Content-Language: en-US
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Robbie Harwood <rharwood@redhat.com>, dkiper@net-space.pl
Cc: development@efficientek.com, diegodo@linux.vnet.ibm.com, dja@axtens.net,
 sudhakar@linux.ibm.com, nasastry@in.ibm.com,
 Avnish Chouhan <avnish@linux.vnet.ibm.com>, AVNISH.CHOUHAN@ibm.com
References: <20230130191621.3518274-1-stefanb@linux.ibm.com>
 <20230130191621.3518274-5-stefanb@linux.ibm.com> <jlgzg9x9xyg.fsf@redhat.com>
From: Stefan Berger <stefanb@linux.ibm.com>
In-Reply-To: <jlgzg9x9xyg.fsf@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: 3MqUc9GqoLM3kmEl3w1vUrzU6NutKuar
X-Proofpoint-ORIG-GUID: VdDo9wfeBG8vbo_0waM3rEPo2hXvfzJT
Content-Transfer-Encoding: 7bit
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-01_04,2023-01-31_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 mlxscore=0
 priorityscore=1501 spamscore=0 mlxlogscore=999 phishscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2212070000
 definitions=main-2302010141
Received-SPF: pass client-ip=148.163.156.1; envelope-from=stefanb@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NICE_REPLY_A=-0.09, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Wed, 01 Feb 2023 16:40:18 -0000



On 2/1/23 11:01, Robbie Harwood wrote:
> Stefan Berger <stefanb@linux.ibm.com> writes:
> 
>> +    .vec5_size = 1 + sizeof (struct option_vector5) - 2,
>> +    .vec5 = {
>> +      0, 0, 0, 0, 0, 0, 0, 0, 256
>> +    }
> 
> Hi Stefan and Diego, are you able to speak to vec5 setting?

I cannot speak to it *at all*.


> 
> I have been talking with Avnish Chouhan (CC'd) downstream and requested
> they sync with you, but this patch doesn't seem to have their changes.
> 
> They have proposed two different changes.  The first, which I'm
> currently carrying, is
> https://github.com/rhboot/grub2/commit/c2e640266247e3e0d3268f5ef20a734f5800f577
> which sets
> 
>      .vec5 = { -1, -1, -1, -1, -1, -1, -1, -1, 256 }
> 
> while the latest proposal is
> https://gist.github.com/frozencemetery/b36d8ee9b6282645fac52bf5a010b439
> which sets
> 
>      .vec5 = { 0, 192, 0, 128, 0, 0, 0, 0, 256 }
> 
> Obviously I can't ship all three at once.  As I'm not an expert on cas,
> could you all please unify this into a single suggestion we can ship
> upstream and down?
> 
> (If it helps, I believe these are IBM bugs
> https://bugzilla.linux.ibm.com/show_bug.cgi?id=200825 and
> https://bugzilla.linux.ibm.com/show_bug.cgi?id=200213 )
> 
> Be well,
> --Robbie
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

