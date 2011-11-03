Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RLoAt-0007Tt-2V
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2011 23:41:07 -0400
Received: from eggs.gnu.org ([140.186.70.92]:48157)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RLoAq-0007RZ-A0
	for grub-devel@gnu.org; Wed, 02 Nov 2011 23:41:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RLoAn-0007ox-QR
	for grub-devel@gnu.org; Wed, 02 Nov 2011 23:41:04 -0400
Received: from acsinet15.oracle.com ([141.146.126.227]:26114)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <seth.goldberg@oracle.com>) id 1RLoAn-0007oF-Lb
	for grub-devel@gnu.org; Wed, 02 Nov 2011 23:41:01 -0400
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by acsinet15.oracle.com (Switch-3.4.4/Switch-3.4.4) with ESMTP id
	pA33evY2012053
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 3 Nov 2011 03:40:57 GMT
Received: from acsmt357.oracle.com (acsmt357.oracle.com [141.146.40.157])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	pA33euS6018162
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 3 Nov 2011 03:40:56 GMT
Received: from abhmt111.oracle.com (abhmt111.oracle.com [141.146.116.63])
	by acsmt357.oracle.com (8.12.11.20060308/8.12.11) with ESMTP id
	pA33epex004896
	for <grub-devel@gnu.org>; Wed, 2 Nov 2011 22:40:51 -0500
Received: from bergsoft (/10.132.136.136)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 02 Nov 2011 20:40:50 -0700
Date: Wed, 2 Nov 2011 20:39:44 -0700 (PDT)
From: Seth Goldberg <seth.goldberg@oracle.com>
X-X-Sender: sethg@bergsoft
To: grub-devel@gnu.org
Subject: regexp should be a (weak, at least) dep of normal
Message-ID: <alpine.GSO.2.00.1111022037390.2375@oretfbsg>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; format=flowed; charset=US-ASCII
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-Auth-Type: Internal IP
X-CT-RefId: str=0001.0A090205.4EB20D49.00B6,ss=1,re=0.000,fgs=0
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
X-List-Received-Date: Thu, 03 Nov 2011 03:41:05 -0000

Hi there,

   On #irc, there was a discussion about why globbing wasn't working when using 
normal in a rescue image and the underlying cause was that the regexp module 
wasn't loaded.  I think it would be a good idea to either make regexp an 
explicit (so it's reflected in the modules.lst) or weak dependency (normal 
does a mod_load of regexp) so that users aren't baffled by the missing 
globbing functionality.  Any comments?

  --S

