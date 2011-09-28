Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R8zWP-0001ks-6H
	for mharc-grub-devel@gnu.org; Wed, 28 Sep 2011 15:10:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R8zWN-0001km-2u
	for grub-devel@gnu.org; Wed, 28 Sep 2011 15:10:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R8zWM-0000dx-09
	for grub-devel@gnu.org; Wed, 28 Sep 2011 15:10:19 -0400
Received: from rcsinet15.oracle.com ([148.87.113.117]:63834)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1R8zWL-0000ds-JL
	for grub-devel@gnu.org; Wed, 28 Sep 2011 15:10:17 -0400
Received: from acsinet21.oracle.com (acsinet21.oracle.com [141.146.126.237])
	by rcsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	p8SJAElp007514
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 19:10:16 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	p8SJAEn2005920
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 19:10:14 GMT
Received: from abhmt117.oracle.com (abhmt117.oracle.com [141.146.116.69])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	p8SJA8CB003740
	for <grub-devel@gnu.org>; Wed, 28 Sep 2011 14:10:08 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 28 Sep 2011 12:10:08 -0700
Date: Wed, 28 Sep 2011 12:10:06 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Subject: Any documentation on the new network subsystem?
Message-ID: <alpine.GSO.2.00.1109281208340.101470@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsinet21.oracle.com [141.146.126.237]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090209.4E837118.00D6:SCFMA922111,ss=1,re=-4.000,fgs=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 1)
X-Received-From: 148.87.113.117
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
X-List-Received-Date: Wed, 28 Sep 2011 19:10:19 -0000

Hi,

   The instructions in the docs/grub2.texi are outdated after the integration 
of:


2011-06-24  Vladimir Serbinenko  <phcoder@gmail.com>
2011-06-24  Manoel Rebelo Abranches <mrabran@gmail.com>

         Network infrastructure.
         The ARP protocol was made by Paulo Pinatti <ppinatti@br.ibm.com>


  Are there any examples of how to use the new network stuff?

  Thanks,
  --S

