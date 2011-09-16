Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R4c4K-0003G4-GD
	for mharc-grub-devel@gnu.org; Fri, 16 Sep 2011 13:19:16 -0400
Received: from eggs.gnu.org ([140.186.70.92]:37978)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R4c4H-0003FI-JU
	for grub-devel@gnu.org; Fri, 16 Sep 2011 13:19:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R4c4G-0003wD-Dt
	for grub-devel@gnu.org; Fri, 16 Sep 2011 13:19:13 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:31919)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R4c4G-0003vz-86
	for grub-devel@gnu.org; Fri, 16 Sep 2011 13:19:12 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p8GHJ7wE021463
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 16 Sep 2011 17:19:09 GMT
Received: from acsmt356.oracle.com (acsmt356.oracle.com [141.146.40.156])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p8GHJ6CO014745
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Fri, 16 Sep 2011 17:19:07 GMT
Received: from abhmt116.oracle.com (abhmt116.oracle.com [141.146.116.68])
	by acsmt356.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p8GHJ1fs013737
	for <grub-devel@gnu.org>; Fri, 16 Sep 2011 12:19:01 -0500
Received: from [10.0.97.109] (/166.205.137.203)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 16 Sep 2011 10:19:01 -0700
Subject: Re: Add prefix option to grub-mkconfig
References: <CAH0pPxS_TrN0PFjJtAOHitkhFGD6PtPZVu0zz77PqYdJHCjbxw@mail.gmail.com>
	<CAH0pPxREeV0D7xLsr6vBeonTjVNwkPo2gzLgi=GPeQfOYxt1_w@mail.gmail.com>
From: Seth Goldberg <seth.goldberg@oracle.com>
Content-Type: text/plain;
	charset=us-ascii
X-Mailer: iPhone Mail (8J2)
In-Reply-To: <CAH0pPxREeV0D7xLsr6vBeonTjVNwkPo2gzLgi=GPeQfOYxt1_w@mail.gmail.com>
Message-Id: <06BA8EFF-5E14-4F44-A92C-9AA320C70A0E@oracle.com>
Date: Fri, 16 Sep 2011 10:18:54 -0700
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Transfer-Encoding: 7bit
Mime-Version: 1.0 (iPhone Mail 8J2)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A020205.4E73850D.00C9:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 141.146.126.227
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
X-List-Received-Date: Fri, 16 Sep 2011 17:19:14 -0000

Looks good and is a desirable feature IMHO :).

On Sep 15, 2011, at 11:17 PM, "KESHAV P.R." <skodabenz@gmail.com> wrote:

> On Mon, Aug 22, 2011 at 23:32, KESHAV P.R. <skodabenz@gmail.com> wrote:
>> Hi,
>>     I made a small change to grub-mkconfig.in script to add
>> GRUB_PREFIX option as an argument so that a single grub-mkconfig can
>> be used to generate grub.cfg for both /boot/grub (with bios video
>> modules being loaded) and /boot/efi/efi/grub (uefi video modules
>> loaded in the config). Please review and apply it. Thanks in advance.
>> 
>> Regards.
>> 
>> Keshav
>> 
>> PS: Patch attached.
>> 
> 
> Bump...
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

