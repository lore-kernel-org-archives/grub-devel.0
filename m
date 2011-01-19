Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PfRGx-0002ON-L3
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2011 01:11:59 -0500
Received: from [140.186.70.92] (port=50552 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PfRGu-0002N4-6k
	for grub-devel@gnu.org; Wed, 19 Jan 2011 01:11:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <crockabiscuit@yahoo.com>) id 1PfRGs-0007n7-TT
	for grub-devel@gnu.org; Wed, 19 Jan 2011 01:11:56 -0500
Received: from web120315.mail.ne1.yahoo.com ([98.138.85.202]:29235)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <crockabiscuit@yahoo.com>) id 1PfRGs-0007my-MY
	for grub-devel@gnu.org; Wed, 19 Jan 2011 01:11:54 -0500
Received: (qmail 12328 invoked by uid 60001); 19 Jan 2011 06:11:54 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1295417513; bh=kg9zn6k6DCLRe57oGMmDO1iJiuI1eeJf1TkJR6F0wPk=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=oLmnbUu6flHq1rtL3AKu8mVW+Zpd52dAsIfubMco70NbGlLEtSAR2E1p1K8Mii6iDlI9j03SS1cSn9swAJBr4euBV4aACkt+7pWUDmlJ21P0l4oVo8yEVzYo8fp6DNDCE2H1Wq3d9TziGvCTnNfgQjhe8VfiIQAkJjf3h1YcEVk=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:References:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=fwZra2GJMWMONq9uCo98ishyV3u7vDvuvGmJ6PMi/7BNaDMS89Wn5pggINTs+p9j65Fcg72/IkungLJ8iuAB7FS0foiDe1W5FAf+SEwVPSmfbvbq2eLLDvnnb9SnCb06tcc2SGsmoPYRE1oWolVQlzWXdQ0U3GAgKBzy2PilfZ4=;
Message-ID: <979742.10593.qm@web120315.mail.ne1.yahoo.com>
X-YMail-OSG: WjzEPPsVM1nJl1EN6EyYbnBch3z.n59CWqybrwMGewKNyol
	mzG5nx7Hvv2Q5vdMRucokp_HUdY4HIazfjbOm62020mF1AjdMXr_zACe4BVx
	d9rChaeOBOIVgStvbXP2VDzyNSodSo86YFy.5iNzjjwwrRKNs58y4rL4XnIE
	.oqdgjRJvMyjDoCYEE51UgB6pTk9QSIdJ6d0isfWD3UGiLSD.IiHydU8wwUu
	9o1Mq_IxOhnp1IdUL3A--
Received: from [180.68.85.212] by web120315.mail.ne1.yahoo.com via HTTP;
	Tue, 18 Jan 2011 22:11:53 PST
X-Mailer: YahooMailRC/555 YahooMailWebService/0.8.107.285259
References: <691276.5747.qm@web120307.mail.ne1.yahoo.com>
Date: Tue, 18 Jan 2011 22:11:53 -0800 (PST)
From: crocket <crockabiscuit@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <691276.5747.qm@web120307.mail.ne1.yahoo.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: Re: Is grub2 capable of displaying truetype fonts?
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
X-List-Received-Date: Wed, 19 Jan 2011 06:11:57 -0000

I remember I saw a patch that enables drawing truetype fonts on grub2, but I 
don't remember where it is now.
I guess it hasn't been merged or become popular.

----- Original Message ----
From: crocket <crockabiscuit@yahoo.com>
To: grub-devel@gnu.org
Sent: Wed, January 12, 2011 11:49:59 PM
Subject: Is grub2 capable of displaying truetype fonts?

I wonder if it is possible now.



      

