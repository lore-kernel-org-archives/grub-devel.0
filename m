Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7AXo-0007QE-5v
	for mharc-grub-devel@gnu.org; Sun, 08 Nov 2009 11:23:12 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7AXm-0007PU-5D
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:23:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7AXh-0007Oi-Lz
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:23:09 -0500
Received: from [199.232.76.173] (port=46734 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7AXh-0007Of-Jf
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:23:05 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:60275)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <thomas.hoehenleitner@googlemail.com>)
	id 1N7AXh-0000DE-96
	for grub-devel@gnu.org; Sun, 08 Nov 2009 11:23:05 -0500
Received: by ewy28 with SMTP id 28so2680463ewy.42
	for <grub-devel@gnu.org>; Sun, 08 Nov 2009 08:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=quhu8nYugKs9Z64yVveOEwpFKoaoIfX2JI8xpd6b+lY=;
	b=LLmCp4bw6tbAnvT6WGiw+79uk2tjjFf4lNVlqPzMUWG/06s7OzExaEUMeaKvYzd+Le
	X1c8/3UrMkPKJWdOkHKqiVUqGDVxtmAoGhHufWQtaWz+T9xzamRbDGMX5yS5b5jOGwVZ
	0S0xuuJwkTxVoWz4bMAKCtzvh3gIHSdS+rUwQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:sender:date:x-google-sender-auth:message-id:subject
	:from:to:content-type;
	b=tD8m4ykpPDCvvdh48i8WtksgGA6R9zEKnE9hC3rcBKiMn7sexnryK96JW5iommxV+M
	QR7EWlprja7iPz72octaUtNKCgb7lF+ZrCd834AioDTd+bJ41cSHVSOhvgIRdAYxUmaI
	4zFOAtyb3e6eYqS3CLqCVhffKH4p6yJsLuBu8=
MIME-Version: 1.0
Sender: thomas.hoehenleitner@googlemail.com
Received: by 10.213.50.139 with SMTP id z11mr7812735ebf.36.1257697383021; Sun, 
	08 Nov 2009 08:23:03 -0800 (PST)
Date: Sun, 8 Nov 2009 17:23:02 +0100
X-Google-Sender-Auth: 75dcedd0787212be
Message-ID: <42ef9b290911080823x2441eae1sd7dc179be06e9db@mail.gmail.com>
From: =?ISO-8859-1?Q?Thomas_H=F6henleitner?= <thomas@seerose.net>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001485e9aad0c03aa90477de7de8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Urgend help needed: grub2 overwrote my encrypted hd0 mbr installing
	ubuntu 9.10 on a USB stick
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
X-List-Received-Date: Sun, 08 Nov 2009 16:23:10 -0000

--001485e9aad0c03aa90477de7de8
Content-Type: text/plain; charset=ISO-8859-1

Yes, yes yes - it is my fault and very sorry sorry asking for your
attention.


   - I told Ubuntu not to touch my hd0
   - I did not check the default setting and this way grub2 went on my
   encrypted hd0 (probably only the mbr was overwritten)
   - The USB stick does not boot now (what is out of interest right now) -
   but I can access it with the help of the live CD
   - I can not access my pc anymore because of the overwritten mbr
   - I did not found a backup copy of my hd0 mbr on the usb stick
   - I was looking in the grub2 doc and man
   - I searched this mailing list archive for mbr


HERE IS MY QUESTION: Does grub2 save the overwritten mbr anyhow so that I
can write it back with dd? Please please could you give me a hint if there
is a backup of the mbr.


I need my pc tomorrow morning for my work. So it is really urgent.



Thomas

--001485e9aad0c03aa90477de7de8
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Yes, yes yes - it is my fault and very sorry sorry asking for your attentio=
n.<br><br><ul><li>I told Ubuntu not to touch my hd0<br></li><li>I did not c=
heck the default setting and this way grub2 went on my encrypted hd0 (proba=
bly only the mbr was overwritten)<br>
</li><li>The USB stick does not boot now (what is out of interest right now=
) - but I can access it with the help of the live CD</li><li>I can not acce=
ss my pc anymore because of the overwritten mbr<br></li><li>I did not found=
 a backup copy of my hd0 mbr on the usb stick <br>
</li><li>I was looking in the grub2 doc and man</li><li>I searched this mai=
ling list archive for mbr<br></li></ul><br>HERE IS MY QUESTION: Does grub2 =
save the overwritten mbr anyhow so that I can write it back with dd? Please=
 please could you give me a hint if there is a backup of the mbr.<br>
<br><br>I need my pc tomorrow morning for my work. So it is really urgent.<=
br><br><br><br>Thomas<br><br><br>

--001485e9aad0c03aa90477de7de8--


