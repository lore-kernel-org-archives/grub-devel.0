Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vv8Sh-0000a6-0X
	for mharc-grub-devel@gnu.org; Mon, 23 Dec 2013 11:34:35 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47227)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1Vv8SX-0000Xn-7e
	for grub-devel@gnu.org; Mon, 23 Dec 2013 11:34:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1Vv8SQ-0000c7-1H
	for grub-devel@gnu.org; Mon, 23 Dec 2013 11:34:25 -0500
Received: from e7.ny.us.ibm.com ([32.97.182.137]:40915)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1Vv8SP-0000bh-Rw
	for grub-devel@gnu.org; Mon, 23 Dec 2013 11:34:17 -0500
Received: from /spool/local
	by e7.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Mon, 23 Dec 2013 11:34:14 -0500
Received: from d01dlp01.pok.ibm.com (9.56.250.166)
	by e7.ny.us.ibm.com (192.168.1.107) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Mon, 23 Dec 2013 11:34:13 -0500
Received: from b01cxnp23033.gho.pok.ibm.com (b01cxnp23033.gho.pok.ibm.com
	[9.57.198.28])
	by d01dlp01.pok.ibm.com (Postfix) with ESMTP id C1F9338C804A
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 11:34:10 -0500 (EST)
Received: from d01av04.pok.ibm.com (d01av04.pok.ibm.com [9.56.224.64])
	by b01cxnp23033.gho.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	rBNGYCI37733584
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 16:34:12 GMT
Received: from d01av04.pok.ibm.com (localhost [127.0.0.1])
	by d01av04.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	rBNGYCDe031578
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 11:34:12 -0500
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av04.pok.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	rBNGYC1E031554
	for <grub-devel@gnu.org>; Mon, 23 Dec 2013 11:34:12 -0500
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 9CD8D1600002; Mon, 23 Dec 2013 11:34:10 -0500 (EST)
Received: from 9.8.12.187 ([9.8.12.187]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Mon, 23 Dec 2013 11:34:10 -0500
Date: Mon, 23 Dec 2013 11:34:10 -0500
Message-ID: <20131223113410.Horde.LfYohJir309SuGYCUmW1mHA@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: Request a freeze exception for vlantag feature
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
MIME-Version: 1.0
Content-Disposition: inline
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13122316-5806-0000-0000-000023BA661F
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.137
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
X-List-Received-Date: Mon, 23 Dec 2013 16:34:32 -0000

Hello everyone,

With the consent of Vladimir Serbinenko, I committed three patches in  
the next branch. Those patches add support for virtual LAN (VLAN)  
tagging. VLAN tagging allows multiple VLANs in a bridged network to  
share the same physical network link but maintain isolation:

http://en.wikipedia.org/wiki/IEEE_802.1Q

http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=11454e94ea8e78317b9c9ab22855e26890880745
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=8ff3c31f6d59ca758b3bc0020e5140dcc937edd6
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=af768f8d4166aae41bbac8575fca7c65a319bfdb


I come here to ask for an freeze exception so it can be also in master  
and in 2.02 release.

Thanks in advance,
--
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


