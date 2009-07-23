Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTuQt-0001u1-JN
	for mharc-grub-devel@gnu.org; Thu, 23 Jul 2009 05:17:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTuQr-0001tW-51
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:17:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTuQl-0001sd-HW
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:17:43 -0400
Received: from [199.232.76.173] (port=56656 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTuQl-0001sa-63
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:17:39 -0400
Received: from mail-bw0-f209.google.com ([209.85.218.209]:41306)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MTuQk-0004UJ-Sr
	for grub-devel@gnu.org; Thu, 23 Jul 2009 05:17:39 -0400
Received: by bwz5 with SMTP id 5so302902bwz.42
	for <grub-devel@gnu.org>; Thu, 23 Jul 2009 02:17:37 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=BupNw5cBrPcWJOvCiie9Bnrt4dO5P4kzb6b/x3OQ0ro=;
	b=nvfLZRp7oP83w9uNS7/bDYq9SjwNpSVNzCIMA85EIIep31X6Jt8d14jIwLMzKUfhQT
	glDggFRMMC3VqNR0ABt16aIUcGCWZkbacyNLLLAeFB76N8LdoAXZsBdp8TRyjqUp6eLT
	GceQNbkUZSx8bjicX6aVDpMaHVLCeLUC8wRiI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=OBZ+yu8qKxI66XHQo/zC/xvwgNidkxvO1F/UjOg12edRV5Tl5k61/W6plInGnSMQFs
	eyF7x2oxQXPyFtAsJzmice3G9zGozbQNG5zp1rbyyLiud4TeKQNKcp9MWy1WkJ2EVTmw
	EGqAfGxQDklsOm8JTYDKj57TeJaL3cpixpxvY=
MIME-Version: 1.0
Received: by 10.204.53.72 with SMTP id l8mr1837463bkg.171.1248340656927; Thu, 
	23 Jul 2009 02:17:36 -0700 (PDT)
Date: Thu, 23 Jul 2009 11:17:36 +0200
Message-ID: <d7ead6de0907230217i1ef936f4y411e98cdea7a251@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=001636c5b2d76a359e046f5bf560
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [BUGFIX] Fix cut menuentry on failed boot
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
X-List-Received-Date: Thu, 23 Jul 2009 09:17:45 -0000

--001636c5b2d76a359e046f5bf560
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. If syntax error in menu entry occurs it oftens results in the
menu cut after first line. Here is the fix

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--001636c5b2d76a359e046f5bf560
Content-Type: text/plain; charset=US-ASCII; name="menufix.diff"
Content-Disposition: attachment; filename="menufix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fxh9sep60

ZGlmZiAtLWdpdCBhL0NoYW5nZUxvZyBiL0NoYW5nZUxvZwppbmRleCBhMDc4MGFiLi44ODI0ZjFj
IDEwMDY0NAotLS0gYS9DaGFuZ2VMb2cKKysrIGIvQ2hhbmdlTG9nCkBAIC0xLDMgKzEsOCBAQAor
MjAwOS0wNy0yMyAgVmxhZGltaXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgorCisJ
KiBrZXJuL3BhcnNlci5jIChncnViX3BhcnNlcl9leGVjdXRlKTogRml4IGEgYnVnIGNhdXNpbmcg
dHJ1bmNhdGVkCisJZW50cmllcyBvbiBmYWlsZWQgYm9vdC4KKwogMjAwOS0wNy0yMSAgVmxhZGlt
aXIgU2VyYmluZW5rbyAgPHBoY29kZXJAZ21haWwuY29tPgogCiAJVVVJRCBzdXBwb3J0IGZvciBV
RlMKZGlmZiAtLWdpdCBhL2tlcm4vcGFyc2VyLmMgYi9rZXJuL3BhcnNlci5jCmluZGV4IDVlNTZl
ZGUuLmRiNTlhZjAgMTAwNjQ0Ci0tLSBhL2tlcm4vcGFyc2VyLmMKKysrIGIva2Vybi9wYXJzZXIu
YwpAQCAtMjQ1LDEwICsyNDUsMTIgQEAgZ3J1Yl9wYXJzZXJfZXhlY3V0ZSAoY2hhciAqc291cmNl
KQogCiAgICAgICBwID0gZ3J1Yl9zdHJjaHIgKHNvdXJjZSwgJ1xuJyk7CiAgICAgICBpZiAocCkK
LQkqKHArKykgPSAwOworCSpwID0gMDsKIAogICAgICAgKmxpbmUgPSBncnViX3N0cmR1cCAoc291
cmNlKTsKLSAgICAgIHNvdXJjZSA9IHA7CisgICAgICBpZiAocCkKKwkqcCA9ICdcbic7CisgICAg
ICBzb3VyY2UgPSBwID8gcCArIDEgOiAwOwogICAgICAgcmV0dXJuIDA7CiAgICAgfQogCg==
--001636c5b2d76a359e046f5bf560--


