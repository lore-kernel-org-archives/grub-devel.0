Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0iZ1-0005E1-MD
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2011 18:54:35 -0400
Received: from [140.186.70.92] (port=45951 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0iYy-0005DX-QB
	for grub-devel@gnu.org; Fri, 18 Mar 2011 18:54:33 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q0iYx-0007gk-QY
	for grub-devel@gnu.org; Fri, 18 Mar 2011 18:54:32 -0400
Received: from web63505.mail.re1.yahoo.com ([69.147.97.60]:48187)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q0iYx-0007gT-N5
	for grub-devel@gnu.org; Fri, 18 Mar 2011 18:54:31 -0400
Received: (qmail 63958 invoked by uid 60001); 18 Mar 2011 22:54:30 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1300488870; bh=tgFi7cO9RdZuC2gOXSLvR6t56/Ble3BDLp1QK+/GSNc=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=gjTx9CTtjn9bFlCLBiTq466X6lsa+YTNeImgKZO/UHxLekIdwfRst20CdZ7PPiPeZMAIDkBb327/p0OyAfSMvoIB7/GkSyiN1ZV8pmdpPR28OZXvC6DVY2YyoJOs3DNSDef7omP4+KcJH4TrF6MxSiG8dYb3CSk0adhqu7jeNY4=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=YcTLk9HkRm73GzwSxivioVYUFZVlylRzVbcRoRgWepNqNzsvMEocncg9LXicj8jlsv/EARGLeZDvakcLh4CtnU9haBnTHqbOO2/B96WRwk1KMq67EXgJoEhFBV8Ld2h2qNk5d9RF9srDa4BVk/uejG8Y80HKXYpXVR6+Kcz/czA=;
Message-ID: <561212.58477.qm@web63505.mail.re1.yahoo.com>
X-YMail-OSG: 6__Fo6AVM1nm3dTmoK723EQyJLwPRY2PIwj7AaU0F7oaoSr
	Vxk6PQSx.5E6p8ISWSxim1GhYJTFEv_7W0qCoejR7bsxiMYleUWYa2LP2YGA
	Tles24mnGMuQ8kJNVkBNoOnOrbtTI1HCus_TeglPpswjc92vlrtSajgRc9Lk
	k_McCpeL_lUkhKMssW5S2fmAvLBZu_E58Lk3ng5Z9u9jd4XoUnvs4B8iLM7A
	WkYVBrRlCipz.oCVnHOHe84vlr1LC44Afs5OxnfsrIbl7FInhvBA6B5BwphM
	C3p9qRbx9USKq0J6hV9ZGUV4HPd48zAkr7x6ZcWhKOF76veJXottxqwQDJO5
	b_P1u84WERV7JW4Y-
Received: from [189.163.80.134] by web63505.mail.re1.yahoo.com via HTTP;
	Fri, 18 Mar 2011 15:54:30 PDT
X-Mailer: YahooMailClassic/11.4.20 YahooMailWebService/0.8.109.295617
Date: Fri, 18 Mar 2011 15:54:30 -0700 (PDT)
From: Gus Zernial <gus_zernial@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
X-Received-From: 69.147.97.60
Subject: RE: GRUB2 Out of Memory Error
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
X-List-Received-Date: Fri, 18 Mar 2011 22:54:34 -0000

I'd like to add a couple things to my post a couple days ago. 

First, I tried downloading latest GRUB2 using "bzr branch http://bzr.savannah.gnu.org/r/grub/trunk/grub", and compiling/installing per instructions therein, and the error has changed to "Out of Disk" error.

Second, the error occurs only if I issue "halt" or otherwise completely shut down, and subsequently re-start. If I do a reboot the error does not occur.

As I said in my previous post, I can correct the error by using the Kubuntu install disk, going into rescue mode and doing update-grub, but if I do a halt and subsequently re-start, the problem always re-occurs.

Gus


      

