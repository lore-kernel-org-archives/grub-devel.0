Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZznEf-0002Xj-DE
	for mharc-grub-devel@gnu.org; Fri, 20 Nov 2015 10:04:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37615)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8766b5d67e=jbacik@fb.com>) id 1ZznEa-0002Ve-Bx
	for grub-devel@gnu.org; Fri, 20 Nov 2015 10:04:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=8766b5d67e=jbacik@fb.com>) id 1ZznEU-0003Xu-Nd
	for grub-devel@gnu.org; Fri, 20 Nov 2015 10:04:20 -0500
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:1763)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=8766b5d67e=jbacik@fb.com>) id 1ZznEU-0003X1-He
	for grub-devel@gnu.org; Fri, 20 Nov 2015 10:04:14 -0500
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.15.0.59/8.15.0.59) with SMTP id tAKF33RS013673;
	Fri, 20 Nov 2015 07:04:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=subject : to : references
	: from : message-id : date : mime-version : in-reply-to : content-type
	: content-transfer-encoding; s=facebook;
	bh=TQzLFOMFtYFnMUNvGIAxq3QgXb1bM9sTiaox17S+4jQ=;
	b=a87IcY8PcTqGmRIvXuwk/EvgABnTNJjrOBJnKTkmQWSHqznBoygVZBzBuhmzhzVNzsNi
	ODTVRVtya5eZAN8rxPNyWY1grJKHUw+f2obh3SfsmdurSEp8rzv0jLZTnuPgIlbAVGyI
	R1ARgXJSYph8b/HxjjhPM848onR1U1rQvFk= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by m0001303.ppops.net with ESMTP id 1y8rtta8kk-1
	(version=TLSv1/SSLv3 cipher=AES128-SHA bits=128 verify=NOT);
	Fri, 20 Nov 2015 07:04:11 -0800
Received: from localhost.localdomain (192.168.54.13) by mail.thefacebook.com
	(192.168.16.23) with Microsoft SMTP Server (TLS) id 14.3.248.2;
	Fri, 20 Nov 2015 07:04:09 -0800
Subject: Re: [PATCH] net: reset nb->data per dns record lookup loop
To: Andrei Borzenkov <arvidjaar@gmail.com>, <grub-devel@gnu.org>
References: <1447787251-1433231-1-git-send-email-jbacik@fb.com>
	<564B8636.3060004@gmail.com> <564F327E.3060801@gmail.com>
From: Josef Bacik <jbacik@fb.com>
Message-ID: <564F3667.9050007@fb.com>
Date: Fri, 20 Nov 2015 10:04:07 -0500
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.1.0
MIME-Version: 1.0
In-Reply-To: <564F327E.3060801@gmail.com>
Content-Type: text/plain; charset="utf-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-Originating-IP: [192.168.54.13]
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2015-11-20_07:, , signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 67.231.153.30
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 Nov 2015 15:04:24 -0000

On 11/20/2015 09:47 AM, Andrei Borzenkov wrote:
> ping
>

I'll rebase today, in the middle of something else atm.  Thanks,

Josef



