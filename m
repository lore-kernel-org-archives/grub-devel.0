Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QHkGg-00005F-BC
	for mharc-grub-devel@gnu.org; Wed, 04 May 2011 18:10:02 -0400
Received: from eggs.gnu.org ([140.186.70.92]:53483)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aravind_s_873@yahoo.com>) id 1QHkGd-00004q-Qa
	for grub-devel@gnu.org; Wed, 04 May 2011 18:10:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aravind_s_873@yahoo.com>) id 1QHkGd-00016T-04
	for grub-devel@gnu.org; Wed, 04 May 2011 18:09:59 -0400
Received: from nm30-vm1.bullet.mail.ne1.yahoo.com ([98.138.90.46]:28205)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <aravind_s_873@yahoo.com>) id 1QHkGc-00016L-QL
	for grub-devel@gnu.org; Wed, 04 May 2011 18:09:58 -0400
Received: from [98.138.90.56] by nm30.bullet.mail.ne1.yahoo.com with NNFMP;
	04 May 2011 22:09:57 -0000
Received: from [98.138.89.251] by tm9.bullet.mail.ne1.yahoo.com with NNFMP;
	04 May 2011 22:09:57 -0000
Received: from [127.0.0.1] by omp1043.mail.ne1.yahoo.com with NNFMP;
	04 May 2011 22:09:57 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 406561.2379.bm@omp1043.mail.ne1.yahoo.com
Received: (qmail 21581 invoked by uid 60001); 4 May 2011 22:09:57 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1304546997; bh=ZOQGhLObzB+PtZ8dHzDteyP7UYlxOBmCU4lol2Fk+sM=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type;
	b=238ztVlgPp5G5Yai5PXwz2QTUUgYR3lU7lZmbmGFky95BKduMyC4y1xRI3HHdMBj0rdfs2JHoIKVchAJHoEsT0AQtsl1euK2u6tiLouZR+ViqhQ1yLV87orP7xtuTb1q3ve+PQWG0k0e0YdYSFPQUqE+UuDdAgBMVEPmHO1blnw=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type;
	b=Sm8s1wAVhqyHyOUMLMqDULh8qK1C6zkboOR9ztbZsaES/4EFf3kOw61wZNzh0aXXyZNoolQRqsfbS/vehsUdzt39tO8qJZ0rAH3J89PjSlYCKZDZNfahHv5TXyyv+O8j2ugioyRYxqlb/54YTOO+18iWj+0FgJNe1FZE4u4GAU8=;
Message-ID: <330565.20832.qm@web120015.mail.ne1.yahoo.com>
X-YMail-OSG: 37Tuq4gVM1nUq8PG0qXxNGu5BghdcssilyRyf_PmKi1wyio
	30ZpjWoKOuYOEoXroSne0alC.6OJZov.oh49m8Cd.nnqsZMIBIGPoNP6sR3C
	anOcFoXsh_t0sE_0Yyv0CS3AN38CaehvEahldFpFVzty96jREZHGZ4mEl2WG
	jk0knx0w7d.T6tTGpIZIRR7UwExgyuZ25zECNS1_GFQ91X9WBqsWbNEnn77a
	Y_7FiiqH3797ouB70uj7C6ae_nl8_MSREqSJ21_G3JYlJe8LnzU_Kn1B_aiv
	2FXqiLChR_G8I.SSFujEJXwOGsuli4oECBCFyWkUv4wu0EFkAczPXl8Mo8At
	m_v0sgi61EBju_pXt1Idlw9m8zT1Z3l5GoEcFcJOpwyQWpkVrZZqIbQ--
Received: from [128.107.239.233] by web120015.mail.ne1.yahoo.com via HTTP;
	Wed, 04 May 2011 15:09:57 PDT
X-Mailer: YahooMailWebService/0.8.110.299900
Date: Wed, 4 May 2011 15:09:57 -0700 (PDT)
From: Aravind Srinivasan <aravind_s_873@yahoo.com>
Subject: How to UEFI PXE boot with Grub2 ?
To: The development of GNU GRUB <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/alternative; boundary="0-450655278-1304546997=:20832"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.138.90.46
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
X-List-Received-Date: Wed, 04 May 2011 22:10:00 -0000

--0-450655278-1304546997=:20832
Content-Type: text/plain; charset=us-ascii

Hi,

I am trying to boot using UEFI PXE. Grub2 is built as an EFI image. UEFI PXE stack is able to download Grub2 image from the tftp server, but the Grub2 itself doesnt seem to be able to find the config file (which is on the tftp server in the same directory). I couldnt find any documentation related to this. Appreciate any pointers on this.

Thanks,
Aravind

--0-450655278-1304546997=:20832
Content-Type: text/html; charset=us-ascii

<html><body><div style="color:#000; background-color:#fff; font-family:tahoma, new york, times, serif;font-size:10pt"><div>Hi,</div><div><br></div><div>I am trying to boot using UEFI PXE. Grub2 is built as an EFI image. UEFI PXE stack is able to download Grub2 image from the tftp server, but the Grub2 itself doesnt seem to be able to find the config file (which is on the tftp server in the same directory). I couldnt find any documentation related to this. Appreciate any pointers on this.</div><div><br></div><div>Thanks,</div><div>Aravind</div><div><br></div></div></body></html>
--0-450655278-1304546997=:20832--

