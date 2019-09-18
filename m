Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iAZTO-0006B0-Sh
	for mharc-grub-devel@gnu.org; Wed, 18 Sep 2019 08:54:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57024)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZTM-0006Ac-Ew
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:54:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <daniel.kiper@oracle.com>) id 1iAZTK-0002jZ-GO
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:54:15 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:43058)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
 id 1iAZTK-0002j2-8b
 for grub-devel@gnu.org; Wed, 18 Sep 2019 08:54:14 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
 by aserp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICrtPO170293;
 Wed, 18 Sep 2019 12:54:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to : cc
 : subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2019-08-05;
 bh=exk+d4J+DYF0W+VpM0Xgie1YqmjJCA9onJ03RTfUF9c=;
 b=OzFvo5IPVNZf47wUm6lbA1BhsKfhpbJ7KydSKNMULoMeDozdulmji3J8P/hDeoqIjaYG
 9u+ljjWBw5aWT5VHBUhmZDKKHU/w+xJOYTrrOtOMikp5eorhYL6PysLaCvsVe4Auf5pp
 O7oK9Ljp+q74EHuatN+9p1kIObCY+Unpp6bO+/1FSyD2VSwLyk2CMBpy1WPmYIzZ674X
 s3c0aDYX8Bid8Glp0lRxOl4rCXizilS1dglVDx2XIUH8oG5xeFbu2JvxXlndMJlw/z+M
 eUVQh/7NngHxuxmPhnILCbDHUaVtezz29TdHscMKh24Lxag1Zo8y8P20Siq3LJTjCllE eA== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
 by aserp2120.oracle.com with ESMTP id 2v385e3k45-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:54:09 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
 by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id x8ICrsaG109085;
 Wed, 18 Sep 2019 12:54:08 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by aserp3030.oracle.com with ESMTP id 2v37m9hnp3-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Wed, 18 Sep 2019 12:54:01 +0000
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id x8ICrV8R017996;
 Wed, 18 Sep 2019 12:53:31 GMT
Received: from tomti.i.net-space.pl (/10.175.215.175)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Wed, 18 Sep 2019 05:53:31 -0700
Date: Wed, 18 Sep 2019 14:53:27 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Prarit Bhargava <prarit@redhat.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] Fix bad test on GRUB_DISABLE_SUBMENU.
Message-ID: <20190918125327.icxk7ww4l3tolp3e@tomti.i.net-space.pl>
References: <20190917155210.4062-1-javierm@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190917155210.4062-1-javierm@redhat.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=9
 malwarescore=0
 phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=947
 adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.0.1-1908290000 definitions=main-1909180132
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9383
 signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
 priorityscore=1501 malwarescore=0
 suspectscore=9 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
 lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999 adultscore=0
 classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1908290000
 definitions=main-1909180132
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
X-List-Received-Date: Wed, 18 Sep 2019 12:54:17 -0000

On Tue, Sep 17, 2019 at 05:52:10PM +0200, Javier Martinez Canillas wrote:
> From: Prarit Bhargava <prarit@redhat.com>
>
> The file /etc/grub.d/10_linux does
>
> if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xy ]; then
>
> when it should do
>
> if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xtrue ]; then
>
> which results in submenus in /boot/grub2/grub.cfg when
> GRUB_DISABLE_SUBMENU="yes".
>
> Resolves: rhbz#1063414
>
> Signed-off-by: Prarit Bhargava <prarit@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  util/grub.d/10_linux.in | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/util/grub.d/10_linux.in b/util/grub.d/10_linux.in
> index 4532266be68..58defdbd83f 100644
> --- a/util/grub.d/10_linux.in
> +++ b/util/grub.d/10_linux.in
> @@ -261,7 +261,11 @@ while [ "x$list" != "x" ] ; do
>      fi
>    fi
>
> -  if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xy ]; then
> +  if [ "x${GRUB_DISABLE_SUBMENU}" = "xyes" ] || [ "x${GRUB_DISABLE_SUBMENU}" = "xy" ]; then
> +    GRUB_DISABLE_SUBMENU="true"
> +  fi
> +
> +  if [ "x$is_top_level" = xtrue ] && [ "x${GRUB_DISABLE_SUBMENU}" != xtrue ]; then
>      linux_entry "${OS}" "${version}" simple \
>      "${GRUB_CMDLINE_LINUX} ${GRUB_CMDLINE_LINUX_DEFAULT}"

Well, I understand the problem but I do not like the patch. Why do you
introduce "yes" and do not use "true"? Except GRUB_BUTTON_CMOS_ADDRESS,
which is wrong IMO, all variables accept only true/false. So, if you
want to add "yes" then do that for all. Otherwise you make only confusion.
And there are more files which has the same issue, e.g. util/grub.d/10_hurd.in

Daniel

