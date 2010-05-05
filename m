Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O9jhb-0001X7-AG
	for mharc-grub-devel@gnu.org; Wed, 05 May 2010 14:52:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O9jhY-0001VT-Nl
	for grub-devel@gnu.org; Wed, 05 May 2010 14:52:08 -0400
Received: from [140.186.70.92] (port=43185 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O9j4V-0005iM-FZ
	for grub-devel@gnu.org; Wed, 05 May 2010 14:11:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O9iwO-0006Vk-Pr
	for grub-devel@gnu.org; Wed, 05 May 2010 14:03:27 -0400
Received: from rcsinet10.oracle.com ([148.87.113.121]:53974)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <seth.goldberg@oracle.com>) id 1O9iwO-0006VD-Ev
	for grub-devel@gnu.org; Wed, 05 May 2010 14:03:24 -0400
Received: from rcsinet15.oracle.com (rcsinet15.oracle.com [148.87.113.117])
	by rcsinet10.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o45I3JIV003571
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 5 May 2010 18:03:20 GMT
Received: from acsmt353.oracle.com (acsmt353.oracle.com [141.146.40.153])
	by rcsinet15.oracle.com (Switch-3.4.2/Switch-3.4.1) with ESMTP id
	o44MCYPa012839 for <grub-devel@gnu.org>; Wed, 5 May 2010 18:03:18 GMT
Received: from abhmt001.oracle.com by acsmt354.oracle.com
	with ESMTP id 239847261273082500; Wed, 05 May 2010 11:01:40 -0700
Received: from kasha (/10.1.48.74) by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 05 May 2010 11:01:38 -0700
Date: Wed, 5 May 2010 11:01:16 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft.local
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <g2pd019d53c1005050341q742954dl191748df5e6203ea@mail.gmail.com>
Message-ID: <alpine.GSO.2.00.1005051100400.101373@oretfbsg.ybpny>
References: <g2pd019d53c1005050341q742954dl191748df5e6203ea@mail.gmail.com>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
X-Auth-Type: Internal IP
X-Source-IP: rcsinet15.oracle.com [148.87.113.117]
X-CT-RefId: str=0001.0A090204.4BE1B2E9.0027:SCFMA4539811,ss=1,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] break command support
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 05 May 2010 18:52:09 -0000

Hi,

   According to the bash manpage if [n] is larger than the # of enclosing 
loops, all loops are exited -- the patch you posted prints an error message. 
I'd prefer the bash behvior, if that's OK.

  --S

Quoting BVK Chaitanya, who wrote the following on Wed, 5 May 2010:

> Hi,
>
>
> Attached patch adds "break [n]" command support to GRUB script.  This
> needs to be applied on top of func-params patch.
>
>
> -- 
> bvk.chaitanya
>


