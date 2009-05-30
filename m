Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MAQBT-0004yH-T2
	for mharc-grub-devel@gnu.org; Sat, 30 May 2009 11:09:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MAQBS-0004xj-6K
	for grub-devel@gnu.org; Sat, 30 May 2009 11:09:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MAQBN-0004vp-NC
	for grub-devel@gnu.org; Sat, 30 May 2009 11:09:17 -0400
Received: from [199.232.76.173] (port=44987 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MAQBN-0004vj-Fl
	for grub-devel@gnu.org; Sat, 30 May 2009 11:09:13 -0400
Received: from mail-bw0-f161.google.com ([209.85.218.161]:49556)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MAQBM-00039Y-U2
	for grub-devel@gnu.org; Sat, 30 May 2009 11:09:13 -0400
Received: by bwz5 with SMTP id 5so7314713bwz.42
	for <grub-devel@gnu.org>; Sat, 30 May 2009 08:09:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=/W2UKKtAwwTOGsSJRM9wgd+C8ZIOeBox48Y5/HLD86A=;
	b=b5kEEpWNBVWwRLxQA6vmENOg3vZsria+OrFxdgGQVoqrwcJrEhx883CAP3YELhCgqO
	H+JgxotjpYmEttPq/aHqfYprJFRjDer1yDwOPVyMpBlGYxMna2bAdk2d8f/jj4ma7/R+
	D+3ILHRTTd+VTPO55T2jY1JmukbmN9+WGSTqE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=GG8OJXQAthrPA3zmwUKE/HeRLsPZQgWcoEODxmQXLg7JtVPhqMCZ+zmRrVWz1yytYP
	s/4eF/AOUGDgbs5nP+qHHupK7oaLXdgNhFZVjqHCGi0xs+l7bvivwnI0Pig53fXVOqNW
	5LotAJp+uPnTeL3mMiTYBlzBF+f4/4IOUKIlg=
MIME-Version: 1.0
Received: by 10.204.55.1 with SMTP id s1mr3630181bkg.132.1243696151851; Sat, 
	30 May 2009 08:09:11 -0700 (PDT)
Date: Sat, 30 May 2009 17:09:11 +0200
Message-ID: <d7ead6de0905300809n5d6cce2aq86005e76f9c9f9dd@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=00163605988c56f25c046b2293c9
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH 18/18] Add nop block to workaround a bug in Apple's AS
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
X-List-Received-Date: Sat, 30 May 2009 15:09:18 -0000

--00163605988c56f25c046b2293c9
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

-- 
Regards
Vladimir 'phcoder' Serbinenko

--00163605988c56f25c046b2293c9
Content-Type: text/x-patch; charset=US-ASCII; name="18_nop.diff"
Content-Disposition: attachment; filename="18_nop.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_fvcgkona0

ZGlmZiAtLWdpdCBhL2tlcm4vaTM4Ni9wYy9zdGFydHVwLlMgYi9rZXJuL2kzODYvcGMvc3RhcnR1
cC5TCmluZGV4IDZjZGM3OWEuLjBhMmExNzQgMTAwNjQ0Ci0tLSBhL2tlcm4vaTM4Ni9wYy9zdGFy
dHVwLlMKKysrIGIva2Vybi9pMzg2L3BjL3N0YXJ0dXAuUwpAQCAtMTEyMCw2ICsxMTIwLDE2IEBA
IEZVTkNUSU9OKGdydWJfZ2V0X21tYXBfZW50cnkpCiB4bm9zbWFwOgogCXhvcmwJJWVjeCwgJWVj
eAogCisvKiBBcHBsZSdzIGNjIGp1bXBzIGZldyBieXRlcyBiZWZvcmUgdGhlIGNvcnJlY3QgbGFi
ZWwgaW4gdGhpcyBjb250ZXh0LiBIZW5jZSBub3BzICovCisjaWZkZWYgQVBQTEVfQ0MKKwlub3AK
Kwlub3AKKwlub3AKKwlub3AKKwlub3AKKwlub3AKKyNlbmRpZgorCiB4c21hcDoKIAlEQVRBMzIJ
Y2FsbAlyZWFsX3RvX3Byb3QKIAkuY29kZTMyCg==
--00163605988c56f25c046b2293c9--


