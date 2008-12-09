Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LAByO-0005KR-24
	for mharc-grub-devel@gnu.org; Tue, 09 Dec 2008 18:26:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LAByL-0005K7-MX
	for grub-devel@gnu.org; Tue, 09 Dec 2008 18:26:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LAByI-0005Jn-89
	for grub-devel@gnu.org; Tue, 09 Dec 2008 18:26:33 -0500
Received: from [199.232.76.173] (port=33684 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LAByI-0005Jk-2O
	for grub-devel@gnu.org; Tue, 09 Dec 2008 18:26:30 -0500
Received: from web42107.mail.mud.yahoo.com ([209.191.86.240]:21543)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <mr_hyro@yahoo.com>) id 1LAByH-0005it-Mp
	for grub-devel@gnu.org; Tue, 09 Dec 2008 18:26:29 -0500
Received: (qmail 99846 invoked by uid 60001); 9 Dec 2008 23:26:28 -0000
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type:Message-ID;
	b=pkhJSpqwANbG/CgLQRl+HF64k4hq5yX32TrSjsA/nsRdOvrLT6mUyuDZ035FdgIRSqGyw8L5/GexkCeFC/IRYia4FqVgAdkBsM7zI9r9LRZNcOCp7OUvk1jHSjMILPktHNF0m1laGCpR3cZYksePyF5dkClvwWejiwtzVrHIdAU=;
X-YMail-OSG: vm58TY4VM1lCoPbBCLqCy3_mpQp8152JYQDqkXZU8KHxekzbfp.7JdEAt6ylx.m4NmhqftG9hBbFxH0n2X6teW2MiR1voDCUzLw5VOHgEYNLRhUtK8_RgM0bcPcPfa.NVUZ8aPPG0cD27wPui3dQpX_MBvSUrOalIxtR47en
Received: from [75.147.75.137] by web42107.mail.mud.yahoo.com via HTTP;
	Tue, 09 Dec 2008 15:26:28 PST
X-Mailer: YahooMailWebService/0.7.260.1
Date: Tue, 9 Dec 2008 15:26:28 -0800 (PST)
From: Andrey Shuvikov <mr_hyro@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Message-ID: <349559.99333.qm@web42107.mail.mud.yahoo.com>
X-detected-operating-system: by monty-python.gnu.org: FreeBSD 6.x (1)
Subject: stat for FreeBSD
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
X-List-Received-Date: Tue, 09 Dec 2008 23:26:34 -0000

Hello,

I tried to compile Grub2 under FreeBSD, it compiles but doesn't work (grub-setup). The problem seems to be in the stat() call, which is used to determine disk size. The call returns 0 for st_size, and grub-setup complains for "Read out of range". Is it a known issue? Is there a way to use Grub2 under FreeBSD?

Thank you,
Andrey


      


