Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q0kTe-0007lf-GI
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2011 20:57:10 -0400
Received: from [140.186.70.92] (port=36723 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q0kTc-0007la-9o
	for grub-devel@gnu.org; Fri, 18 Mar 2011 20:57:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q0kTb-0003b2-F3
	for grub-devel@gnu.org; Fri, 18 Mar 2011 20:57:08 -0400
Received: from web63505.mail.re1.yahoo.com ([69.147.97.60]:31103)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1Q0kTb-0003ax-A4
	for grub-devel@gnu.org; Fri, 18 Mar 2011 20:57:07 -0400
Received: (qmail 25703 invoked by uid 60001); 19 Mar 2011 00:57:06 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1300496226; bh=p50TURZeEHAlv9b/k9NTnaWP67azx+8N/c9XcYhVYkY=;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=YX9PL4EWXz4ZizgHN2GkXqH891z2AOeoOa528E7UvFOtsYtehHijwAPrjRPYfO/4gLlF3YJwXcawfrPdKGYcl5Y3098FN6rLatAQgGQdbHUVe0rXxYY+JkYakgeWNhSG9atfNEic2Y+DRj8lO42Hd/+zMGZUwILA2wC84030d5k=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=Message-ID:X-YMail-OSG:Received:X-Mailer:Date:From:Subject:To:MIME-Version:Content-Type;
	b=tsIatEngU63YrzT4wBL/vzuMMKP67uljPTv4gzACJwo+o3xlX1cBVx7YrEx5DoImV+tQnrw7n9SPlTDtpMe0VQGtfk/zrWbp4a5zo+n7i4jYtJmrF/8D89Q1r8QVLMqXzf8zgac29tnUlsfxOokNGzzfC/ZZU8Q5Ya8fXXrSD0I=;
Message-ID: <781929.20090.qm@web63505.mail.re1.yahoo.com>
X-YMail-OSG: UGK_wO0VM1nGRuBm8Ygph4bWYHQiDkshzsJyLLeX86pi.sD
	lzE1vZlQ2JVIYWPxVE0SOTNuPQnsiAuxuI_bmvL4wMNttZDFR6wNDJRG3ZVn
	lryBWQ9moyukvJA68nNOHYonPvf4dYWx5aGiEgwrOoy_jJPnW7cQMwlN7wtA
	gTjDlllZMEdYXlbnxFXUEoxSuObxLBouysMg_3p7pZAIz73l.7oe00WP3ITV
	x1LkIWMgA4_eaPXGlkLQ.GAMsEsASXuQPvKWiOmEIpf0tkEPew9mmOH6vndl
	B6NsxDlY.7Rn1_MTx7vDydquM6qbROArf5po_2odWl0pIIXe13a0JeyQUWUT
	1nhgTr5y74w--
Received: from [189.163.80.134] by web63505.mail.re1.yahoo.com via HTTP;
	Fri, 18 Mar 2011 17:57:06 PDT
X-Mailer: YahooMailClassic/11.4.20 YahooMailWebService/0.8.109.295617
Date: Fri, 18 Mar 2011 17:57:06 -0700 (PDT)
From: Gus Zernial <gus_zernial@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: FreeBSD 6.x (1)
X-Received-From: 69.147.97.60
Subject: Re: GRUB2 Out of Memory Error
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
X-List-Received-Date: Sat, 19 Mar 2011 00:57:09 -0000

> update-grub doesn't do anything beyond regenerating grub.cfg. You need
> to use grub-install.

Yes I have been using grub-install (to the boot device). Just to make sure, I  went through the grub-install and update-grub sequence again. Same "Out of Disk" error if I halt and restart.

Gus  


      

