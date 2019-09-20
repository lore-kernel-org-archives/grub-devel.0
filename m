Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iBIUH-0007Q1-SD
	for mharc-grub-devel@gnu.org; Fri, 20 Sep 2019 08:58:13 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50024)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iBIUE-0007Lj-Am
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:58:11 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iBIUC-00079z-JY
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:58:09 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:52018)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iBIUC-000799-7U
 for grub-devel@gnu.org; Fri, 20 Sep 2019 08:58:08 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
 by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8KCrx7Y178302;
 Fri, 20 Sep 2019 12:58:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=bbpToqgy9xsl+CXGHtMGUzINjE3nG73Sb3GI3uebB+8=;
 b=UxrV0W6Mk2i9XgMnoP7+NTnlkxDNFxlVdV3RmlXsyPtnKYHhVsLQ4Cs3JLVcXJar0McF
 CfGAHaJOSPpfssLzzM7/855lj0jDfWOtouN3TNT/1uh+mXixpL+hQ2jGZMf+NsWXY8hw
 gxTasA49OXOj2GGGWcmCRltp7AqcmtrPTGGbfUVWHZKkgHLQGeFvniHFgZVRzWyNVgjS
 7a4opAl0PlxP83y4CPzwgqLPH/6ScBoyB+CmmodkTyiMuHKu7SryLFvsUnQrc2xU68e8
 Djte+6xQIqOrdKSOgn78IFmSFHBxkDZvRUfBLIzGdebApXG7D1tXtFTyixDBze/pZTTa QA== 
Received: from aserp3020.oracle.com (aserp3020.oracle.com [141.146.126.70])
 by userp2120.oracle.com with ESMTP id 2v3vb52cc3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2019 12:58:04 +0000
Received: from pps.filterd (aserp3020.oracle.com [127.0.0.1])
 by aserp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8KCvkfB087361;
 Fri, 20 Sep 2019 12:58:03 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
 by aserp3020.oracle.com with ESMTP id 2v4xe92ege-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 20 Sep 2019 12:58:03 +0000
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
 by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x8KCw2nd030619;
 Fri, 20 Sep 2019 12:58:02 GMT
Received: from tomti.i.net-space.pl (/10.175.182.30)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 20 Sep 2019 05:58:02 -0700
Date: Fri, 20 Sep 2019 14:57:58 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Add %X option to printf functions.
Message-ID: <20190920125758.ofrjivllxsge6pyr@tomti.i.net-space.pl>
References: <20190917155444.5691-1-javierm@redhat.com>
 <20190918130048.smkyfpy54kjyzyow@tomti.i.net-space.pl>
 <a84d1f36-b146-bd3b-6b9a-255e7dedcd66@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a84d1f36-b146-bd3b-6b9a-255e7dedcd66@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9385
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909200125
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9385
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909200125
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Fri, 20 Sep 2019 12:58:12 -0000

On Thu, Sep 19, 2019 at 02:00:31PM +0200, Javier Martinez Canillas wrote:
> Hello Daniel,
>
> Thanks for the quick feedback.
>
> On 9/18/19 3:00 PM, Daniel Kiper wrote:
> > On Tue, Sep 17, 2019 at 05:54:44PM +0200, Javier Martinez Canillas wrote:
> >> From: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> >>
> >> Signed-off-by: Paulo Flabiano Smorigo <pfsmorigo@br.ibm.com>
> >> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> >
> > May I ask you to add an explanation to the commit message why?
> > If you do that you can add "Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>".
> >
>
> The reason why we had this patch is that a following patch was using this
> %X format specifier to print IP addresses as uppercase hexadecimal.

OK but then I would like to see patch using "%X" immediately following this one.
So, both have to be posted together.

And please add similar explanation as you did above to the commit message.

> But as Vladimir suggested, we could just use %x and grub_toupper(). So If
> adding an %X format specifier seems unnecessary and would only make grub
> core bigger, then I'll just change the other patch and drop this one.

TBH I prefer to have grub_printf() behavior similar to regular printf().
And I do not think that this change will increase core image size much.

Daniel

