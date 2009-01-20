Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LPJDr-00029H-A1
	for mharc-grub-devel@gnu.org; Tue, 20 Jan 2009 11:13:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LPJDo-00028v-Up
	for grub-devel@gnu.org; Tue, 20 Jan 2009 11:13:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LPJDm-00028j-FQ
	for grub-devel@gnu.org; Tue, 20 Jan 2009 11:12:59 -0500
Received: from [199.232.76.173] (port=53479 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LPJDm-00028g-9R
	for grub-devel@gnu.org; Tue, 20 Jan 2009 11:12:58 -0500
Received: from ti-out-0910.google.com ([209.85.142.187]:8817)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1LPJDl-0003xF-SY
	for grub-devel@gnu.org; Tue, 20 Jan 2009 11:12:58 -0500
Received: by ti-out-0910.google.com with SMTP id u5so2583861tia.10
	for <grub-devel@gnu.org>; Tue, 20 Jan 2009 08:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:from:reply-to:to:subject:date
	:user-agent:mime-version:content-type:content-transfer-encoding
	:content-disposition:message-id;
	bh=YcWjL0XE9zsDZ7H9oWgk7Bt/G3X68nGvs3rHCS3IqBU=;
	b=OlwRaE/xNPxuY05CRWgc+cCUIekfT8nkCfppiDWUqrBKQ/Y0AL2bYuldAOQt3wt2sA
	1DExkSqSW6wzL6QehDJMSWkd5axPyZ2bvPWWSOl7rpwJY6rijsf82J6U+rb58qEXyuEX
	MzgZijOCeVGjKUacPr53Tzh6SphXJmJg51+x0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=from:reply-to:to:subject:date:user-agent:mime-version:content-type
	:content-transfer-encoding:content-disposition:message-id;
	b=EDAhVtK4JDF0ZgYOkZ/nQf9yGsL4WfZSaLh9qJhLvmTmY3Lqfg2QoDS/jUH3LCuITZ
	v9X9MjTW0PsHqXpGQHWdYDHsmRF6F4KYdEbxmgFDRrgZ1ytovStY7dXYwchDbXlJ36AC
	Db8ogt6ASlRSWur7JLSL86BqBD9eyzqGzb1qI=
Received: by 10.110.41.20 with SMTP id o20mr10284967tio.26.1232467975708;
	Tue, 20 Jan 2009 08:12:55 -0800 (PST)
Received: from debian ([116.193.137.130])
	by mx.google.com with ESMTPS id a4sm1621431tib.27.2009.01.20.08.12.53
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 20 Jan 2009 08:12:54 -0800 (PST)
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Tue, 20 Jan 2009 21:42:12 +0530
User-Agent: KMail/1.9.9
MIME-Version: 1.0
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200901202142.12825.bakshi12@gmail.com>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: present stage of grub2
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
X-List-Received-Date: Tue, 20 Jan 2009 16:13:01 -0000

Dear all,

What is the present stage of grub2 ? can it be used now to get all the fancy 
screen etc ? I have seen the ubuntu is using the grub2 excellently ? IS it 
possible to get the same in debian lenny with out any patch ? kindly 
enlighten me and please suggest me where can I get in depth documentation om 
grub2.

with best wishes


