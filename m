Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQAA-0004Nb-DL
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:07:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQA8-0004MA-Nn
	for grub-devel@gnu.org; Sat, 30 May 2009 11:07:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQA4-0004K3-5o
	for grub-devel@gnu.org; Sat, 30 May 2009 11:07:56 -0400
Received: from [199.232.76.173] (port=39234 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQA4-0004Jn-2L
	for grub-devel@gnu.org; Sat, 30 May 2009 11:07:52 -0400
Received: from mail-fx0-f169.google.com ([209.85.220.169]:39438)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQA3-0002nm-9c
	for grub-devel@gnu.org; Sat, 30 May 2009 11:07:51 -0400
Received: by fxm17 with SMTP id 17so7418986fxm.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:07:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=1ZFQoSh4/n2biwxykXfhDFXu3kuPeJWmWl3/id8Z8ag=;
	b=gOuboUGVCYLR/nFZjIK2vDsihTaIFydEjA+iGDGv+sqaNxNjMHfuot643/R4FuSfjY
	XV0tJIXQ9XLUU578Sy5DRs4wtcXoLqa99W5KZ23wCzodEM1sc+NbFN6tYwINbzRaG4Bc
	kn4DHb5298ILl5B/dXAzTQlPaAT/xcPXuzeeQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=aNsHTlEb76S2I8ewDaIgjbOI5Qs0/8EN1kalPu6j7lSC0SUpJnaV5YBh+jRDFKpdL2
	7lAt7a82+4SiueuMujtdYzCnfPg9zRSv3m2SNo8byHLaC2Q5WjKIdlNUtKxmHGzdeYiT
	3sboXJo/Tz1vL44d6Hq+FHOIt/3nyHKoX5c5M=
MIME-Version: 1.0
Received: by 10.204.52.2 with SMTP id f2mr3640626bkg.90.1243696070091; Sat, 30 
	May 2009 08:07:50 -0700 (PDT)
Date: Sat, 30 May 2009 17:07:50 +0200
Message-ID: <d7ead6de0905300807m7d2c5405g15e5cef606db509e@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5ab87776627046b228ebe
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 16/18] Define asm symbol macros when compiling on Apple's CC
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
X-List-Received-Date: Sat, 30 May 2009 15:07:56 -0000

--001636c5ab87776627046b228ebe
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

--001636c5ab87776627046b228ebe
Content-Type: text/x-patch; charset=US-ASCII; name="16_symbol.diff"
Content-Disposition: attachment; filename="16_symbol.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcgi4z50

ZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9zeW1ib2wuaCBiL2luY2x1ZGUvZ3J1Yi9zeW1ib2wu
aAppbmRleCBlZjE5YTczLi42OGQ5ZjAwIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvc3ltYm9s
LmgKKysrIGIvaW5jbHVkZS9ncnViL3N5bWJvbC5oCkBAIC0yOCw3ICsyOCwxMCBAQAogIyBkZWZp
bmUgRVhUX0Moc3ltKQlzeW0KICNlbmRpZgogCi0jaWYgISBkZWZpbmVkIChfX0NZR1dJTl9fKSAm
JiAhIGRlZmluZWQgKF9fTUlOR1czMl9fKQorI2lmIGRlZmluZWQgKEFQUExFX0NDKQorI2RlZmlu
ZSBGVU5DVElPTih4KQkuZ2xvYmwgRVhUX0MoeCkgOyBFWFRfQyh4KToKKyNkZWZpbmUgVkFSSUFC
TEUoeCkJLmdsb2JsIEVYVF9DKHgpIDsgRVhUX0MoeCk6CisjZWxpZiAhIGRlZmluZWQgKF9fQ1lH
V0lOX18pICYmICEgZGVmaW5lZCAoX19NSU5HVzMyX18pCiAjZGVmaW5lIEZVTkNUSU9OKHgpCS5n
bG9ibCBFWFRfQyh4KSA7IC50eXBlIEVYVF9DKHgpLCAiZnVuY3Rpb24iIDsgRVhUX0MoeCk6CiAj
ZGVmaW5lIFZBUklBQkxFKHgpCS5nbG9ibCBFWFRfQyh4KSA7IC50eXBlIEVYVF9DKHgpLCAib2Jq
ZWN0IiA7IEVYVF9DKHgpOgogI2Vsc2UK
--001636c5ab87776627046b228ebe--


