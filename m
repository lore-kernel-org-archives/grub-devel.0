Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxsAk-0002zM-Vs
	for mharc-grub-devel@gnu.org; Tue, 13 Oct 2009 20:56:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxsAj-0002z8-FW
	for grub-devel@gnu.org; Tue, 13 Oct 2009 20:56:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxsAe-0002xa-0K
	for grub-devel@gnu.org; Tue, 13 Oct 2009 20:56:56 -0400
Received: from [199.232.76.173] (port=57674 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxsAd-0002xU-R9
	for grub-devel@gnu.org; Tue, 13 Oct 2009 20:56:51 -0400
Received: from sca-es-mail-2.sun.com ([192.18.43.133]:55878)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <Seth.Goldberg@Sun.COM>) id 1MxsAd-0004q8-9Q
	for grub-devel@gnu.org; Tue, 13 Oct 2009 20:56:51 -0400
Received: from fe-sfbay-09.sun.com ([192.18.43.129])
	by sca-es-mail-2.sun.com (8.13.7+Sun/8.12.9) with ESMTP id
	n9E0umaa029169
	for <grub-devel@gnu.org>; Tue, 13 Oct 2009 17:56:49 -0700 (PDT)
MIME-version: 1.0
Content-transfer-encoding: 7BIT
Content-type: TEXT/PLAIN; CHARSET=US-ASCII; format=flowed
Received: from conversion-daemon.fe-sfbay-09.sun.com by fe-sfbay-09.sun.com
	(Sun Java(tm) System Messaging Server 7u2-7.04 64bit (built Jul 2
	2009))
	id <0KRH00900BSRLY00@fe-sfbay-09.sun.com> for grub-devel@gnu.org; Tue,
	13 Oct 2009 17:56:48 -0700 (PDT)
Received: from kasha ([unknown] [10.1.48.74])
	by fe-sfbay-09.sun.com (Sun Java(tm) System Messaging Server 7u2-7.04
	64bit (built Jul 2 2009)) with ESMTPSA id
	<0KRH00LO0BYOLG40@fe-sfbay-09.sun.com> for
	grub-devel@gnu.org; Tue, 13 Oct 2009 17:56:48 -0700 (PDT)
Date: Tue, 13 Oct 2009 17:53:39 -0700 (PDT)
From: Seth Goldberg <Seth.Goldberg@Sun.COM>
Sender: Seth.Goldberg@Sun.COM
X-X-Sender: sethg@"bergsoft.West.Sun.COM."
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-id: <alpine.GSO.2.00.0910131751120.10234@oretfbsg.Jrfg.Fha.PBZ>
User-Agent: Alpine 2.00 (GSO 1167 2008-08-23)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Customizable fs.lst order
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 14 Oct 2009 00:56:57 -0000

Hi,

   In thinking of optimizing the number of disk operations for various 
operating systems deploying grub, the order of filesystems came up as a simple 
way to reduce the amount of processing.  If, for example, GRUB2 is deployed on 
Solaris, and the main use-case is to boot Solaris, there there are really only 
2 filesystems involed -- either UFS (via the ufs1 module) or ZFS.  Currently, 
the fs.lst is sorted alphabetically, so those two filesystems would be the 
last to be probed, wasting time.  Besides hand-editing the filesystem order, 
are there any plans to include an override or setting for "preferred" 
filesystems in a particular GRUB2 deployment?

  --S


