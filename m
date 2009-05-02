Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0Dvi-0000fx-SW
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 08:02:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0Dvh-0000fZ-C8
	for grub-devel@gnu.org; Sat, 02 May 2009 08:02:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0Dvc-0000Ym-IL
	for grub-devel@gnu.org; Sat, 02 May 2009 08:02:52 -0400
Received: from [199.232.76.173] (port=60157 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0Dvb-0000YK-Sv
	for grub-devel@gnu.org; Sat, 02 May 2009 08:02:48 -0400
Received: from mail-ew0-f162.google.com ([209.85.219.162]:56235)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1M0Dvb-00048L-97
	for grub-devel@gnu.org; Sat, 02 May 2009 08:02:47 -0400
Received: by ewy6 with SMTP id 6so2966807ewy.42
	for <grub-devel@gnu.org>; Sat, 02 May 2009 05:02:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=93AdWAPnPl0H/6lihcAcYT/k+pKcFHbk604FeEkligk=;
	b=mxDj37ks9JixyaWmRGSSQDjQcgLN2y1hf+hX3HZaCDs61giz4ij2y/UrhC9iAhZrxt
	/aq68ABLbRNEyb9W9NLzGjmhN7jN+hrBwppuY3CfBd4IPt55Szn4T+fcfgxAPWig33sb
	IPozolYzwhRPzKgcl63S1hZjT7q5YJG7YzxwM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=iRihHIVkpToe1rX9l+ZH8brYY+JrFPZSmlYhR+HI4Fd9RtpSr7Pr9PiM1gjj5lhedh
	ak1e9T2oellGLAkCTx+xy3om3P3dD9Jqzub1OwQI94TB0bEeBkzxhBrMyR6rdm/08JC1
	ly4RjdNPBNNaI9ddXfYGTMPjk80ZwIkIPlm40=
MIME-Version: 1.0
Received: by 10.210.133.2 with SMTP id g2mr635572ebd.2.1241265766565; Sat, 02 
	May 2009 05:02:46 -0700 (PDT)
Date: Sat, 2 May 2009 14:02:46 +0200
Message-ID: <d7ead6de0905020502v7dada423m1b89619cb6419e59@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=0015174c1d941689340468ecb502
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [BUGFIX] lexer waits for space to terminate the varname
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
X-List-Received-Date: Sat, 02 May 2009 12:02:53 -0000

--0015174c1d941689340468ecb502
Content-Type: multipart/alternative; boundary=0015174c1d941689250468ecb500

--0015174c1d941689250468ecb500
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. A varname may be terminated by any character which isn't in a set
[A-Za-z0-9_] and not only space. Here is a fix

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0015174c1d941689250468ecb500
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hello. A varname may be terminated by any character which isn&#39;t in a set [A-Za-z0-9_] and not only space. Here is a fix<br clear="all"><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br>

--0015174c1d941689250468ecb500--
--0015174c1d941689340468ecb502
Content-Type: text/x-patch; charset=US-ASCII; name="lex_bugfix.diff"
Content-Disposition: attachment; filename="lex_bugfix.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fu89kunf0

ZGlmZiAtLWdpdCBhL2tlcm4vcGFyc2VyLmMgYi9rZXJuL3BhcnNlci5jCmluZGV4IGU5MzE4NTMu
LmZlYWVlMDkgMTAwNjQ0Ci0tLSBhL2tlcm4vcGFyc2VyLmMKKysrIGIva2Vybi9wYXJzZXIuYwpA
QCAtNzEsNyArNzEsMTAgQEAgZ3J1Yl9wYXJzZXJfY21kbGluZV9zdGF0ZSAoZ3J1Yl9wYXJzZXJf
c3RhdGVfdCBzdGF0ZSwgY2hhciBjLCBjaGFyICpyZXN1bHQpCiAgIGZvciAodHJhbnNpdGlvbiA9
IHN0YXRlX3RyYW5zaXRpb25zOyB0cmFuc2l0aW9uLT5mcm9tX3N0YXRlOyB0cmFuc2l0aW9uKysp
CiAgICAgewogICAgICAgLyogQW4gZXhhY3QgbWF0Y2ggd2FzIGZvdW5kLCB1c2UgaXQuICAqLwot
ICAgICAgaWYgKHRyYW5zaXRpb24tPmZyb21fc3RhdGUgPT0gc3RhdGUgJiYgdHJhbnNpdGlvbi0+
aW5wdXQgPT0gYykKKyAgICAgIGlmICh0cmFuc2l0aW9uLT5mcm9tX3N0YXRlID09IHN0YXRlICYm
IAorCSAgKHRyYW5zaXRpb24tPmlucHV0ID09IGMgfHwgCisJICAgKHRyYW5zaXRpb24tPmlucHV0
ID09ICcgJyAmJiAhIGdydWJfaXNhbHBoYSAoYykgCisJICAgICYmICEgZ3J1Yl9pc2RpZ2l0IChj
KSAmJiBjICE9ICdfJykpKQogCXsKIAkgIGZvdW5kID0gMTsKIAkgIGJyZWFrOwo=
--0015174c1d941689340468ecb502--


