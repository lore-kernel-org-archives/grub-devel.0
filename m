Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iVDKu-0006JV-3J
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2019 06:30:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:34355)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <mtottenh@akamai.com>) id 1iVDKr-0006J4-17
 for grub-devel@gnu.org; Thu, 14 Nov 2019 06:30:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iVDKo-0005Af-GM
 for grub-devel@gnu.org; Thu, 14 Nov 2019 06:30:47 -0500
Received: from mx0b-00190b01.pphosted.com ([2620:100:9005:57f::1]:5382)
 by eggs.gnu.org with esmtp (Exim 4.71)
 (envelope-from <mtottenh@akamai.com>) id 1iVDKn-0005A3-Tj
 for grub-devel@gnu.org; Thu, 14 Nov 2019 06:30:46 -0500
Received: from pps.filterd (m0122330.ppops.net [127.0.0.1])
 by mx0b-00190b01.pphosted.com (8.16.0.42/8.16.0.42) with SMTP id
 xAEBRwQY007072
 for <grub-devel@gnu.org>; Thu, 14 Nov 2019 11:30:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=akamai.com;
 h=date : from : to :
 subject : message-id : references : mime-version : content-type :
 in-reply-to; s=jan2016.eng;
 bh=K5d/9is1k4S9mgsa/+qUooeFvZXFBYN4+nE6FHavVAY=;
 b=fLnTmXZ0I+NpodT7M54IoiCZOH5DqlvluEaxJX/XUK8kq51rP58sthr6ZoozTQ3XPUYF
 io1KbggsIPXLpQwChOBfenj9/a6dqhPd5XrDgzCNAnVCrLjZ2ZVU7nlCXUEqXYnHMKKO
 UANGVttuKGjW77d5khTXAelV+XTkV5hhN7Ci8prjZ1rBabFovo1wchleoIVa6+j/pth0
 H/LvV96JuwzlVPBtA+CA3NOEBljqKvhgtKaMklnNTjemzJiW5ipGj+UDg8jde22bqtau
 wJYCs1Ls9/CemFsiTac7UgrqY3Fiescc970mRTpQwdexVQOq4v6LD1DPh2VHw99j0rQj Ag== 
Received: from prod-mail-ppoint5 (prod-mail-ppoint5.akamai.com [184.51.33.60]
 (may be forged))
 by mx0b-00190b01.pphosted.com with ESMTP id 2w5p6p07yq-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 14 Nov 2019 11:30:43 +0000
Received: from pps.filterd (prod-mail-ppoint5.akamai.com [127.0.0.1])
 by prod-mail-ppoint5.akamai.com (8.16.0.27/8.16.0.27) with SMTP id
 xAEBHGkb013762
 for <grub-devel@gnu.org>; Thu, 14 Nov 2019 03:30:43 -0800
Received: from email.msg.corp.akamai.com ([172.27.123.33])
 by prod-mail-ppoint5.akamai.com with ESMTP id 2w5vabuwrt-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-SHA384 bits=256 verify=NOT)
 for <grub-devel@gnu.org>; Thu, 14 Nov 2019 03:30:43 -0800
Received: from USMA1EX-CAS3.msg.corp.akamai.com (172.27.123.32) by
 usma1ex-dag1mb6.msg.corp.akamai.com (172.27.123.65) with Microsoft SMTP
 Server (TLS) id 15.0.1473.3; Thu, 14 Nov 2019 06:30:42 -0500
Received: from lon-lp55b.london.corp.akamai.com (172.29.67.77) by
 USMA1EX-CAS3.msg.corp.akamai.com (172.27.123.32) with Microsoft SMTP Server
 id 15.0.1473.3 via Frontend Transport; Thu, 14 Nov 2019 06:30:42 -0500
Received: by lon-lp55b.london.corp.akamai.com (Postfix, from userid 37336)
 id 2AE88E041C; Thu, 14 Nov 2019 11:30:42 +0000 (GMT)
Date: Thu, 14 Nov 2019 11:30:42 +0000
From: Max Tottenham <mtottenh@akamai.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Transfering Data from GRUB to userspace?
Message-ID: <20191114113042.GE31359@lon-lp55b.london.corp.akamai.com>
References: <20191028105820.GC11778@akamai.com>
 <CAEaD8JPDpm2DSdBNM4bWVxLWBXWF3TK9jwYcjeNidx1-42SgFw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <CAEaD8JPDpm2DSdBNM4bWVxLWBXWF3TK9jwYcjeNidx1-42SgFw@mail.gmail.com>
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:, ,
 definitions=2019-11-14_03:, , signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=735
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1910280000 definitions=main-1911140106
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10434:6.0.95,18.0.572
 definitions=2019-11-14_03:2019-11-14,2019-11-14 signatures=0
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=1
 mlxscore=0 phishscore=0
 mlxlogscore=713 bulkscore=0 impostorscore=0 spamscore=0 malwarescore=0
 priorityscore=1501 adultscore=0 lowpriorityscore=0 clxscore=1015
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.12.0-1910280000
 definitions=main-1911140108
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 2620:100:9005:57f::1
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
X-List-Received-Date: Thu, 14 Nov 2019 11:30:50 -0000

On 11/14, Vladimir 'phcoder' Serbinenko wrote:
> Did you look at cpio generation facility in initrd command? This may be
> what your are looking for
> 

I'm assuming you mean the various grub_initrd_load()/grub_initrd_close()
functions? I couldn't see any actual grub commands that provide cpio
generation.

-- 
Max Tottenham       | mtottenh@akamai.com
Senior Software Engineer, Server Platform Engineering
/(* Akamai Technologies

