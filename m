Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kNGyM-0002t1-Bi
	for mharc-grub-devel@gnu.org; Tue, 29 Sep 2020 10:51:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33216)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1kNGyH-0002se-5C
 for grub-devel@gnu.org; Tue, 29 Sep 2020 10:51:14 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:46228)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1kNGy8-0003O3-Jd
 for grub-devel@gnu.org; Tue, 29 Sep 2020 10:51:12 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 08TEnexR122983
 for <grub-devel@gnu.org>; Tue, 29 Sep 2020 14:50:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to :
 subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=AF0+B4x6l5oZ8yjB62tXRpVaAKiIVuUwxfJu4bfmKs8=;
 b=ohMLBmCOweBDEUPEcH+owcDygquo+fKSzbArAhEOSiZCtrUS1AGbys01VGO/t9Dfoo/+
 U/n193NtELLyQ+vUnzihy+Ag/HRspjH9H6jHwWTxU3KyLDwZgpSz0pGBjIQHkHgvUkm/
 2ask3J4G0Yii6bDYCQh7UTz5cRtJ1iZi6Miu663duJYDugGR/2QvtO7G2K4CMw0zEf0K
 2pv4RIFnoaqiJun48Ki5U/IswwsPe37tymPApVdocancRF6qiREc2dVFVa2MERtHvG2d
 /ASvdmjq7J80tY9FRRlm8eqI0fCgb++U6CEHB2lQV/N7+sDfNUJX8kDrr/37czJ8CkN1 BQ== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by aserp2120.oracle.com with ESMTP id 33swkkudh6-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
 for <grub-devel@gnu.org>; Tue, 29 Sep 2020 14:50:59 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 08TEoSRh022818
 for <grub-devel@gnu.org>; Tue, 29 Sep 2020 14:50:59 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3020.oracle.com with ESMTP id 33tfhxrf5n-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Tue, 29 Sep 2020 14:50:58 +0000
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id 08TEowZO030922
 for <grub-devel@gnu.org>; Tue, 29 Sep 2020 14:50:58 GMT
Received: from char.us.oracle.com (/10.152.32.25)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Tue, 29 Sep 2020 07:50:58 -0700
Received: by char.us.oracle.com (Postfix, from userid 1000)
 id B3C026A00F1; Tue, 29 Sep 2020 10:52:30 -0400 (EDT)
Date: Tue, 29 Sep 2020 10:52:30 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Submit patch/changes for Multiboot Documentation
Message-ID: <20200929145230.GB6392@char.us.oracle.com>
References: <949fa652f3ae973a46c7c5b927deeeb295788bfc.camel@monkeyircd.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <949fa652f3ae973a46c7c5b927deeeb295788bfc.camel@monkeyircd.org>
User-Agent: Mutt/1.9.1 (2017-09-22)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9759
 signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 mlxlogscore=999 bulkscore=0
 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0 mlxscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2006250000
 definitions=main-2009290132
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9759
 signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxscore=0 phishscore=0
 suspectscore=0 mlxlogscore=999 clxscore=1011 priorityscore=1501
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-2006250000
 definitions=main-2009290132
Received-SPF: pass client-ip=141.146.126.78;
 envelope-from=konrad.wilk@oracle.com; helo=aserp2120.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/09/29 10:51:00
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -49
X-Spam_score: -5.0
X-Spam_bar: -----
X-Spam_report: (-5.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-0.614, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 29 Sep 2020 14:51:14 -0000

On Sat, Sep 26, 2020 at 09:11:53AM +0100, Chris Plant wrote:
> Hello,
> 
> Might be a stupid question, but how do I submit/propose changes to the
> multiboot specification itself? 
> 
> Should I just update the texinfo source from the website and attach
> that to my patch?

Yes please. And make sure you answer 'why' this is needed and provide
your Signed-off-by (see https://developercertificate.org/).

Thank you.
> 
> Thanks,
> 
> Chris
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

