Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pNwci-0001ev-HN
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2023 09:01:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1pNq5z-0006SA-6j
 for grub-devel@gnu.org; Fri, 03 Feb 2023 02:02:51 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <avnish@imap.linux.ibm.com>)
 id 1pNq5w-0004qi-0r
 for grub-devel@gnu.org; Fri, 03 Feb 2023 02:02:50 -0500
Received: from pps.filterd (m0098410.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.17.1.19/8.17.1.19) with ESMTP id
 3136F8S6010846; Fri, 3 Feb 2023 06:37:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com;
 h=date : from : to : cc :
 subject : in-reply-to : references : message-id : content-type :
 content-transfer-encoding : mime-version; s=pp1;
 bh=cfgAs8EB6yVCRLYuNVv03I+gwoFtvaNGb0Uqk+yXfws=;
 b=avcssdYd37XCeZZYgs7MWZhto59TNx+uVz0Qbb/JiIU9LVQDuaPHxWGIK/iM7d2T/rcq
 EvxXYh6OScdeaG6TYeRW5/V6HjJmYn/Zf9U6TGuYmfSWkWL8hAVutN70bYzdIhVi8oU0
 +++a05KGQtFYIYkzPeotEtBduyk7P/rXkxB/xnWr1G7tbN9B4cqogu3HZfCSmrIQYqMj
 HPiCc9Jbif+ivD6qCkYWxMoHdhKB7Rpy57FIiU3442XnSYdvutyIb1lJgN3MihLuU1dk
 TpjdppiJJCig9aBmpT+jQnF+3gny2GvH6Cplj7xmZgKvfo/BV02KtwI6L42gfHy/hfkv 3A== 
Received: from pps.reinject (localhost [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ngvu7gbs3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 03 Feb 2023 06:37:15 +0000
Received: from m0098410.ppops.net (m0098410.ppops.net [127.0.0.1])
 by pps.reinject (8.17.1.5/8.17.1.5) with ESMTP id 3136PSuS012120;
 Fri, 3 Feb 2023 06:37:15 GMT
Received: from ppma02dal.us.ibm.com (a.bd.3ea9.ip4.static.sl-reverse.com
 [169.62.189.10])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 3ngvu7gbrc-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 03 Feb 2023 06:37:15 +0000
Received: from pps.filterd (ppma02dal.us.ibm.com [127.0.0.1])
 by ppma02dal.us.ibm.com (8.17.1.19/8.17.1.19) with ESMTP id 3134uw3m019159;
 Fri, 3 Feb 2023 06:37:13 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([9.208.130.99])
 by ppma02dal.us.ibm.com (PPS) with ESMTPS id 3ncvur73f1-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 03 Feb 2023 06:37:13 +0000
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com
 [10.241.53.104])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 3136bBL127787618
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 3 Feb 2023 06:37:11 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 6F9325804C;
 Fri,  3 Feb 2023 06:37:11 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id EF8D658056;
 Fri,  3 Feb 2023 06:37:10 +0000 (GMT)
Received: from ltc.linux.ibm.com (unknown [9.5.196.140])
 by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
 Fri,  3 Feb 2023 06:37:10 +0000 (GMT)
Date: Fri, 03 Feb 2023 12:07:10 +0530
From: avnish <avnish@imap.linux.ibm.com>
To: Robbie Harwood <rharwood@redhat.com>
Cc: Stefan Berger <stefanb@linux.ibm.com>, grub-devel@gnu.org,
 dkiper@net-space.pl, development@efficientek.com,
 diegodo@linux.vnet.ibm.com, dja@axtens.net, sudhakar@linux.ibm.com,
 nasastry@in.ibm.com, Avnish Chouhan <avnish@linux.vnet.ibm.com>,
 AVNISH.CHOUHAN@ibm.com
Subject: Re: [PATCH v3 4/6] ieee1275: implement vec5 for cas negotiation
In-Reply-To: <jlgzg9x9xyg.fsf@redhat.com>
References: <20230130191621.3518274-1-stefanb@linux.ibm.com>
 <20230130191621.3518274-5-stefanb@linux.ibm.com>
 <jlgzg9x9xyg.fsf@redhat.com>
Message-ID: <2aacb20018fe29b269c0d1cfa601c267@imap.linux.ibm.com>
X-Sender: avnish@imap.linux.ibm.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: M2RPQiDOTz8YgXcG0sS307v59LQpgOvY
X-Proofpoint-GUID: yf6PchHtW01pALZ5MfTHjpQUi6ZglUvZ
Content-Transfer-Encoding: 7bit
X-Proofpoint-UnRewURL: 0 URL was un-rewritten
MIME-Version: 1.0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.219,Aquarius:18.0.930,Hydra:6.0.562,FMLib:17.11.122.1
 definitions=2023-02-03_04,2023-02-02_01,2022-06-22_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 mlxscore=0
 impostorscore=0 adultscore=0 mlxlogscore=918 lowpriorityscore=0
 malwarescore=0 suspectscore=0 clxscore=1034 priorityscore=1501 spamscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2212070000 definitions=main-2302030055
Received-SPF: none client-ip=148.163.156.1;
 envelope-from=avnish@imap.linux.ibm.com; helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_ADSP_NXDOMAIN=0.9,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, NO_DNS_FOR_FROM=0.001,
 SPF_HELO_NONE=0.001, SPF_NONE=0.001 autolearn=no autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 03 Feb 2023 09:00:47 -0500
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
X-List-Received-Date: Fri, 03 Feb 2023 07:02:52 -0000

On 2023-02-01 21:31, Robbie Harwood wrote:
> Stefan Berger <stefanb@linux.ibm.com> writes:
> 
>> +    .vec5_size = 1 + sizeof (struct option_vector5) - 2,
>> +    .vec5 = {
>> +      0, 0, 0, 0, 0, 0, 0, 0, 256
>> +    }
> 
> Hi Stefan and Diego, are you able to speak to vec5 setting?
> 
> I have been talking with Avnish Chouhan (CC'd) downstream and requested
> they sync with you, but this patch doesn't seem to have their changes.
> 
> They have proposed two different changes.  The first, which I'm
> currently carrying, is
> https://github.com/rhboot/grub2/commit/c2e640266247e3e0d3268f5ef20a734f5800f577
> which sets
> 
>     .vec5 = { -1, -1, -1, -1, -1, -1, -1, -1, 256 }
> 
> while the latest proposal is
> https://gist.github.com/frozencemetery/b36d8ee9b6282645fac52bf5a010b439
> which sets
> 
>     .vec5 = { 0, 192, 0, 128, 0, 0, 0, 0, 256 }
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

Hi Robbie,

Stefan and I synced up on this. He'll merge the latest proposal.
Thank you!


Regards,
Avnish Chouhan

