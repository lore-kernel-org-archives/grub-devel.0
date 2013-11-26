Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlD1t-0007tj-F2
	for mharc-grub-devel@gnu.org; Tue, 26 Nov 2013 02:25:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51628)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlD1q-0007rq-LJ
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:25:51 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlD1m-0006ND-85
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:25:50 -0500
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:33000)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VlD1m-0006MI-1a
	for grub-devel@gnu.org; Tue, 26 Nov 2013 02:25:46 -0500
Received: by mail-wi0-f180.google.com with SMTP id hm4so6637356wib.13
	for <grub-devel@gnu.org>; Mon, 25 Nov 2013 23:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=+ol8NqhItRiWSAVoEjiNMb+8vO8EILS/hZL/M0Xv4Lw=;
	b=W1l7TfNctrX7Q/UC8KizR5Gx9zgDEGYjNMygX38uv69iiwYD84h6onojfg8uJ/QhHF
	Exp9f3OOBinV7jPY8+7behMYWIvK1VzT+3T7r657CBFvcNSNgU4bFPaA5o+/gax3nDkW
	vjZDj5mw1HAvziA5szpqjzckhG+2sccm+V6Tpnr0JpFisiMADsY7D9DMVBSDqklLEJWe
	5Ow407JoQZdxqQsT6Ql9/sSg7rfqboiLnyyrcEOVk31Y9A3e4pDDmowlFK/gIGBteMtG
	bQJolYerxMoU0055x7TrVR97rdq3ZKyB4HBq8UpUvyvP9CJB/+c/Va1BrZAhciSUD3fb
	ocQw==
MIME-Version: 1.0
X-Received: by 10.180.89.98 with SMTP id bn2mr16789076wib.63.1385450744974;
	Mon, 25 Nov 2013 23:25:44 -0800 (PST)
Received: by 10.216.219.133 with HTTP; Mon, 25 Nov 2013 23:25:44 -0800 (PST)
In-Reply-To: <CAPSTsku+3NywSXOArm_=gq8pKY+Jcq6eziWi5oqvzE7gHu-X4Q@mail.gmail.com>
References: <CAPSTsku+3NywSXOArm_=gq8pKY+Jcq6eziWi5oqvzE7gHu-X4Q@mail.gmail.com>
Date: Tue, 26 Nov 2013 11:25:44 +0400
Message-ID: <CAA91j0V0EFQbRsSO7_qJ4y9aFQ=etv-JG8E-wX3Ce2igNf-O6w@mail.gmail.com>
Subject: Re: [PATCH v2] Explicitly check for linking format to use for
	efiemu64 module
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: "Raif S. Berent" <zaphod@berentweb.com>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 26 Nov 2013 07:25:51 -0000

On Tue, Nov 26, 2013 at 11:19 AM, Beeblebrox <zaphod@berentweb.com> wrote:

> Still have to manually clean out the "docs" references in Makefile however.
>

Did earlier versions grub.texi compiled? In this case you could try to
bisect it. Setup build tree outside of git checkout and just copy
grub.texi over; it is self contained.

