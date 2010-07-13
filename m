Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OYUmC-0007OT-C4
	for mharc-grub-devel@gnu.org; Mon, 12 Jul 2010 21:59:16 -0400
Received: from [140.186.70.92] (port=55968 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OYUm9-0007Nh-Ja
	for grub-devel@gnu.org; Mon, 12 Jul 2010 21:59:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jason_michael_butler@yahoo.com>) id 1OYUm7-0002aS-Pa
	for grub-devel@gnu.org; Mon, 12 Jul 2010 21:59:13 -0400
Received: from web57411.mail.re1.yahoo.com ([66.196.100.63]:47643)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <jason_michael_butler@yahoo.com>) id 1OYUm7-0002aF-MJ
	for grub-devel@gnu.org; Mon, 12 Jul 2010 21:59:11 -0400
Received: (qmail 36910 invoked by uid 60001); 13 Jul 2010 01:59:10 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1278986350; bh=njCSozVUQJPp5N5oYXatpGaL/jxZctWaoYnmcUt0PYM=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=Bx+ETUKIZzfhKPW2WbqFmQ4CSX/hEX1T3udGe97Tib4eWV7zT5UpLYwiKvv6MZOpO3yG0QFIxd7JZ50yMYKN2q5Y2skSKQLjKEdgV6Cl0NZFbEQcVNtjJ3AQVYDNWvqqXPL2bkSXMG8wv0pl44yFXzlsvq8QfdpveUrtSUWwXTU=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:In-Reply-To:MIME-Version:Content-Type;
	b=WACYkZ8XpwzDbj7OqcjmpeYuRRoLE/C1a1ivlwscPpyKz1l8wHp3sHHb18yT2TYC628EHBQ4K9VHpobhzCvARHK72zF3btegqQ+7n6NX20C6CHbXkDycpBeBeP1RIPHpt8EQOL92PtNykVe0lUsyv84YuzDCcBnjR6z8CYgxI+Y=;
Message-ID: <868802.35222.qm@web57411.mail.re1.yahoo.com>
X-YMail-OSG: b1cstt4VM1kzLC13hpf5OkW5VmCh2TRUNT96vepsmT5U6n3
	7i7TseHGcuK151i6saZW3jSlFXNWEwYPArkIKQ0FHV.18KO7JAd5bQ54C3_e
	IgOHDAphR38fcFy4i07SvOBe8DVmhN8ZFXN0oEE_zOIrEg_ZdtLw3TP7qJXX
	fN5YaUozxv7suRE3g2G1idRmN69IAQ.jS8lOgil0xs2xlAdI6gXEwSLVB8SZ
	SDPkqCqYSINaLKdfjp9qlDGa4HLITwCbwaFsO22DA4LdGtbnkjzGaVndo0Fr
	wqzmVI56TEaW_v4Y_Lw--
Received: from [206.248.156.194] by web57411.mail.re1.yahoo.com via HTTP;
	Mon, 12 Jul 2010 18:59:10 PDT
X-Mailer: YahooMailClassic/11.2.4 YahooMailWebService/0.8.104.276605
Date: Mon, 12 Jul 2010 18:59:10 -0700 (PDT)
From: Jason Butler <jason_michael_butler@yahoo.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <20100713011353.GA1088@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
Subject: configure --help message for grub-emu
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
X-List-Received-Date: Tue, 13 Jul 2010 01:59:14 -0000

I want to alter the configure script so the --help prints the instructions for building grub-emu. I saw it was asked a couple times in #grub where to get it. I think this means altering the configure.ac file but some open source projects generate configure.ac from a script. Is configure.ac the correct file to alter?
 



