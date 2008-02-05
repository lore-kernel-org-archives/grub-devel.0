Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JMMsx-00047z-QI
	for mharc-grub-devel@gnu.org; Tue, 05 Feb 2008 07:26:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JMMsv-00046N-Cv
	for grub-devel@gnu.org; Tue, 05 Feb 2008 07:26:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JMMsq-00041x-Es
	for grub-devel@gnu.org; Tue, 05 Feb 2008 07:26:44 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JMMsq-00041q-7r
	for grub-devel@gnu.org; Tue, 05 Feb 2008 07:26:40 -0500
Received: from rn-out-0910.google.com ([64.233.170.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgvbhaskar@gmail.com>) id 1JMMsp-0000Cn-Us
	for grub-devel@gnu.org; Tue, 05 Feb 2008 07:26:40 -0500
Received: by rn-out-0910.google.com with SMTP id e11so782144rng.0
	for <grub-devel@gnu.org>; Tue, 05 Feb 2008 04:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=5U6Ha16TJTv/kkWOkSJjKrpTC/l0+Sy1F0a5IWOYYdI=;
	b=t/g0A14wh14iQstX+G1d4xVegKCG5z1rqWv7BmXKALtOVHtyQetxPCSy+f2CKoklZH3yWp5ALO4u1nFflWY0H8yfY3lPfYTktHlrdss15h67dcEjMgihr7t31zYYwaRLOXXzGRGkFNMsZ75c2dhMLeCNS44Gg0AAIa/HILQzrHc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type;
	b=NXkpN+TOzl6Up/pusl4frnmoa8G5/YMeFUQOoqHgqz9wIE+urqCnTNZGILq7A0PzCRw4+1hXzLQzSe3XrmTab4IrhO7yNBK2P8Rin5oiPbGRW7iy+J7zTtRWUYIsuV64tqUD5ofrtm3AW4SfI47Ljs8Q/OrWhPHYR0p4w8H5H74=
Received: by 10.142.128.6 with SMTP id a6mr4183483wfd.206.1202214397368;
	Tue, 05 Feb 2008 04:26:37 -0800 (PST)
Received: by 10.142.113.10 with HTTP; Tue, 5 Feb 2008 04:26:37 -0800 (PST)
Message-ID: <a3e372390802050426l2a98d26bjaaaa04df5b866c2d@mail.gmail.com>
Date: Tue, 5 Feb 2008 17:56:37 +0530
From: "G vijaya Bhaskar Muppana" <mgvbhaskar@gmail.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_14306_12411140.1202214397340"
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: Testing Grub2 on EFI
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
X-List-Received-Date: Tue, 05 Feb 2008 12:26:45 -0000

------=_Part_14306_12411140.1202214397340
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

I am new to firmware world. I am trying to load Linux using Grub2 on EFI. I
am trying this on my desktop with intel dual core processor (It's not a Mac
machine). I have created a DUET USB for EFI environment.  When I try to
boot with grub, it is failing to find the device name and unable to set the
prefix. Consequently, it is failing to load  "normal.mod".

Please share your experiences, if any of you tried to use grub on EFI
through USB.

Thanks,
Bhaskar

------=_Part_14306_12411140.1202214397340
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

<div>Hi,<br><br>I am new to firmware world. I am trying to load Linux using Grub2 on EFI. I am trying this on my desktop with intel dual core processor (It&#39;s not a Mac machine). I have created a DUET USB for EFI environment.&nbsp; When I try to boot&nbsp;with grub, it is failing to find the device name and unable to set the prefix. Consequently, it is failing to load&nbsp; &quot;normal.mod&quot;.</div>

<div>&nbsp;</div>
<div>Please share your experiences, if any of you tried to use grub on EFI through USB.</div>
<div>&nbsp;</div>
<div>Thanks,</div>
<div>Bhaskar<br>&nbsp;</div>

------=_Part_14306_12411140.1202214397340--


