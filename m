Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJnny-0001Fc-0M
	for mharc-grub-devel@gnu.org; Wed, 11 Sep 2013 13:02:14 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45721)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VJnnq-0001F2-Jh
	for grub-devel@gnu.org; Wed, 11 Sep 2013 13:02:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VJnnk-0001iU-SJ
	for grub-devel@gnu.org; Wed, 11 Sep 2013 13:02:06 -0400
Received: from userp1040.oracle.com ([156.151.31.81]:31253)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1VJnnk-0001iM-JR
	for grub-devel@gnu.org; Wed, 11 Sep 2013 13:02:00 -0400
Received: from ucsinet22.oracle.com (ucsinet22.oracle.com [156.151.31.94])
	by userp1040.oracle.com (Sentrion-MTA-4.3.1/Sentrion-MTA-4.3.1) with
	ESMTP id r8BH1xUR013765
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 11 Sep 2013 17:01:59 GMT
Received: from userz7022.oracle.com (userz7022.oracle.com [156.151.31.86])
	by ucsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r8BH1wT0009934
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 11 Sep 2013 17:01:59 GMT
Received: from abhmt112.oracle.com (abhmt112.oracle.com [141.146.116.64])
	by userz7022.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	r8BH1w73009923
	for <grub-devel@gnu.org>; Wed, 11 Sep 2013 17:01:58 GMT
Received: from [10.74.125.123] (/166.137.184.242)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 11 Sep 2013 10:01:58 -0700
Subject: Re: calculation overflow in grub_mm_init_region (patch)
References: <20130829172603.GP18151@rocoto.smurfnet.nu>
	<20130910121333.GA2737@rocoto.smurfnet.nu>
	<alpine.GSO.2.00.1309101446090.2013@oretfbsg>
	<CAF7UmSzfqid8+WdVwNoYNX=xgph8=JSQ1VK+pGc91ykRCc=kaw@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (10B350)
In-Reply-To: <CAF7UmSzfqid8+WdVwNoYNX=xgph8=JSQ1VK+pGc91ykRCc=kaw@mail.gmail.com>
Message-Id: <C0CAEE4E-EFBD-4DDB-86A5-F0CE614AC146@oracle.com>
Date: Wed, 11 Sep 2013 10:01:55 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (1.0)
X-Source-IP: ucsinet22.oracle.com [156.151.31.94]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Wed, 11 Sep 2013 17:02:12 -0000



On Sep 10, 2013, at 3:36 PM, Leif Lindholm <leif.lindholm@linaro.org> wrote:

> On 10 September 2013 22:46, Seth Goldberg <seth.goldberg@oracle.com> wrote:
>>  Why would region_end be zero?  That sounds like an invalid value.
> 
> Because when a heap region sits at the top of RAM, region base +
> region size == 0.

  So, an overflow.  Ugh.  Reserving the last 4k would be fine, too, yes.

  --S


> 
> /
>    Leif
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

