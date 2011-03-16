Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PzlTj-0001R8-Dz
	for mharc-grub-devel@gnu.org; Wed, 16 Mar 2011 03:49:11 -0400
Received: from [140.186.70.92] (port=39097 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PzlTg-0001Qr-LK
	for grub-devel@gnu.org; Wed, 16 Mar 2011 03:49:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gburanov@gmail.com>) id 1PzlTe-0008Si-WB
	for grub-devel@gnu.org; Wed, 16 Mar 2011 03:49:08 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:33649)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gburanov@gmail.com>) id 1PzlTe-0008SP-RU
	for grub-devel@gnu.org; Wed, 16 Mar 2011 03:49:06 -0400
Received: by bwz17 with SMTP id 17so1444301bwz.0
	for <grub-devel@gnu.org>; Wed, 16 Mar 2011 00:49:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:from:date:message-id:subject:to
	:content-type; bh=KITUpSin+1JJn93b631kGGlfnUuhKvWoehzjzH7LFL8=;
	b=F2eWtVLc6Nv+h8u5akw5x5ocrgtRJ2OsCkeDpAuRiieodL4oumElulmTB9qI/3toE1
	E7z8Y8DTVXqHnLMsQnhmu0/5Yxo/tPJ4DGz28dvaZ4QqXcu+i1XJ7Winm2XFPRviuesx
	XnLfKqqNyIPytCShtRZPSWMIu+XhsGcDvx6sg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=SJsH1d289KSr66kcpFWlElsEWP3DC+aPAgGizo9D/Bx9HD09om59fR0av6/ES2DI7m
	UyUX/a0zPRA2vUrDKA8pM8/O1e81VOqRzVwPMDAQTmBEaLl7fqsrESYyHzp84sDBEf8U
	tRdRBP6/jP/AjCPlNQnHgczTXVcFp1GUfo7U0=
Received: by 10.204.154.194 with SMTP id p2mr412571bkw.58.1300261745111; Wed,
	16 Mar 2011 00:49:05 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.204.134.23 with HTTP; Wed, 16 Mar 2011 00:48:45 -0700 (PDT)
From: George Buranov <gburanov@gmail.com>
Date: Wed, 16 Mar 2011 10:48:45 +0300
Message-ID: <AANLkTimtwYk8fSAnMkroJj0gu=v6w3Nrdy=12zcu_Mzz@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=0015175df02e6eb4dc049e94c7f7
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.214.41
Subject: HP laptop crashes (not booting any more) after fixing uefi variables
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 16 Mar 2011 07:49:09 -0000

--0015175df02e6eb4dc049e94c7f7
Content-Type: text/plain; charset=ISO-8859-1

Hello everybody.



I have a question, that does not deal directly with grub2, however I found
this issue when investigating grub2 for UEFI. I noticed that when I
change/add new UEFI boot variables (both Boot#### and BootOrder), after the
change the system becomes unbootable.



Unbootable means really "brick" - even BIOS screen is not loaded. This
occurred twice on HP laptop only. I was able to fix the issue only by
hardware NVRAM rewriting in service.



I can't reproduce the issue on other UEFI computers....



Don't you notice the same stuff when investigation UEFI booting?



Regards,

Georgy

--0015175df02e6eb4dc049e94c7f7
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable



<p class=3D"MsoNormal">Hello everybody.</p>

<p class=3D"MsoNormal">=A0</p>

<p class=3D"MsoNormal">I have a question, that does not deal directly with =
grub2,
however I found this issue when investigating grub2 for UEFI. I noticed tha=
t
when I change/add new UEFI boot variables (both Boot#### and BootOrder), af=
ter the
change the system becomes unbootable.</p>

<p class=3D"MsoNormal">=A0</p>

<p class=3D"MsoNormal">Unbootable means really &quot;brick&quot; - even BIO=
S screen
is not loaded. This occurred twice on HP laptop only. I was able to fix the
issue only by hardware NVRAM rewriting in service. </p>

<p class=3D"MsoNormal">=A0</p>

<p class=3D"MsoNormal">I can&#39;t reproduce the issue on other UEFI comput=
ers....</p>

<p class=3D"MsoNormal">=A0</p>

<p class=3D"MsoNormal">Don&#39;t you notice the same stuff when investigati=
on UEFI
booting?</p>

<p class=3D"MsoNormal">=A0</p>

<p class=3D"MsoNormal">Regards,</p>

<p class=3D"MsoNormal">Georgy</p>



--0015175df02e6eb4dc049e94c7f7--

