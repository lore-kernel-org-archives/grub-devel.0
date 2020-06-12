Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjpzu-00074v-Ql
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 16:09:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53554)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1jjpzu-00074p-1h
 for grub-devel@gnu.org; Fri, 12 Jun 2020 16:09:54 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:59394)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <konrad.wilk@oracle.com>)
 id 1jjpzr-0001EA-VW
 for grub-devel@gnu.org; Fri, 12 Jun 2020 16:09:53 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
 by userp2130.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 05CK2Qgf015539
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
 h=date : from : to :
 subject : message-id : references : mime-version : content-type :
 in-reply-to; s=corp-2020-01-29;
 bh=9xFG9p+2L9JpEW9rsnHWz+bIXP8mAn87l007Pub4lJc=;
 b=lpPV9+YNqKN/6x+NEzFMvMGMayiwYuVG80e7GaNpzVwjgZeK69bx7d/jxEKVVm0cweFR
 51LTLB7nRjmSzt/EY46/oj6wxxUdMYhv6d0QR6HWMnZG++5MuBLtU3IcYjlIn+3yQhiK
 cegnxYPVp+0a5g3LAfobIchF73iu2mxziN7e7B5l9AzznTt6YXBJg1RizEfWzPkxdh3j
 Nru4FZXUE5laQrxPbN4HpD4fP3a+6xf/FlybrOdCXv89A486WxZP5dbx4Ju67vvLO8hB
 K7u8nCEXgVvARO/V9icVfYU9VXOMZ7TY/Jofi4i35xgF9zAWWETHiNZaASBfjUdFibel Og== 
Received: from userp3030.oracle.com (userp3030.oracle.com [156.151.31.80])
 by userp2130.oracle.com with ESMTP id 31g2jrpsmg-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL)
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:09:47 +0000
Received: from pps.filterd (userp3030.oracle.com [127.0.0.1])
 by userp3030.oracle.com (8.16.0.42/8.16.0.42) with SMTP id 05CK73DL120917
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:07:46 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
 by userp3030.oracle.com with ESMTP id 31mgf9g2x4-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:07:46 +0000
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
 by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id 05CK7KQF024134
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 20:07:20 GMT
Received: from char.us.oracle.com (/10.152.32.25)
 by default (Oracle Beehive Gateway v4.0)
 with ESMTP ; Fri, 12 Jun 2020 13:07:20 -0700
Received: by char.us.oracle.com (Postfix, from userid 1000)
 id D39136A0100; Fri, 12 Jun 2020 16:08:02 -0400 (EDT)
Date: Fri, 12 Jun 2020 16:08:02 -0400
From: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH 0/3] cmdline fixes for acpi_osi
Message-ID: <20200612200802.GA14886@char.us.oracle.com>
References: <CAEaD8JN9uwLXd0aogeDJNVDMy1W7zeNdX7m+qAoaRyJAKtBxRA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JN9uwLXd0aogeDJNVDMy1W7zeNdX7m+qAoaRyJAKtBxRA@mail.gmail.com>
User-Agent: Mutt/1.9.1 (2017-09-22)
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9650
 signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 malwarescore=0
 mlxlogscore=967
 spamscore=0 mlxscore=0 adultscore=0 suspectscore=0 phishscore=0
 bulkscore=0 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2004280000 definitions=main-2006120145
X-Proofpoint-Virus-Version: vendor=nai engine=6000 definitions=9650
 signatures=668680
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 adultscore=0
 impostorscore=0
 cotscore=-2147483648 priorityscore=1501 spamscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 mlxlogscore=999 malwarescore=0 mlxscore=0
 phishscore=0 clxscore=1011 classifier=spam adjust=0 reason=mlx scancount=1
 engine=8.12.0-2004280000 definitions=main-2006120145
Received-SPF: pass client-ip=156.151.31.86;
 envelope-from=konrad.wilk@oracle.com; helo=userp2130.oracle.com
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/06/12 16:09:47
X-ACL-Warn: Detected OS   = Linux 3.1-3.10 [fuzzy]
X-Spam_score_int: -63
X-Spam_score: -6.4
X-Spam_bar: ------
X-Spam_report: (-6.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H2=-1, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, UNPARSEABLE_RELAY=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Fri, 12 Jun 2020 20:09:54 -0000

On Fri, Jun 12, 2020 at 05:12:42PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> This patch series introduces an escaping of spaces that is compatible
> with linux parameter parsing. Also it adds some needed tests for this
> part of code

For easy review could you please in the future send it using git-send-email?

Thanks!

