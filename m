Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O1c1U-0000dY-Kz
	for mharc-grub-devel@gnu.org; Tue, 13 Apr 2010 05:03:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O1UOF-0006xy-4q
	for grub-devel@gnu.org; Mon, 12 Apr 2010 20:54:07 -0400
Received: from [140.186.70.92] (port=45802 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O1UOD-0006xB-GM
	for grub-devel@gnu.org; Mon, 12 Apr 2010 20:54:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <screennameless@gmail.com>) id 1O1UO3-0002CN-Ug
	for grub-devel@gnu.org; Mon, 12 Apr 2010 20:54:04 -0400
Received: from mail-yw0-f191.google.com ([209.85.211.191]:40515)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <screennameless@gmail.com>) id 1O1UO3-0002C3-Rp
	for grub-devel@gnu.org; Mon, 12 Apr 2010 20:53:55 -0400
Received: by ywh29 with SMTP id 29so8281170ywh.14
	for <grub-devel@gnu.org>; Mon, 12 Apr 2010 17:53:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:from:date:received
	:message-id:subject:to:content-type;
	bh=LBeYMo6MiufWSe59c6H/0A1np5o8X2qylGGNnQA2o9I=;
	b=XYTUeXehLdEhbHQWT7zGEXmt05SrX3wJget0ENxW1lSLWdZT2V31OBmPpXL0E25Kdo
	dB7aIW3G4+EZtuFiV1Ylgcp8KkoPPYMz/2ah661Utd/Oz8mKo40M1qJ+5DVrOcp4+uNY
	vFrpkrvhcjnhvpcf4R2nX8XKnBoiOnaiZyd30=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=FGQ0O8S9QcPQlbcGZfThkuqAD3q3k2vnNe24582U87umsU5tBxf3+LuNMbP5x7Wajm
	+GiM0Gd56QZHYvZhE5hgZpJH5GlYMKVbo6BALvcacnxHK3+WLV/ON2OZpvQaGplYbUAn
	8DrN6RTFtIPuD9JPDvIh2N0pHhk50emoe9JOk=
MIME-Version: 1.0
Received: by 10.100.10.15 with HTTP; Mon, 12 Apr 2010 17:53:32 -0700 (PDT)
From: Caleb Godwin <screennameless@gmail.com>
Date: Mon, 12 Apr 2010 20:53:32 -0400
Received: by 10.101.27.3 with SMTP id e3mr8640972anj.123.1271120032639; Mon, 
	12 Apr 2010 17:53:52 -0700 (PDT)
Message-ID: <y2z81928d011004121753o4392c891l7235908da06598d4@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001636b2b96004377e048413b264
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Mailman-Approved-At: Tue, 13 Apr 2010 05:03:06 -0400
Subject: Chainloading to Truecrypt?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 13 Apr 2010 00:54:07 -0000

--001636b2b96004377e048413b264
Content-Type: text/plain; charset=ISO-8859-1

I'm almost certain that this question has been asked before, but it didn't
really help at all. So, I have two partitions; 1) A TrueCrypt-encrypted
Windows 7 partition, and 2) A dm-crypt/LUKS encrypted Ubuntu 9.10 partition.

I am trying to keep my bootloader simple in that it will load GRUB
automatically, then if I choose 'Windows 7', it'll load the Truecrypt
bootloader and allow me to enter my password. Unfortunately, the old method
of copying the truecrypt MBR to a file and booting from that only produces a
"Truecrypt bootloader corrupted" error. And, since GRUB2 doesn't support
booting from ISO's, I can't boot from the Truecrypt rescue ISO.

Any ideas? I've tried everything.
Thanks!

-- 
I just saved a bunch of money on my car insurance by threatening my agent
with a golf club. --xkcd

--001636b2b96004377e048413b264
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

I&#39;m almost certain that this question has been asked before, but it did=
n&#39;t really help at all. So, I have two partitions; 1) A TrueCrypt-encry=
pted Windows 7 partition, and 2) A dm-crypt/LUKS encrypted Ubuntu 9.10 part=
ition.<br>

<br>I am trying to keep my bootloader simple in that it will load GRUB auto=
matically, then if I choose &#39;Windows 7&#39;, it&#39;ll load the Truecry=
pt bootloader and allow me to enter my password. Unfortunately, the old met=
hod of copying the truecrypt MBR to a file and booting from that only produ=
ces a &quot;Truecrypt bootloader corrupted&quot; error. And, since GRUB2 do=
esn&#39;t support booting from ISO&#39;s, I can&#39;t boot from the Truecry=
pt rescue ISO.<br>

<br>Any ideas? I&#39;ve tried everything.<br>Thanks!<br clear=3D"all"><br>-=
- <br>I just saved a bunch of money on my car insurance by threatening my a=
gent with a golf club. --xkcd<br>

--001636b2b96004377e048413b264--


