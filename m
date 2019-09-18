Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAZa2-0000S9-Hg
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2019 09:01:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57813)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZa0-0000R5-1u
 for grub-devel@gnu.org; Wed, 18 Sep 2019 09:01:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZZy-0005RD-PH
 for grub-devel@gnu.org; Wed, 18 Sep 2019 09:01:07 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:49870)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iAZZy-0005PC-GZ
 for grub-devel@gnu.org; Wed, 18 Sep 2019 09:01:06 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICwrtF174614;
 Wed, 18 Sep 2019 13:01:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=VntCc0CgQaUK1XWMzSneioQamgguh0rjNZdq6NQHQJg=;
 b=Qjye5czb1v1+jiHcGJDAZC/uqN+lpG9SXtEXNb2eaSpSVBBWDzQ1tWAWnoehPU8qYEWk
 +BgQRzNvjJ3LDYkFsh3kn+4IT8xrZPGFzzfYU6Rdg/oi2FUOo/7Enp/dhlZJDGPsbqGk
 PRtUD2qadcSXm54ZTlBvd9ZT2y77gz23StPWQdeZXk5WzDXVTPSM11bh3AOObbvZ+5IP
 WRnee2lDDsdt28ZIXOHaGpDjiAu0UaiIo6fcyNKNrpTKbeKqxjR8mLGgkhH1x9jWahS6
 HeHnYiJhXo0V+tC1Oq52XoeFAzzUoj6aM0vbk4yXJJK9ldlI/Dja0hhn2WLCq7SpUgJ8 Ow== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 2v385e3md5-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 13:01:01 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICrs9o109065;
 Wed, 18 Sep 2019 13:01:00 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 2v37m9j2qr-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 13:01:00 +0000
Received: from abhmp0020.oracle.com (abhmp0020.oracle.com [141.146.116.26])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x8ID10RV024488;
 Wed, 18 Sep 2019 13:01:00 GMT
Received: from tomti.i.net-space.pl (/10.175.215.175)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 18 Sep 2019 06:00:59 -0700
Date: Wed, 18 Sep 2019 15:00:56 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Add %X option to printf functions.
Message-ID: <20190918130048.smkyfpy54kjyzyow@tomti.i.net-space.pl>
References: <20190917155444.5691-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190917155444.5691-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=940
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909180132
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909180133
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Wed, 18 Sep 2019 13:01:09 -0000

On Tue, Sep 17, 2019 at 05:54:44PM +0200, Javier Martinez Canillas wrote:
> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
>
> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>

May I ask you to add an explanation to the commit message why?
If you do that you can add "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>".

Daniel

