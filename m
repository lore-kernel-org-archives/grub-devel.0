Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SJrXm-0003bT-2T
	for mharc-grub-devel@gnu.org; Mon, 16 Apr 2012 15:24:58 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36661)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SJrXj-0003bJ-AK
	for grub-devel@gnu.org; Mon, 16 Apr 2012 15:24:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SJrXh-000422-Ho
	for grub-devel@gnu.org; Mon, 16 Apr 2012 15:24:54 -0400
Received: from mail-qa0-f48.google.com ([209.85.216.48]:47769)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bean123ch@gmail.com>) id 1SJrXh-00041a-Bi
	for grub-devel@gnu.org; Mon, 16 Apr 2012 15:24:53 -0400
Received: by qam2 with SMTP id 2so4219387qam.0
	for <grub-devel@gnu.org>; Mon, 16 Apr 2012 12:24:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=ZCzFkatXmSMomTvLc1HgsDB0eT7kFTR53Gfby74jPs0=;
	b=pWf8U0SJ/DWoTfGzHwtAckUH6IRMD1PIzQ7IcSNX4ler9QhMMX9+V+Z3Oe9n8BrQcz
	sH0WAh5DW0IczO8bcd7lzCNoxn5sRiBKqSlvrzXlgYMAn1efh9mh44zwOYlJRCthFfyp
	DlqZblvMLYggx/3GMDI4+o77XIPiMhWRLjwfVDz0R8uMFmx6nbBN8sTMy9530OkOtAQZ
	QNSjJIKJwtOIsKZQQQDQd99znDdL1/GLhoZNGEv9ENC4OOqVzu6kT2GFdtwSwb4w7A3d
	GFrJefjuf01NsS4peWbRkm5EluCcdc+XZr7HkEpjHiaXJ07BK0c/dBBzMXbAcYLqavqy
	Dd/w==
MIME-Version: 1.0
Received: by 10.224.31.197 with SMTP id z5mr17028771qac.26.1334604290858; Mon,
	16 Apr 2012 12:24:50 -0700 (PDT)
Received: by 10.229.35.9 with HTTP; Mon, 16 Apr 2012 12:24:50 -0700 (PDT)
Date: Tue, 17 Apr 2012 03:24:50 +0800
Message-ID: <CAF-6-Q0zr2KKEvegBS3BVAg-438yaxYQQObDBQSc71CpxJHfzw@mail.gmail.com>
Subject: Bug fix for ata.c
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary=20cf306f72eeac1e2704bdd0c642
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.216.48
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
X-List-Received-Date: Mon, 16 Apr 2012 19:24:56 -0000

--20cf306f72eeac1e2704bdd0c642
Content-Type: text/plain; charset=ISO-8859-1

Hi everyone,

This is a bug in the grub_ata_strncpy function. (main trunk r4220)

-- 
Bean

--20cf306f72eeac1e2704bdd0c642
Content-Type: application/octet-stream; name="ata.diff"
Content-Disposition: attachment; filename="ata.diff"
Content-Transfer-Encoding: base64
X-Attachment-Id: f_h13wvy4f0

PT09IG1vZGlmaWVkIGZpbGUgJ2dydWItY29yZS9kaXNrL2F0YS5jJwotLS0gZ3J1Yi1jb3JlL2Rp
c2svYXRhLmMJMjAxMi0wMS0zMCAxMToyNjoxMSArMDAwMAorKysgZ3J1Yi1jb3JlL2Rpc2svYXRh
LmMJMjAxMi0wNC0xNiAxOToxNTowNSArMDAwMApAQCAtMzUsNyArMzUsNyBAQAogCiAgIGZvciAo
aSA9IDA7IGkgPCBsZW4gLyAyOyBpKyspCiAgICAgKihkc3QxNisrKSA9IGdydWJfYmVfdG9fY3B1
MTYgKCooc3JjMTYrKykpOwotICBkc3QxNltpXSA9IDA7CisgICpkc3QxNiA9IDA7CiB9CiAKIHN0
YXRpYyB2b2lkCgo=
--20cf306f72eeac1e2704bdd0c642--

