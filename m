Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IfdIH-00049J-7m
	for mharc-grub-devel@gnu.org; Wed, 10 Oct 2007 11:16:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IfdIF-00047Z-0I
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:16:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IfdIC-00045O-9Y
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:16:13 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IfdIC-00045J-4a
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:16:12 -0400
Received: from wa-out-1112.google.com ([209.85.146.182])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IfdI6-00077k-Fe
	for grub-devel@gnu.org; Wed, 10 Oct 2007 11:16:11 -0400
Received: by wa-out-1112.google.com with SMTP id k34so277809wah
	for <grub-devel@gnu.org>; Wed, 10 Oct 2007 08:15:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=Ls0YqLIZ5fb/WNrE9Hl9UDNiAi9JFq9KQVyhzVVeyus=;
	b=b+cEwfsc7RKpmRiao845kRE3d2xUr9+jmmGhri5giZX6sceDm5kJWjcRt3pjabh5ZgbHk4pS0hG+6i2Sc46qrsBmDy6VOXRwsYdU8UPaRLWwKBdVyHlg2XcNlbfn6gZqxkLUsNROmv3M+76mk8lVzOuRo9I+JWQdQPFj0cra4PM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=oS8o77IDzwk0ZCd+p2zJqAzjF1EKMpzDao924KlUUOgiF5qhNDB5COav6gJSCDLrgpMY5xfb0GG9C3Sx129tPdBkBHzQ0FkciiDAexLPxNtx/qXHKmWyWouG+JNLq8m6eJIdWRYbzscpjEMJNpGaZ2ZplXqPW51z25XT0CnHnRM=
Received: by 10.115.90.1 with SMTP id s1mr928974wal.1192029319362;
	Wed, 10 Oct 2007 08:15:19 -0700 (PDT)
Received: by 10.114.26.2 with HTTP; Wed, 10 Oct 2007 08:15:19 -0700 (PDT)
Message-ID: <8a2a06bb0710100815g5facd8eeyf836034b8b450447@mail.gmail.com>
Date: Wed, 10 Oct 2007 17:15:19 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_5390_13847655.1192029319368"
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: [PATCH] Workaround for grub_ofdisk_read()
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
X-List-Received-Date: Wed, 10 Oct 2007 15:16:15 -0000

------=_Part_5390_13847655.1192029319368
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hell[o]

When testing grub on Pegasos 1 machine I was hit by quite weird
problem when reading partition table. It seems my friends firmware
version do not set status to 0 after grub_ieee1275_read() even if the
read was fine.

Attached patch fixed the problem.

-- 
--- Marcin 'Morgoth' Kurek ---

------=_Part_5390_13847655.1192029319368
Content-Type: text/x-patch; name="grub2-ieee1275-fix-read.patch"
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="grub2-ieee1275-fix-read.patch"
X-Attachment-Id: f_f7lzh0d8

ZGlmZiAtdXJOIGdydWIyLm9yZy9kaXNrL2llZWUxMjc1L29mZGlzay5jIGdydWIyL2Rpc2svaWVl
ZTEyNzUvb2ZkaXNrLmMKLS0tIGdydWIyLm9yZy9kaXNrL2llZWUxMjc1L29mZGlzay5jCTIwMDct
MDctMjIgMDE6MzI6MjAuMDAwMDAwMDAwICswMjAwCisrKyBncnViMi9kaXNrL2llZWUxMjc1L29m
ZGlzay5jCTIwMDctMTAtMDcgMjI6NTU6NDguMDAwMDAwMDAwICswMjAwCkBAIC0xMjQsNyArMTI0
LDcgQEAKIGdydWJfb2ZkaXNrX3JlYWQgKGdydWJfZGlza190IGRpc2ssIGdydWJfZGlza19hZGRy
X3Qgc2VjdG9yLAogCQkgIGdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmJ1ZikKIHsKLSAgZ3J1Yl9z
c2l6ZV90IHN0YXR1cywgYWN0dWFsOworICBncnViX3NzaXplX3Qgc3RhdHVzID0gMCwgYWN0dWFs
ID0gMDsKICAgdW5zaWduZWQgbG9uZyBsb25nIHBvczsKIAogICBncnViX2RwcmludGYgKCJkaXNr
IiwK
------=_Part_5390_13847655.1192029319368--


